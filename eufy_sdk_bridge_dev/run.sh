#!/bin/sh
# Add-on entrypoint: translate Home Assistant add-on options → the env the bridge reads, then hand off.
#
# HA writes the user's options to /data/options.json (not env), so this is the one glue step the thin
# wrapper adds on top of the bridge image. /data is the add-on's persistent volume, so the login token
# survives restarts (eufy allows ONE session per account — re-auth escalates to 2FA).
set -e

OPTS=/data/options.json
SUPERVISOR_API="${SUPERVISOR:-http://supervisor}"

export EUFY_EMAIL="$(jq -r '.email // ""' "$OPTS")"
export EUFY_PASSWORD="$(jq -r '.password // ""' "$OPTS")"
export EUFY_COUNTRY="$(jq -r '.country // "GB"' "$OPTS")"
export EUFY_SESSION="/data/.eufy-session.json"
# Optional: a device id of this install's own. Unset keeps the one derived from the email.
device_id="$(jq -r '.device_id // empty' "$OPTS")"
[ -n "$device_id" ] && export BRIDGE_OPENUDID="$device_id"
# Optional: register for push with eufy's older service too, and the 2FA code of that sign-in.
[ "$(jq -r '.legacy_push // false' "$OPTS")" = "true" ] && export EUFY_LEGACY_PUSH=1
legacy_push_code="$(jq -r '.legacy_push_code // empty' "$OPTS")"
[ -n "$legacy_push_code" ] && export EUFY_LEGACY_PUSH_CODE="$legacy_push_code"
# Reachable through ingress + the hosted go2rtc ports (not just localhost).
export BRIDGE_HOST="0.0.0.0"

# Allow recording metadata only with explicit consent. Existing installs omit this key.
if [ "$(jq -r '.nvr_person_history == true' "$OPTS")" = "true" ]; then
  export EUFY_NVR_PERSON_HISTORY=1
fi

# Optional tuning → bridge env. Defaults in config.yaml mirror the bridge's own, so these are a no-op
# unless the user changes them. debug is a bool option; map it to the truthy string the bridge expects.
export EUFY_POLL_MS="$(jq -r '.poll_ms // 600000' "$OPTS")"
# Optional: motion history polling. Unset keeps it off.
motion_history_poll_ms="$(jq -r '.motion_history_poll_ms // empty' "$OPTS")"
[ -n "$motion_history_poll_ms" ] && export EUFY_MOTION_HISTORY_POLL_MS="$motion_history_poll_ms"
export STREAM_IDLE_MS="$(jq -r '.stream_idle_ms // 300000' "$OPTS")"
export RTSP_IDLE_OFF_MS="$(jq -r '.rtsp_idle_off_ms // 300000' "$OPTS")"
# Optional: battery stream budget. Unset keeps the SDK default, so only pass it when the user sets one.
budget_ms="$(jq -r '.stream_battery_budget_ms // empty' "$OPTS")"
[ -n "$budget_ms" ] && export STREAM_BATTERY_BUDGET_MS="$budget_ms"
# Optional: cameras to convert to H.264, and the width to scale them to. Unset keeps every camera copied.
transcode="$(jq -r '.transcode_h264 // empty' "$OPTS")"
[ -n "$transcode" ] && export TRANSCODE_H264="$transcode"
transcode_width="$(jq -r '.transcode_width // empty' "$OPTS")"
[ -n "$transcode_width" ] && export TRANSCODE_WIDTH="$transcode_width"
transcode_maxrate="$(jq -r '.transcode_maxrate_kbps // empty' "$OPTS")"
[ -n "$transcode_maxrate" ] && export TRANSCODE_MAXRATE_KBPS="$transcode_maxrate"
# Optional: cameras served as video only (no audio source in go2rtc). Unset keeps audio for every camera.
no_audio="$(jq -r '.no_audio // empty' "$OPTS")"
[ -n "$no_audio" ] && export NO_AUDIO="$no_audio"
# Optional: failed-open backoff, snapshot mode and clip settle time. Unset keeps the bridge defaults.
backoff_ms="$(jq -r '.stream_fail_backoff_ms // empty' "$OPTS")"
[ -n "$backoff_ms" ] && export STREAM_FAIL_BACKOFF_MS="$backoff_ms"
case "$(jq -r '.snapshot_live // empty' "$OPTS")" in
  on) export SNAPSHOT_LIVE=1 ;;
  off) export SNAPSHOT_LIVE=0 ;;
  auto) export SNAPSHOT_LIVE=auto ;;
esac
clip_ms="$(jq -r '.clip_settle_ms // empty' "$OPTS")"
[ -n "$clip_ms" ] && export CLIP_SETTLE_MS="$clip_ms"
# Feature toggle: speculative P2P prewarm on high-intent events (off by default).
[ "$(jq -r '.prewarm // false' "$OPTS")" = "true" ] && export BRIDGE_PREWARM=1
# Home Assistant shows the add-on log without times, so the bridge puts the local time on its own lines.
export LOG_TIMESTAMPS=1
# Per-event log line is on by default in the bridge; only override when the user turns it off.
[ "$(jq -r '.event_log' "$OPTS")" = "false" ] && export BRIDGE_EVENT_LOG=0
[ "$(jq -r '.debug // false' "$OPTS")" = "true" ] && export BRIDGE_DEBUG=1
[ "$(jq -r '.debug_p2p // false' "$OPTS")" = "true" ] && export BRIDGE_DEBUG_P2P=1
# Bundled go2rtc is on by default; only pass the override when the user turns it off.
[ "$(jq -r '.go2rtc_enable' "$OPTS")" = "false" ] && export GO2RTC_ENABLE=0
[ "$(jq -r '.local_event_refresh' "$OPTS")" = "false" ] && export EUFY_LOCAL_EVENT_REFRESH=0
# Optional: the vault password that decodes a v8 "Last event" image. Unset leaves those images undecoded.
vault_password="$(jq -r '.vault_password // empty' "$OPTS")"
[ -n "$vault_password" ] && export EUFY_VAULT_PASSWORD="$vault_password"

