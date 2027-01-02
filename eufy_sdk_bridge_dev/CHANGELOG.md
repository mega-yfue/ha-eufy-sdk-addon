# Changelog

## 0.12.0-dev.4

Rebuild from the current bridge `:dev` on eufy-sdk `0.10.0-beta.8`. New since 0.12.0-dev.3:

- **The RTSP URL comes back after a restart:** when a mains-powered camera's RTSP stream is already on, the bridge asks the camera for its URL at startup. If several cameras on one HomeBase have RTSP on, it leaves them alone, because a HomeBase publishes only one at a time (mega-yfue/ha-eufy-sdk-bridge#407, for mega-yfue/ha-eufy-sdk-bridge#401).
- **Devices shared with your account work in more cases:** the SDK compared the wrong one of an account's two user IDs, so some members weren't recognized. Live view or arming could then be refused. Live view is confirmed on a shared T8170; arming still needs testing (mega-yfue/eufy-sdk#1042, for mega-yfue/ha-eufy-sdk-bridge#325).
- **A camera's own connection closes 10 seconds after its last viewer leaves**, instead of staying open until the camera ends it. The next live view connects again. This still needs testing on cameras that use WebRTC (mega-yfue/ha-eufy-sdk-bridge#405, for mega-yfue/ha-eufy-sdk-bridge#398). Thanks @penguin22nj.
- A video lock that can detect people has its person sensor (mega-yfue/eufy-sdk#1053).
- With `debug` on, the log shows whether a HomeBase reports a doorbell's chimes (mega-yfue/ha-eufy-sdk-bridge#404, for mega-yfue/eufy-sdk#1034).
- With `debug` on, the log shows how the recording a push names is written, without the name itself (mega-yfue/ha-eufy-sdk-bridge#408, for mega-yfue/ha-eufy-sdk-bridge#403).
- `/healthz` shows the eufy-sdk version in use (mega-yfue/ha-eufy-sdk-bridge#406).

## 0.12.0-dev.3

Rebuild from the current bridge `:dev` on eufy-sdk `0.10.0-beta.3`. New since 0.12.0-dev.2:

- **"Last event" pictures from some WebRTC devices can be read:** the picture key was wrong for devices with a longer connection ID, such as cameras on an NVR S4 (T8N00) and possibly a standalone C30 (T8224). This still needs testing on real devices (mega-yfue/eufy-sdk#1043, for mega-yfue/eufy-sdk#611 and mega-yfue/ha-eufy-sdk-bridge#383).
- **The bridge's log lines start with the local time** (#137).
- A station set to Schedule or Geofencing also reports the mode that applies right now (mega-yfue/eufy-sdk#1040).
- HomeBase 2: recordings whose name starts with `h264_` or `h265_` are no longer left out or refused. The day list needs a later eufy-sdk to show them for some cameras (mega-yfue/ha-eufy-sdk-bridge#400).
- A face the station stores as `stranger_<number>` counts as an unknown person (mega-yfue/ha-eufy-sdk-bridge#395).
- The log warns when `BRIDGE_HOST` is set to an address the live view can't use (mega-yfue/ha-eufy-sdk-bridge#394).
- With `debug` on, the log shows whether a HomeBase reports a camera's power setting, with the camera's model (mega-yfue/ha-eufy-sdk-bridge#393 and mega-yfue/ha-eufy-sdk-bridge#396).

## 0.12.0-dev.2

Rebuild from the current bridge `:dev`, on eufy-sdk `0.10.0-beta.0` (the same code as `0.9.0`). New since 0.12.0-dev.1:

- **"Last event" no longer shows an old picture after a camera left its HomeBase:** a camera that now works on its own no longer gets the pictures its former HomeBase still holds (mega-yfue/ha-eufy-sdk-bridge#390, for mega-yfue/ha-eufy-sdk-bridge#383).
- With `debug` on, the log shows the messages a camera sends when its own siren sounds. This is for finding out why the Alarm sensor of a standalone camera stays off; it doesn't change the sensor yet (mega-yfue/ha-eufy-sdk-bridge#392, for mega-yfue/ha-eufy-sdk-bridge#385). With `debug_p2p` on too, other messages are listed by number and size.
- The `ws` library is updated to 8.23.4 (mega-yfue/ha-eufy-sdk-bridge#391).

## 0.12.0-dev.1

Rebuild from the current bridge `:dev`, released alongside stable 0.12.0 (bridge 0.11.0, eufy-sdk 0.9.0). The options `legacy_push`, `legacy_push_code`, `motion_history_poll_ms`, `transcode_maxrate_kbps` and `nvr_person_history` are now in the stable add-on too. New since 0.11.0-dev.9:

- A camera's security alert arrives as motion, person, vehicle or animal (mega-yfue/eufy-sdk#1005), and a classic Wi-Fi lock shows its new state after a lock or unlock (mega-yfue/eufy-sdk#912).
- A detection switch keeps its new value after you change it (mega-yfue/eufy-sdk#1028).
- HomeBase 3: clips from before a camera changed its channel download (mega-yfue/eufy-sdk#996), and so does an older clip whose day wasn't listed since the restart (mega-yfue/ha-eufy-sdk-bridge#384).
- NVR S4 (T8N00): both lenses of a camera can be watched at the same time (mega-yfue/eufy-sdk#1012), and a camera with several lenses has a view with all of them in one picture (mega-yfue/ha-eufy-sdk-bridge#375). Thanks @fubo08.
- An entry sensor that reports its battery level shows it (mega-yfue/eufy-sdk#1029).

## 0.11.0-dev.9

Rebuild from the current bridge `:dev` on eufy-sdk `0.9.0-beta.57`. New since 0.11.0-dev.8:

- **Sound stays with the picture when some of it gets lost:** lost sound is now sent as silence. Before, everything after it played too early, a bit more each time (mega-yfue/ha-eufy-sdk-bridge#382, for mega-yfue/ha-eufy-sdk-bridge#307). When a stream ends, the log says how much was lost.
- **Recordings from `<serial>_live` no longer start with a few seconds of black** (mega-yfue/ha-eufy-sdk-bridge#380 and mega-yfue/ha-eufy-sdk-bridge#381, for #85).
- `legacy_push` is now a normal option, called "Older push service (optional)", for when push is connected but no event ever arrives (#132 and mega-yfue/ha-eufy-sdk-bridge#379). It works as before and stays off by default.
- Wired doorbells without a battery, such as the T8202 and T8203, no longer get the battery limits on live view (mega-yfue/eufy-sdk#1008).
- A device value that changes in the first minutes after the start is no longer missed (mega-yfue/eufy-sdk#1018).
- A garage door or sensor notification no longer shows up as a contact change or a low battery that never happened (mega-yfue/eufy-sdk#1014).
- With `device_id` set, an older saved login is kept after an update, instead of signing in again (mega-yfue/eufy-sdk#1016).

## 0.11.0-dev.8

Rebuild from the current bridge `:dev` on eufy-sdk `0.9.0-beta.49`. New since 0.11.0-dev.7:

- **Test options `legacy_push` and `legacy_push_code`**, for when push connects but no event ever arrives: the bridge also signs in to eufy's older service and registers for push there (mega-yfue/ha-eufy-sdk-bridge#378, for mega-yfue/ha-eufy-sdk-bridge#157). Leave them empty unless you're asked to try them.
- NVR S4 (T8N00): two or more cameras can be watched at the same time without ending each other's live view (mega-yfue/eufy-sdk#962, thanks @fubo08), and a live view is no longer reported as refused while its picture or sound is already arriving (mega-yfue/eufy-sdk#991).
- Doorbells that recognise faces without a HomeBase, such as the T8214, now send a person event for a recognised visitor (mega-yfue/eufy-sdk#995).
- An alarm stopped from the keypad, the hub or the device is reported as stopped, not as still going (mega-yfue/eufy-sdk#1006).

## 0.11.0-dev.7

Rebuild from the current bridge `:dev` on eufy-sdk `0.9.0-beta.41`. New since 0.11.0-dev.6:

- **Sound and picture in sync with `transcode_h264`:** the picture of a converted camera was shown 0.3 to 1 s after its sound, later on a processor with more cores. In our test the delay is now about 0.1 s (mega-yfue/ha-eufy-sdk-bridge#376, for mega-yfue/ha-eufy-sdk-bridge#307). Cameras that aren't converted are unchanged.
- Motion, person and vehicle alerts for something just outside the picture, such as on a T8426 floodlight camera, now arrive as motion, person and vehicle events (mega-yfue/eufy-sdk#998).
- NVR S4 (T8N00): a second viewer who asks for another lens is told the camera is busy instead of getting the first viewer's picture (mega-yfue/eufy-sdk#974), and a search that finds no recordings answers at once instead of timing out (mega-yfue/eufy-sdk#970). Thanks @kitos9112.
- A slow refresh no longer replaces a newer device list (mega-yfue/eufy-sdk#973, thanks @kitos9112).
- Smart locks: adding, changing, listing and deleting keypad codes sends the same commands as the eufy app (mega-yfue/eufy-sdk#949).

## 0.11.0-dev.6

Rebuild from the current bridge `:dev`, still on eufy-sdk `0.9.0-beta.34`. New since 0.11.0-dev.5:

- New option `device_id`: gives this install a device id of its own (16 characters, `0-9` and `a-f`). It's for testing whether eufy sends pushes to only one of two installs on the same account. Leave it empty unless you're asked to try it (#124).
- Starting the bridge no longer wakes standalone battery cameras to ask for a list of known faces (mega-yfue/ha-eufy-sdk-bridge#373).
- A smart lock's alarm, such as a bolt that couldn't extend, is passed on as a `lockAlarm` event (mega-yfue/ha-eufy-sdk-bridge#374). Home Assistant shows it once the integration has a sensor for it.

## 0.11.0-dev.5

Rebuild from the current bridge `:dev` on eufy-sdk `0.9.0-beta.34`. New since 0.11.0-dev.4:

**Live view and sound**

- A live view of a camera whose codec the bridge doesn't know in advance, such as the T8214, no longer waits about 3 s while ffmpeg measures the frame rate (mega-yfue/ha-eufy-sdk-bridge#370).
- T8N00: sound and picture follow the camera's own clock, which should end the stutter (mega-yfue/ha-eufy-sdk-bridge#362, mega-yfue/ha-eufy-sdk-bridge#365, thanks @fubo08), bursts on video-only feeds are spaced out (mega-yfue/ha-eufy-sdk-bridge#352, thanks @kitos9112), and a live snapshot no longer interrupts a running live view (mega-yfue/ha-eufy-sdk-bridge#353, thanks @fubo08).
- Dual-lens cameras: the main stream asks for the main lens explicitly, and switching lenses no longer blocks the camera for 30 s (mega-yfue/ha-eufy-sdk-bridge#351, mega-yfue/ha-eufy-sdk-bridge#356, thanks @kitos9112).
- Talk keeps running through an oversized audio frame, and ending it no longer drops the video (mega-yfue/ha-eufy-sdk-bridge#368). A talk refused for the camera's codec is now logged (mega-yfue/ha-eufy-sdk-bridge#354).

**Recordings and events**

- H.265 clips are labelled `hvc1`, so Apple devices can play them (mega-yfue/ha-eufy-sdk-bridge#366).
- A clip from an earlier day downloads from a HomeBase 3 with a drive even when its camera has no recording today (mega-yfue/ha-eufy-sdk-bridge#367).
- New option `motion_history_poll_ms`: reads T8910 motion from the HomeBase 3's own history, for sensors whose notifications are off in the eufy app. Off by default; start with `60000` (mega-yfue/ha-eufy-sdk-bridge#312 and #111, thanks @milanpeterka1-oss).
- Treat toss for the T7200 dog camera (mega-yfue/ha-eufy-sdk-bridge#233, thanks @Benny-Lewis). The button needs an integration build that has it.
- Ready for the names of visitors a doorbell recognises itself; this still needs a later eufy-sdk beta (mega-yfue/ha-eufy-sdk-bridge#363).

**Reliability**

- A HomeBase that stops answering no longer ends the bridge. Only that station is retried, after 10 minutes and then at growing intervals of up to 2 hours (mega-yfue/ha-eufy-sdk-bridge#372).
- A failed "Last event" read no longer leaves listeners behind (mega-yfue/ha-eufy-sdk-bridge#350, thanks @kitos9112).
- The event log names an `/audio` request as `/audio` (mega-yfue/ha-eufy-sdk-bridge#371).

## 0.11.0-dev.4

Rebuild from the current bridge `:dev` on eufy-sdk `0.9.0-beta.25`. New since 0.11.0-dev.3:

- Talkback: the go2rtc backchannel is now encoded as mono (stereo only on the T8200/T8201) and declares its format, so go2rtc 1.10+ sends raw A-law instead of NUT. Before, a T8214 or T8215 refused the stereo stream, and the NUT data would have reached the speaker as noise (mega-yfue/ha-eufy-sdk-bridge#322, thanks @Khaled-rmadi).
- `/healthz` reports how many push messages arrived and how long ago the last one was (`pushMessages`, `lastPushAgoSec`), so a silent push connection shows up (mega-yfue/ha-eufy-sdk-bridge#346).

## 0.11.0-dev.3

Rebuild from the current bridge `:dev`. New since 0.11.0-dev.2:

- With `debug` on, a push that names people in `objects` (a face-recognition push) also logs that field's structure with every value masked (`push objects shape:`), so the layout can be shared without revealing who was recognised (mega-yfue/ha-eufy-sdk-bridge#342, for #79).

## 0.11.0-dev.2

Rebuild from the current bridge `:dev` on eufy-sdk `0.9.0-beta.17`. New since 0.11.0-dev.1:

- **Live audio** on cameras whose audio frames the SDK misread (E340, E30 and others): each frame's layout is read from its header (mega-yfue/eufy-sdk#945).
- **"Last event"** no longer shows the previous event's picture on a camera with both a push thumbnail and HomeBase covers, and still follows the push thumbnail with `local_event_refresh: false` (mega-yfue/ha-eufy-sdk-bridge#337).
- **Recorder stream** `<serial>_live` without the instant-start picture (#330), **Quick Response** on doorbells (#329), the **motion-activated light** action (#332), and H.264 settings in the device summary for the integration's per-camera toggle (#333).
- New options: `transcode_maxrate_kbps` (#116) and the NVR person history opt-in (#102). `event_log`, `go2rtc_enable` and `local_event_refresh` can be turned off again (#115).
- A stream client that needs a 2FA code now asks for it instead of retrying (#323); a lock command the lock never answered reports an error (#335); `availabilityChanged` events (#338); a `?mode=live` snapshot is kept as the last live picture (#336); undecoded pushes are logged with `debug` (#334).

## 0.11.0-dev.1

- Rebuild from the current bridge `:dev`, released alongside stable 0.11.0 (bridge 0.10.0, eufy-sdk 0.8.0), including the battery-drain fix (mega-yfue/ha-eufy-sdk-bridge#308).

## 0.10.0-dev.1

- Rebuild from the current bridge `:dev`, now on the stable eufy-sdk line (`0.7.0` and later betas), released alongside stable 0.10.0. The `no_audio` and `vault_password` options are now in the stable add-on too.

## 0.9.0-dev.3

- Rebuild from the current bridge `:dev` (eufy-sdk `0.7.0-beta.49`, go2rtc 1.11.0). What's new since 0.9.0-dev.2:
  - **Recordings keep their real length.** Clips recorded through the restream (`camera.record`) came out about
    5.6× too long, because the bundled go2rtc stamped the audio in the wrong clock. go2rtc 1.11.0 fixes it
    (ha-eufy-sdk-bridge#276).
  - **Live view on eufyCam 2C units reporting a variant model** (`T8113-Z`, `T8113-V`) works again
    (ha-eufy-sdk-bridge#281).
  - **HomeBase S1 Pro (T9000):** the `486` busy answer after leaving a camera is gone, and the station's
    refresh read goes over its RTC route instead of logging a P2P timeout (ha-eufy-sdk-bridge#258).
  - **"Last event" updates sooner** on HomeBase local storage: the new picture is checked for every 2 s
    after a detection.
  - **Talkback:** offered wherever the eufy app shows a talk button, and in stereo on the Wired Doorbell 2K
    (T8200/T8201); a go2rtc backchannel for two-way audio.
  - **Pan/tilt calibration** for every pan/tilt camera the app can calibrate, and motion tracking where the
    product names it. Pair with the integration's `dev` for the Calibrate button.
  - **Live streams of mains cameras run unbounded** the way the app decides mains or battery, including a
    wired Video Doorbell E340.
  - **HomeBase 3:** storage health and the drive's status and type; guard mode set per device again.
  - **Locks:** keypad passcodes on the Smart Lock C33/C30 and FamiLock S3, deleting a keypad user, and lock
    state and battery from the lock's own status notifications. The Video Smart Lock S330 (T8530) is
    typed as a doorbell, so its button press reaches the doorbell entity.
  - **RoboVac:** battery and consumable hours read on startup (Omni S1/S2 Pro/E35,
    ha-eufy-sdk#76), the dirty-water basin and filter tray, and start/pause/resume/dock on Tuya robots.
- Known: until the SDK answers each camera's power tier itself, the bridge reports a camera that also has a
  battery as battery-powered, mains or not: the Floodlight Cam 2 Pro (T8423) and a wired Video Doorbell E340.
  Their idle streams close like a battery camera's, and Home Assistant doesn't offer recording on them.
- Run one bridge per eufy account: stable or dev, not both.

## 0.9.0-dev.2

- Rebuild from the current bridge `:dev`. What's new since 0.9.0-dev.1:
  - **HomeBase 3 storage as sensors.** Internal storage and drive size, used and free are reported as station
    properties (ha-eufy-sdk-bridge#238). Pair it with the integration's `dev` to see them in GB/GiB with
    long-term statistics.
  - **No more crash loop at startup.** A stray resend of the history read could hit the next read and stop the
    bridge, which on some HomeBase 3 setups happened on most starts. `local_event_refresh: false` now works too
    (ha-eufy-sdk-bridge#266).
  - **Login steps are logged.** Each captcha and 2FA answer now logs what eufy made of it: accepted, a new
    captcha, a code sent, or eufy's refusal with its reason and how long to wait. The answer itself is never
    logged (ha-eufy-sdk-bridge#267).
  - **C220 lock activity** from eufy's MQTT notifications, for the integration's Lock event.
  - **`no_audio` option.** Cameras listed by serial are served as video only, for a camera whose sound the
    bridge cannot serve, which otherwise delays every live view by about 5 s.
  - A status page at the add-on's Web UI instead of a 404, RoboVac job actions, per-optic `restreamAudio`,
    a doorbell's `/clip` file path fix, HomeBase 3 drive downloads, and go2rtc registry reconciliation.
- Run one bridge per eufy account: stable or dev, not both.

## 0.9.0-dev.1

- Dev channel for the **0.9.0** line, tracking the bridge `:dev` image. Same as stable **0.9.0** — availability overhaul, live audio, instant battery live view, HomeBase 3 recordings, Full-HD NVR — plus the new `transcode_h264` / `transcode_width` and `local_event_refresh` options. Pair with **integration 0.8.0**. Run one bridge per eufy account (stable or dev, not both).

## 0.7.0-dev.1

- Rebuild from the current bridge `:dev`: **bridge 0.6.0 on the newest eufy-sdk beta (`0.5.0-beta.x`)**,
  which brings everything in the stable add-on 0.7.0 (the camera power tier the integration uses to keep
  battery cameras away from HA's stream worker, and the "Last event" cover log line). Pair it with
  **integration 0.6.0**.

## 0.6.0-dev.3

- Rebuild from the current bridge `:dev`, picking up:
  - **No more auth tokens in logs or error messages.** eufy echoes the account's token in some errors (e.g. a
    refused RTC sign); the bridge now redacts it from its log, HTTP and WebSocket output.
  - **A WebRTC check at startup.** The log says whether `node-datachannel` (needed by a HomeBase S1 Pro /
    T9000) loads on this platform, and which prebuilt build it uses (e.g. `linux-arm64-musl`).

## 0.6.0-dev.2

- Rebuild from the current bridge `:dev`, which now ships **`node-datachannel`**, the native WebRTC library a
  **HomeBase S1 Pro (T9000)** needs. Before this, every T9000 command and live view failed with "needs the
  optional peer dependency 'node-datachannel'" (#46). Prebuilt for both amd64 and arm64 (Raspberry Pi).
  - Note: some accounts still hit an **RTC sign refused (HTTP 401)** before the library is reached; that's an
    SDK fix in progress (mega-yfue/eufy-sdk#422).
- Stream failures now say **why** they failed in the log (e.g. the RTC sign refusal), instead of always
  "P2P unreachable".

## 0.6.0-dev.1

- Rebuild from the current bridge `:dev`: **bridge 0.5.0 on the newest eufy-sdk beta (`0.5.0-beta.x`)**,
  which brings everything in the stable add-on 0.6.0 (stable bridge ID so the same bridge isn't configured
  twice, HomeBase 2 "Last event" covers, the Refresh Last Event timeout fix, newest image wins, mains
  cameras keep streaming), plus the SDK beta line beyond 0.4.0. Pair it with **integration 0.5.1**.

## 0.5.0-dev.1

- Rebuild from the current bridge `:dev`. The previous dev image ran bridge 0.3.0 on eufy-sdk
  `0.3.0-beta.0`; this one is **bridge 0.4.0 on the newest eufy-sdk beta (`0.5.0-beta.x`)**, which brings
  everything in the stable add-on 0.5.0:
  - **Property changes reach Home Assistant as they happen**, instead of waiting for the next poll.
  - **Station face roster** and a HomeBase 2 camera's **latest recording as an mp4 clip**.
  - **Decoded readings and write-only settings** in the device manifest.
  - The "Last event" image waits for the detection's own thumbnail.
  - Stream lifecycle and watchdog fixes.
- New optional options (empty keeps the bridge default):
  - **`snapshot_live`** (`auto` / `on` / `off`): whether a camera tile's still wakes the camera. `auto` wakes
    only mains cameras; battery cameras answer from their last thumbnail or frame.
  - **`stream_fail_backoff_ms`**: after a stream fails to open, how long to wait before waking that camera
    again (default 30 s, doubling per failure up to 5 min; `0` disables).
  - **`clip_settle_ms`**: how long the HomeBase 2 clip waits for the station to finish writing the
    recording (default 30 s).
- Plus the SDK's beta line beyond 0.4.0. Pair it with **integration 0.4.0** or newer.

## 0.4.0-dev.1

- Rebuild from the current bridge `:dev`. The previous dev image still ran bridge 0.1.60 on eufy-sdk
  `0.2.0-beta.18`; this one is **bridge 0.3.0 on eufy-sdk `0.3.0-beta.0`** (the same code as the stable
  eufy-sdk 0.2.0 release), picking up:
  - **Anker Solix**, complete: Solarbank 4 telemetry and controls, battery health, grid limits, backup
    reserve, expansion packs, and the Smart Meter.
  - **Several cameras on one HomeBase streaming at the same time.**
  - The **`gtoken not equal userid`** login fix.
  - A camera whose channel on its HomeBase is missing or shared is **refused with a clear error** instead of
    streaming the wrong camera.
  - Station database reads (face roster, "Last event" covers) no longer run on per-camera media sessions.

## 0.3.0-dev.2

- Rebuild from the current bridge `:dev`, picking up:
  - **Last event auto-heal** — a stale "Last event" image now re-fetches the cover in the background
    on the next request, so a late-written HomeBase crop self-heals without the *Refresh Last Event*
    button (bridge #54).
  - **Stream-consumer logging** — `/stream` now logs its immediate requester and asks go2rtc who is
    actually consuming the stream, to trace a stream that keeps opening "by itself" (bridge #55).
  - Smart-lock lock/unlock action routing (bridge #49).

## 0.3.0-dev.1

- Initial **dev / edge** channel of the eufy-sdk bridge add-on. Same wrapper as the stable
  `eufy_sdk_bridge`, but it builds FROM the bridge's rolling `:dev` image so testers get changes
  before a stable release. Marked `stage: experimental` (hidden unless HA Advanced Mode is on).
- Distinct slug/image (`eufy_sdk_bridge_dev` / `ghcr.io/mega-yfue/addon-eufy-sdk-bridge-dev`); shares
  the stable add-on's ports and options. Run only ONE bridge per eufy account (a second displaces the
  first's session).
