# Changelog

## 0.12.0

- Built on **bridge 0.11.0** (eufy-sdk **0.9.0**). Highlights:
  - **Live view and sound:** cameras whose sound the bridge misread, such as the E340 and E30, have live audio now (mega-yfue/eufy-sdk#945). Lost sound no longer makes the rest play too early (mega-yfue/ha-eufy-sdk-bridge#382), and a camera converted with `transcode_h264` shows its picture in step with its sound (mega-yfue/ha-eufy-sdk-bridge#376).
  - **Wired doorbells without a battery**, such as the T8202 and T8203, no longer stop their live view after about 5 minutes (mega-yfue/ha-eufy-sdk-bridge#324).
  - **NVR S4 (T8N00):** several cameras, and both lenses of a dual-lens camera, can be watched at the same time. An attached camera with several lenses also gets a view with all of them in one picture. Thanks @fubo08 and @kitos9112.
  - **Recordings:** H.265 clips play on Apple devices, earlier days download from a HomeBase 3 with a drive, and a recorder stream `<serial>_live` starts on the camera's own picture (mega-yfue/ha-eufy-sdk-bridge#366, mega-yfue/ha-eufy-sdk-bridge#367, mega-yfue/ha-eufy-sdk-bridge#384, mega-yfue/ha-eufy-sdk-bridge#330).
  - **Talkback** works on more doorbells, such as the T8214 and T8215 (mega-yfue/ha-eufy-sdk-bridge#322, thanks @Khaled-rmadi).
  - **Events:** a camera's security alert arrives as motion, person, vehicle or animal (mega-yfue/eufy-sdk#1005), a doorbell that recognises faces itself names the visitor (mega-yfue/ha-eufy-sdk-bridge#363), and a smart lock's alarm is passed on (mega-yfue/ha-eufy-sdk-bridge#374).
  - **Locks:** a classic Wi-Fi lock, such as the T8520, shows its new state after a lock or unlock (mega-yfue/eufy-sdk#912).
  - **A HomeBase that stops answering** no longer ends the bridge (mega-yfue/ha-eufy-sdk-bridge#372).
- New options, all off or unchanged by default:
  - **`legacy_push`** / **`legacy_push_code`**: for when push is connected but no event ever arrives. The bridge also registers with eufy's older push service.
  - **`motion_history_poll_ms`**: reads T8910 motion from the HomeBase 3's own history, for sensors whose notifications are off (thanks @milanpeterka1-oss).
  - **`transcode_maxrate_kbps`**: the bitrate cap of a converted camera.
  - **`nvr_person_history`**: lets Home Assistant read the people an NVR S4 recognised (thanks @fubo08).
- `event_log`, `go2rtc_enable` and `local_event_refresh` can be turned off again (#115).
- **Changed with eufy-sdk 0.9.0:** a setting that an MQTT device (such as a smart lock) or eufy's Tuya cloud refuses now shows an error in Home Assistant, instead of looking as if it worked.
- Pair with **integration 0.10.0**.

## 0.11.0

- Built on **bridge 0.10.0** (eufy-sdk **0.8.0**). Highlights:
  - **Battery cameras sleep again.** Since 0.10.0 the bridge kept standalone battery cameras awake by re-reading the device list (which also woke each camera) every 30 to 60 seconds, draining them within a day (mega-yfue/ha-eufy-sdk-bridge#308). The list is now read once and kept current without waking anything.
  - **Automatic re-login** when eufy ends the session in the background.
  - **"Last event"** keeps retrying after a detection that arrives during an auto-heal.
  - **Audio:** a camera whose audio isn't real AAC now gets no audio track (video keeps working) instead of a broken one (mega-yfue/ha-eufy-sdk-bridge#307).
  - **Recordings** of earlier days can be listed on a HomeBase 3.
- Pair with **integration 0.9.0** or later.

## 0.10.0

- Built on **bridge 0.9.0** (eufy-sdk **0.7.0**). Highlights:
  - **eufy-sdk 0.7.0:** RTC devices (NVR S4, standalone doorbells such as the T8223) go through the same native client the eufy app uses, and settings are written and read the way each product's own settings bundle does. That brings the lock fixes (C30, T85P0, the T8510 through a T8021 bridge), the floodlight switch on the T8422 and the wall light T81A0, and camera power sent without waiting for an answer the camera never gives.
  - **Battery camera live view:** the "waking up" picture is only sent in a codec the camera is known to use, so H.265 cameras such as the eufyCam 3 (T8170) no longer stall on it (#93).
  - **Recordings keep their real length:** go2rtc 1.11.0 stamps restreamed AAC audio in the right clock (#82).
  - **"Last event" updates sooner** on HomeBase local storage, and a station that never answers the history read no longer holds it up.
  - **Talkback** with a go2rtc backchannel; **pan/tilt calibration**; **restart** for a standalone camera; RoboVac job actions; HomeBase 3 storage health.
- New options (from the dev channel):
  - **`no_audio`** — cameras served as video only, for a camera whose sound the bridge can't serve, whose live view otherwise fails to open in Home Assistant.
  - **`vault_password`** — the eufy app's Local Advanced Encryption password, to decode a HomeBase camera's v8-encrypted "Last event" image.
- **Changed with eufy-sdk 0.7.0:** the NVR's Full-HD output choice is gone (the SDK follows the eufy app, which has none). Per-lens views stay, now taken from the lenses each product's description lists.
- Pair with **integration 0.9.0**.

## 0.9.0

- Built on **bridge 0.8.0** (eufy-sdk **0.6.0**). Highlights:
  - **Availability is honest now** — a camera the bridge has recently heard from stays available even without a live P2P session, so push-only cameras and quiet battery cams no longer flap *unavailable*.
  - **Live audio** for camera streams (served to go2rtc), with instant start so a waking camera doesn't lose the first seconds.
  - **Instant live view for battery cameras**, and settings written mid-stream are no longer undone a few seconds later.
  - **HomeBase 3 recordings**: list and download stored clips; H.265 clips mux correctly.
  - **Full-HD NVR** output; known H.265 cameras skip the slow format probe.
- New options:
  - **`transcode_h264`** / **`transcode_width`** — convert listed H.265 cameras to H.264 for players that can't do H.265 (a Raspberry Pi's Chromium, Chrome over WebRTC). Costs a CPU encode while someone watches.
  - **`local_event_refresh`** — turn OFF the HomeBase/local-storage "Last event" refresh for a camera with no readable local storage (e.g. a standalone mains Floodlight), which otherwise hammers it with P2P reads per detection.

## 0.8.2

- Built on **bridge 0.7.2**. Headline fix:
  - **HomeBase-attached cameras no longer show as *unavailable* when they're actually online.** A camera on
    a HomeBase is now treated as reachable while its HomeBase has a live connection, instead of being marked
    offline just because it hadn't sent a status frame recently. (If you rolled the integration back to 0.6.0
    to work around this, you can move back to the current integration once this is installed.)
- Also from bridge 0.7.2:
  - **T8400/T8410** live feeds use a raw-H.264 input so they're not mis-probed (fewer black-screen/stall cases).
  - Each device now reports the **station it hangs off**, so the integration can tell HomeBase-attached cameras from standalone ones.
  - **Optical views** for multi-lens cameras; **PTZ** routed through the live stream's session.
  - Opt-in **person-from-record** upgrade (`EUFY_PERSON_FROM_RECORD`).
- No new options.

## 0.8.1

- Built on **bridge 0.7.1** (still eufy-sdk 0.5.0), which brings the backlog of merged bridge fixes:
  - **Live view works on camera-style locks** (e.g. T8530 Video Smart Lock): `/stream` now falls back
    when the SDK withholds the usual readable path.
  - **"Last event" keeps refreshing** instead of going quiet after a few empty HomeBase replies.
  - **SmartDrop (T8790)**: an `openLid` action.
  - **Pre-warm actually pre-warms** when you enable it (it was warming nothing).
  - **go2rtc ports are configurable** from the environment, and raw HEVC streams are no longer
    mislabelled as H.264.
  - **`EUFY_LOCAL_EVENT_REFRESH`** can disable the on-detection local refresh for cameras without
    readable local storage (stops `history query … raw 0B` noise).
  - Optional **timestamped logs**.
- No new options.

## 0.8.0

- Built on **bridge 0.7.0** (now **eufy-sdk 0.5.0**, up from 0.4.0). For the add-on, this means:
  - **Video Doorbell Dual (T8213) now gets a doorbell button entity.** Its press was reaching the
    bridge but wasn't surfaced; the SDK now types it from the doorbell tables.
  - **T8210C** is recognised as a Video Doorbell.
  - **Siren** works on a camera behind a **HomeBase S1 Pro**.
  - **"Last event" thumbnails in the newer `v2_` format now decode**, including covers whose colour
    tables are encrypted.
  - **Lock** actuation fixes (HomeBase 3 route) and more reliable push delivery.
  - **Broader device support**: PTZ for the T8E00 and the T8354 Baby Monitor E21; the E330 Pro (T8600)
    spotlight switch.
- No new options.

## 0.7.0

- Built on **bridge 0.6.0** (still eufy-sdk 0.4.0). For the add-on, this means:
  - **HomeBase S1 Pro (T9000) can start its WebRTC connection.** The image now ships `node-datachannel`,
    prebuilt for amd64 and arm64 (Raspberry Pi). Some accounts still hit an RTC sign refusal (HTTP 401)
    first; that's an SDK fix in progress.
  - **No more auth tokens in logs or error messages**: a token eufy echoes back is redacted.
  - **Battery cameras stop draining from Home Assistant's stream worker** together with **integration
    0.6.0**: the bridge now tells the integration which cameras are on battery, so mains cameras keep HLS.
  - **Clearer logs**: a failed stream says why, startup reports whether the WebRTC library loads, and a
    "Last event" cover in a format the SDK can't decode yet is logged instead of looking like no reply.
- No new options. Pair it with **integration 0.6.0**.

## 0.6.0

- Built on **bridge 0.5.0** (still eufy-sdk 0.4.0). For the add-on, this means:
  - **No more duplicate bridges in Home Assistant.** The bridge now has a stable ID, so with integration
    0.5.1 a bridge you already added (e.g. by IP) is no longer offered again when it's discovered at
    `172.30.32.1`. If you already have two eufy-sdk entries for this add-on, delete the newer one.
  - **"Last event" images on a HomeBase 2** come from the HomeBase again (a new query the HomeBase 2
    answers). Covers stored in the newer `v2_` format also need a later SDK release.
  - **"Refresh Last Event"** no longer times out; it answers within 10 s and finishes in the background.
  - **The newest "Last event" image wins**: an older push thumbnail no longer replaces a newer HomeBase
    cover on local-storage accounts.
  - **Mains-powered cameras keep streaming** to a continuous viewer (an NVR, say) instead of being
    idle-suspended after 5 minutes. The idle auto-off now applies to battery cameras only.
- No new options. Pair it with **integration 0.5.1**.

## 0.5.0

- Built on **bridge 0.4.0**, which uses **eufy-sdk 0.4.0**. For the add-on, this means:
  - **Property changes reach Home Assistant as they happen**, instead of waiting for the next poll.
  - **Station face roster**: faces known to a HomeBase are available to the integration.
  - **Latest recording as a clip**: a HomeBase 2 camera's most recent recording can be served as an mp4.
  - **More readable values and settings**: the device manifest carries decoded readings, and write-only
    settings are exposed so Home Assistant can show them.
  - The "Last event" image waits for the detection's own thumbnail instead of showing the previous one.
  - Steadier streams: idle streams are closed reliably, one stream client is shared per camera while it
    logs in, and a stream ends cleanly with its feed.
  - The watchdog no longer restarts the poll because a device was quiet.
- New optional options (empty keeps the bridge default):
  - **`snapshot_live`** (`auto` / `on` / `off`): whether a camera tile's still wakes the camera. `auto` wakes
    only mains cameras; battery cameras answer from their last thumbnail or frame.
  - **`stream_fail_backoff_ms`**: after a stream fails to open, how long to wait before waking that camera
    again (default 30 s, doubling per failure up to 5 min; `0` disables).
  - **`clip_settle_ms`**: how long the HomeBase 2 clip waits for the station to finish writing the
    recording (default 30 s).
- Pair it with **integration 0.4.0**.

## 0.4.0

- Built on **bridge 0.3.0**, which uses **eufy-sdk 0.2.0**. For the add-on, this means:
  - **Anker Solix now works on the stable add-on.** Fill in the `solix_*` options (a SEPARATE Anker
    account) to get Solarbank / smart-meter entities. Leaving them empty keeps Solix off.
  - **Several cameras on one HomeBase can stream at the same time.** A second camera no longer waits for
    the first to stop.
  - Accounts that failed every request with `gtoken not equal userid` can now log in.
  - A camera whose channel on its HomeBase is missing or shared with another device is refused with a
    clear error, instead of streaming whichever camera sits on that channel.
- New option **`go2rtc_enable`** (default on). Turn it off if Home Assistant's own go2rtc should serve the
  streams instead of the bundled one.
- New option **`stream_battery_budget_ms`**: how long a **battery** camera may stream continuously. Left
  empty, it keeps the SDK default, which drops a watched stream about every 55 s; raise it (e.g.
  `180000`) to keep the stream up. Mains cameras ignore it.

## 0.3.0

- Surface the bridge's **Anker Solix** settings as add-on options: `solix_email` / `solix_password` /
  `solix_country` (a SEPARATE Anker account — adds Solarbank / smart-meter entities), plus
  `solix_scene_poll_ms`, `solix_retry_base_ms`, `solix_retry_max_ms`. All optional; empty email/password
  keeps Solix off, so eufy-only setups are unaffected. (Solix runs today on the **dev** add-on, which
  tracks the bridge `:dev` image; the stable image gains it when its pinned bridge release catches up.)
- New **dev / edge** add-on — `eufy-sdk bridge (dev)`, `stage: experimental` (hidden unless HA Advanced
  Mode is on), branded with a red "DEV" ribbon. It builds from the bridge's rolling `:dev` image so
  testers can try changes before a stable release; a GitHub **pre-release** publishes it.
- Register Supervisor **discovery**, so the `eufy-sdk` integration auto-fills the bridge host + ports.
- Bump `home-assistant/builder` to 2026.09.0.

## 0.2.1

- Publish the bridge control port `3000/tcp` so the `eufy-sdk` integration can reach the bridge directly
  (ingress is an HA-frontend-authenticated proxy the raw-WS client can't traverse).
- Real add-on icon + logo (replaced the EXAMPLE placeholders).

## 0.2.0

- First public add-on: thin wrapper over `ha-eufy-sdk-bridge` published as release-driven prebuilt
  multi-arch images (amd64 + aarch64), options → env, ingress, and the go2rtc media ports.

## 0.1.36

- Track bridge `0.1.36`; pin `build_from` to the versioned ghcr tag (was floating `:latest`).
- Expose the bridge's tuning knobs as add-on options: `poll_ms`, `stream_idle_ms`, `rtsp_idle_off_ms`,
  and `debug` — each mirrors the bridge default, so existing setups are unaffected.

## 0.1.0

- Initial scaffold: thin add-on wrapper over `ha-eufy-sdk-bridge` (options → env, ingress, go2rtc ports).