# Optional Anker Solix (a SEPARATE Anker account from eufy). Empty email/password ⇒ Solix stays off
# (the bridge enables it only when BOTH are set). Empty country ⇒ the bridge falls back to EUFY_COUNTRY.
# Its session persists on /data so the Solix login token survives restarts, like the eufy one.
export SOLIX_EMAIL="$(jq -r '.solix_email // ""' "$OPTS")"
export SOLIX_PASSWORD="$(jq -r '.solix_password // ""' "$OPTS")"
export SOLIX_COUNTRY="$(jq -r '.solix_country // ""' "$OPTS")"
export SOLIX_SESSION="/data/.solix-session.json"
export SOLIX_SCENE_POLL_MS="$(jq -r '.solix_scene_poll_ms // 90000' "$OPTS")"
export SOLIX_RETRY_BASE_MS="$(jq -r '.solix_retry_base_ms // 900000' "$OPTS")"
export SOLIX_RETRY_MAX_MS="$(jq -r '.solix_retry_max_ms // 3600000' "$OPTS")"

register_discovery() {
  if [ -z "${SUPERVISOR_TOKEN:-}" ]; then
    echo "[addon] SUPERVISOR_TOKEN is unavailable; skipping eufy_sdk discovery"
    return
  fi

  addon_info="$(curl -fsS -H "Authorization: Bearer ${SUPERVISOR_TOKEN}" "${SUPERVISOR_API}/addons/self/info")" || {
    echo "[addon] could not read Supervisor add-on info; skipping eufy_sdk discovery"
    return
  }
  network_info="$(curl -fsS -H "Authorization: Bearer ${SUPERVISOR_TOKEN}" "${SUPERVISOR_API}/network/info")" || network_info='{"data":{}}'

  addon_host="$(printf '%s' "$addon_info" | jq -r '.data.hostname // "eufy-sdk-bridge"')"
  gateway="$(printf '%s' "$network_info" | jq -r '.data.docker.gateway // empty')"

  mapped_bridge="$(printf '%s' "$addon_info" | jq -r '.data.network["3000/tcp"] // empty')"
  mapped_rtsp="$(printf '%s' "$addon_info" | jq -r '.data.network["8554/tcp"] // empty')"

  # The gateway reaches the add-on only through its published host ports, so it is announced only when
  # both are published; otherwise the add-on's hostname with the internal ports.
  if [ -n "$gateway" ] && [ -n "$mapped_bridge" ] && [ -n "$mapped_rtsp" ]; then
    bridge_host="$gateway"
    bridge_port="$mapped_bridge"
    rtsp_port="$mapped_rtsp"
  else
    bridge_host="$addon_host"
    bridge_port=3000
    rtsp_port=8554
  fi

  discovery_payload="$(
    jq -cn \
      --arg host "$bridge_host" \
      --argjson port "$bridge_port" \
      --argjson rtsp_port "$rtsp_port" \
      '{
        service: "eufy_sdk",
        config: {
          host: $host,
          port: $port,
          go2rtc_rtsp_port: $rtsp_port
        }
      }'
  )"

  if curl -fsS -X POST -H "Authorization: Bearer ${SUPERVISOR_TOKEN}" -H "Content-Type: application/json" \
    -d "$discovery_payload" "${SUPERVISOR_API}/discovery" >/dev/null; then
    echo "[addon] registered eufy_sdk discovery: bridge ${bridge_host}:${bridge_port}, rtsp ${bridge_host}:${rtsp_port}"
  else
    echo "[addon] could not register eufy_sdk discovery"
  fi
}

wait_for_bridge() {
  health_url="http://127.0.0.1:${BRIDGE_PORT:-3000}/healthz"
  ready_timeout_sec=30
  attempt=1

  echo "[addon] waiting for bridge health at ${health_url} before registering discovery"
  until curl -fsS "$health_url" >/dev/null; do
    if ! kill -0 "$bridge_pid" 2>/dev/null; then
      echo "[addon] bridge exited before discovery could be registered"
      return 1
    fi
    if [ "$attempt" -ge "$ready_timeout_sec" ]; then
      echo "[addon] bridge did not become healthy within ${ready_timeout_sec}s; skipping eufy_sdk discovery"
      return 1
    fi
    attempt=$((attempt + 1))
    sleep 1
  done
}

# Contract with ha-eufy-sdk-bridge: the bridge image provides this launcher, which starts the daemon
# AND go2rtc. Start it first so HA's discovery flow can immediately validate the WebSocket.
/usr/local/bin/eufy-sdk-bridge &
bridge_pid="$!"

stop_bridge() {
  kill -TERM "$bridge_pid" 2>/dev/null || true
  wait "$bridge_pid"
}
trap stop_bridge TERM INT

(
  wait_for_bridge && register_discovery
) &

wait "$bridge_pid"
