<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="header-svg"><img src="art/header.svg" alt="Playback API 2.2.0" width="92%" height="395" align="top"></a></div>

<div id="authenticated-connection"><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="section-authenticated-connection-svg"><img src="art/section-authenticated-connection.svg" alt="Authenticated Connection" width="92%" height="477" align="top"></a></div>

<div id="tag-state"><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="tag-state-svg"><img src="art/tag-state.svg" alt="Operation State. Read the state of Playback, its events, and its setlist." width="92%" height="82" align="top"></a></div>

<details id="op-getstate">
<summary><a name="op-getstate-row-svg"><img src="art/op-getstate-row.svg" alt="GET /state. Returns the current state of Playback." width="92%" height="38" align="middle"></a></summary>

<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="op-getstate-body-svg"><img src="art/op-getstate-body.svg" alt="Returns the current state as one JSON object. The state includes the song, the position, and whether Playback plays.
 Responses: 200, default" width="92%" height="2685" align="top"></a></div>

<details>
<summary><a name="btn-copy-svg"><img src="art/btn-copy.svg" alt="Copy as text" width="145" align="middle"></a></summary>

**Request**

```bash
curl -X GET 'http://127.0.0.1:8787/state'
```

**Response 200**

```json
{
  "connected": true,
  "lastError": null,
  "songId": 91000003,
  "songNumber": 3,
  "songName": null,
  "songCount": 5,
  "position": 12.4,
  "playing": false,
  "pad": false,
  "duration": 243.0,
  "durationSource": "file",
  "remaining": 230.6,
  "sectionId": null,
  "sectionNumber": null,
  "fadedOut": null,
  "setlistVersion": null,
  "setlist": [
    91000001,
    91000002,
    91000003
  ],
  "setlistState": "ready",
  "infiniteLoop": null,
  "fastTransport": false,
  "singleLoop": null,
  "midiMuted": null,
  "setlistId": null,
  "setlistName": null,
  "muted": [],
  "soloed": [],
  "heartbeatAge": 0.4
}
```

</details>

</details>

<details id="op-listevents">
<summary><a name="op-listevents-row-svg"><img src="art/op-listevents-row.svg" alt="GET /events. Returns the recent events." width="92%" height="38" align="middle"></a></summary>

<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="op-listevents-body-svg"><img src="art/op-listevents-body.svg" alt="Returns the events that the service kept in memory, as a JSON array. Each event has a seq number. The since parameter returns only the events that have a larger seq.
 Parameters: since Responses: 200, default" width="92%" height="1012" align="top"></a></div>

<details>
<summary><a name="btn-copy-svg"><img src="art/btn-copy.svg" alt="Copy as text" width="145" align="middle"></a></summary>

**Request**

```bash
curl -X GET 'http://127.0.0.1:8787/events'
```

**Response 200**

```json
[
  {
    "type": "song.started",
    "ts": 1767225600.0,
    "seq": 121
  }
]
```

</details>

</details>

<details id="op-getsetlist">
<summary><a name="op-getsetlist-row-svg"><img src="art/op-getsetlist-row.svg" alt="GET /setlist. Returns the setlist." width="92%" height="38" align="middle"></a></summary>

<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="op-getsetlist-body-svg"><img src="art/op-getsetlist-body.svg" alt="Returns the songs in setlist order. Each song has a number, an ID, a name, a length, and a list of sections. The name and the duration are null if the service does not know them.
 Responses: 200, default" width="92%" height="1433" align="top"></a></div>

<details>
<summary><a name="btn-copy-svg"><img src="art/btn-copy.svg" alt="Copy as text" width="145" align="middle"></a></summary>

**Request**

```bash
curl -X GET 'http://127.0.0.1:8787/setlist'
```

**Response 200**

```json
{
  "version": null,
  "songs": [
    {
      "number": 1,
      "id": 91000001,
      "name": null,
      "duration": 243.0,
      "durationSource": "file",
      "sections": [
        {
          "number": null,
          "id": null,
          "start": null
        }
      ]
    }
  ]
}
```

</details>

</details>

<details id="op-streamevents">
<summary><a name="op-streamevents-row-svg"><img src="art/op-streamevents-row.svg" alt="GET /stream. Streams the events of Playback." width="92%" height="38" align="middle"></a></summary>

<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="op-streamevents-body-svg"><img src="art/op-streamevents-body.svg" alt="Opens a Server-Sent Events stream and keeps it open. The first message has the event name state and the current state as its data. Each later message has one event. The event name is the type of the event, and the data is the event as JSON. If the stream is quiet, the service sends the comment : kee" width="92%" height="657" align="top"></a></div>

<details>
<summary><a name="btn-copy-svg"><img src="art/btn-copy.svg" alt="Copy as text" width="145" align="middle"></a></summary>

**Request**

```bash
curl -X GET 'http://127.0.0.1:8787/stream'
```

**Response 200**

```json
event: state
data: {"songId": 91000001, "playing": false}

event: song.started
data: {"type": "song.started", "ts": 1767225600.0, "seq": 121}

: keepalive

```

</details>

</details>

<div id="tag-transport"><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="tag-transport-svg"><img src="art/tag-transport.svg" alt="Operation Transport. Play, pause, seek, and set the pad and the fade. Needs --allow-control." width="92%" height="82" align="top"></a></div>

<details id="op-playtransport">
<summary><a name="op-playtransport-row-svg"><img src="art/op-playtransport-row.svg" alt="POST /command/play. Starts playback." width="92%" height="38" align="middle"></a></summary>

<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="op-playtransport-body-svg"><img src="art/op-playtransport-body.svg" alt="Sends the play command to Playback. The result is null. If the service runs without --allow-control, it returns 403.
 Responses: 200, 400, 403, 409, default" width="92%" height="1139" align="top"></a></div>

<details>
<summary><a name="btn-copy-svg"><img src="art/btn-copy.svg" alt="Copy as text" width="145" align="middle"></a></summary>

**Request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/play' \
  -H 'Content-Type: application/json' \
  -d '{}'
```

**Request body**

```json
{}
```

**Response 200**

```json
{
  "ok": true,
  "result": null
}
```

</details>

</details>

<details id="op-pausetransport">
<summary><a name="op-pausetransport-row-svg"><img src="art/op-pausetransport-row.svg" alt="POST /command/pause. Pauses playback." width="92%" height="38" align="middle"></a></summary>

<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="op-pausetransport-body-svg"><img src="art/op-pausetransport-body.svg" alt="Sends the pause command to Playback. The result is null. If the service runs without --allow-control, it returns 403.
 Responses: 200, 400, 403, 409, default" width="92%" height="1139" align="top"></a></div>

<details>
<summary><a name="btn-copy-svg"><img src="art/btn-copy.svg" alt="Copy as text" width="145" align="middle"></a></summary>

**Request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/pause' \
  -H 'Content-Type: application/json' \
  -d '{}'
```

**Request body**

```json
{}
```

**Response 200**

```json
{
  "ok": true,
  "result": null
}
```

</details>

</details>

<details id="op-returntostart">
<summary><a name="op-returntostart-row-svg"><img src="art/op-returntostart-row.svg" alt="POST /command/return-to-start. Returns to the start of the song." width="92%" height="38" align="middle"></a></summary>

<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="op-returntostart-body-svg"><img src="art/op-returntostart-body.svg" alt="Sends the return-to-start command to Playback. The result is null. If the service runs without --allow-control, it returns 403.
 Responses: 200, 400, 403, 409, default" width="92%" height="1139" align="top"></a></div>

<details>
<summary><a name="btn-copy-svg"><img src="art/btn-copy.svg" alt="Copy as text" width="145" align="middle"></a></summary>

**Request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/return-to-start' \
  -H 'Content-Type: application/json' \
  -d '{}'
```

**Request body**

```json
{}
```

**Response 200**

```json
{
  "ok": true,
  "result": null
}
```

</details>

</details>

<details id="op-seekposition">
<summary><a name="op-seekposition-row-svg"><img src="art/op-seekposition-row.svg" alt="POST /command/seek. Moves to a time in the song." width="92%" height="38" align="middle"></a></summary>

<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="op-seekposition-body-svg"><img src="art/op-seekposition-body.svg" alt="Moves the playhead to the time in the body. The result is null. If the service runs without --allow-control, it returns 403. If the body has no seconds, the service returns 400.
 Responses: 200, 400, 403, 409, default" width="92%" height="1263" align="top"></a></div>

<details>
<summary><a name="btn-copy-svg"><img src="art/btn-copy.svg" alt="Copy as text" width="145" align="middle"></a></summary>

**Request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/seek' \
  -H 'Content-Type: application/json' \
  -d '{"seconds": 90.5}'
```

**Request body**

```json
{
  "seconds": 90.5
}
```

**Response 200**

```json
{
  "ok": true,
  "result": null
}
```

</details>

</details>

<details id="op-setpad">
<summary><a name="op-setpad-row-svg"><img src="art/op-setpad-row.svg" alt="POST /command/pad. Turns the pad on or off." width="92%" height="38" align="middle"></a></summary>

<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="op-setpad-body-svg"><img src="art/op-setpad-body.svg" alt="Turns the pad of Playback on or off. The result is null. If the service runs without --allow-control, it returns 403. If the body has no on, the service returns 400.
 Responses: 200, 400, 403, 409, default" width="92%" height="1297" align="top"></a></div>

<details>
<summary><a name="btn-copy-svg"><img src="art/btn-copy.svg" alt="Copy as text" width="145" align="middle"></a></summary>

**Request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/pad' \
  -H 'Content-Type: application/json' \
  -d '{"on": true}'
```

**Request body**

```json
{
  "on": true
}
```

**Response 200**

```json
{
  "ok": true,
  "result": null
}
```

</details>

</details>

<details id="op-setfade">
<summary><a name="op-setfade-row-svg"><img src="art/op-setfade-row.svg" alt="POST /command/fade. Fades the tracks out or in." width="92%" height="38" align="middle"></a></summary>

<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="op-setfade-body-svg"><img src="art/op-setfade-body.svg" alt="Fades the tracks out or back in. The result is null. If the service runs without --allow-control, it returns 403. If the body has no out, the service returns 400.
 Responses: 200, 400, 403, 409, default" width="92%" height="1297" align="top"></a></div>

<details>
<summary><a name="btn-copy-svg"><img src="art/btn-copy.svg" alt="Copy as text" width="145" align="middle"></a></summary>

**Request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/fade' \
  -H 'Content-Type: application/json' \
  -d '{"out": true}'
```

**Request body**

```json
{
  "out": true
}
```

**Response 200**

```json
{
  "ok": true,
  "result": null
}
```

</details>

</details>

<div id="tag-songs-and-sections"><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="tag-songs-and-sections-svg"><img src="art/tag-songs-and-sections.svg" alt="Operation Songs and sections. Select songs and jump to sections. Needs --allow-control." width="92%" height="82" align="top"></a></div>

<details id="op-selectsong">
<summary><a name="op-selectsong-row-svg"><img src="art/op-selectsong-row.svg" alt="POST /command/select-song. Selects a song." width="92%" height="38" align="middle"></a></summary>

<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="op-selectsong-body-svg"><img src="art/op-selectsong-body.svg" alt="Selects the song in the body. If Playback plays, the service returns 409. If the song is not in the setlist, the service also returns 409. The result is null. If the service runs without --allow-control, it returns 403. If the body has no song, the service returns 400.
 Responses: 200, 400, 403, 409" width="92%" height="1314" align="top"></a></div>

<details>
<summary><a name="btn-copy-svg"><img src="art/btn-copy.svg" alt="Copy as text" width="145" align="middle"></a></summary>

**Request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/select-song' \
  -H 'Content-Type: application/json' \
  -d '{"song": 3}'
```

**Request body**

```json
{
  "song": 3
}
```

**Response 200**

```json
{
  "ok": true,
  "result": null
}
```

</details>

</details>

<details id="op-nextsong">
<summary><a name="op-nextsong-row-svg"><img src="art/op-nextsong-row.svg" alt="POST /command/next-song. Selects the next song." width="92%" height="38" align="middle"></a></summary>

<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="op-nextsong-body-svg"><img src="art/op-nextsong-body.svg" alt="Selects the next song of the setlist. If Playback plays, the service returns 409. The result is null. If the service runs without --allow-control, it returns 403.
 Responses: 200, 400, 403, 409, default" width="92%" height="1156" align="top"></a></div>

<details>
<summary><a name="btn-copy-svg"><img src="art/btn-copy.svg" alt="Copy as text" width="145" align="middle"></a></summary>

**Request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/next-song' \
  -H 'Content-Type: application/json' \
  -d '{}'
```

**Request body**

```json
{}
```

**Response 200**

```json
{
  "ok": true,
  "result": null
}
```

</details>

</details>

<details id="op-previoussong">
<summary><a name="op-previoussong-row-svg"><img src="art/op-previoussong-row.svg" alt="POST /command/previous-song. Selects the previous song." width="92%" height="38" align="middle"></a></summary>

<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="op-previoussong-body-svg"><img src="art/op-previoussong-body.svg" alt="Selects the previous song of the setlist. If Playback plays, the service returns 409. The result is null. If the service runs without --allow-control, it returns 403.
 Responses: 200, 400, 403, 409, default" width="92%" height="1156" align="top"></a></div>

<details>
<summary><a name="btn-copy-svg"><img src="art/btn-copy.svg" alt="Copy as text" width="145" align="middle"></a></summary>

**Request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/previous-song' \
  -H 'Content-Type: application/json' \
  -d '{}'
```

**Request body**

```json
{}
```

**Response 200**

```json
{
  "ok": true,
  "result": null
}
```

</details>

</details>

<details id="op-jumptosection">
<summary><a name="op-jumptosection-row-svg"><img src="art/op-jumptosection-row.svg" alt="POST /command/section. Jumps to a section." width="92%" height="38" align="middle"></a></summary>

<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="op-jumptosection-body-svg"><img src="art/op-jumptosection-body.svg" alt="Moves the playhead to the start of the section in the body. A section number counts inside one song. The result is null. If the service runs without --allow-control, it returns 403. If the body has no section, the service returns 400.
 Responses: 200, 400, 403, 409, default" width="92%" height="1415" align="top"></a></div>

<details>
<summary><a name="btn-copy-svg"><img src="art/btn-copy.svg" alt="Copy as text" width="145" align="middle"></a></summary>

**Request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/section' \
  -H 'Content-Type: application/json' \
  -d '{"section": 4, "song": 2}'
```

**Request body**

```json
{
  "section": 4,
  "song": 2
}
```

**Response 200**

```json
{
  "ok": true,
  "result": null
}
```

</details>

</details>

<div id="tag-loops"><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="tag-loops-svg"><img src="art/tag-loops.svg" alt="Operation Loops. Turn the loops on or off. Needs --allow-control." width="92%" height="82" align="top"></a></div>

<details id="op-looponce">
<summary><a name="op-looponce-row-svg"><img src="art/op-looponce-row.svg" alt="POST /command/loop-once. Repeats the playing section once." width="92%" height="38" align="middle"></a></summary>

<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="op-looponce-body-svg"><img src="art/op-looponce-body.svg" alt="Turns the single loop on or off. The loop repeats the playing section once. Playback then turns it off. The result is null. If the service runs without --allow-control, it returns 403. If the body has no active, the service returns 400.
 Responses: 200, 400, 403, 409, default" width="92%" height="1314" align="top"></a></div>

<details>
<summary><a name="btn-copy-svg"><img src="art/btn-copy.svg" alt="Copy as text" width="145" align="middle"></a></summary>

**Request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/loop-once' \
  -H 'Content-Type: application/json' \
  -d '{"active": true}'
```

**Request body**

```json
{
  "active": true
}
```

**Response 200**

```json
{
  "ok": true,
  "result": null
}
```

</details>

</details>

<details id="op-loopinfinite">
<summary><a name="op-loopinfinite-row-svg"><img src="art/op-loopinfinite-row.svg" alt="POST /command/loop-infinite. Repeats the playing section until you stop it." width="92%" height="38" align="middle"></a></summary>

<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="op-loopinfinite-body-svg"><img src="art/op-loopinfinite-body.svg" alt="Turns the infinite loop on or off. The result is null. If the service runs without --allow-control, it returns 403. If the body has no active, the service returns 400.
 Responses: 200, 400, 403, 409, default" width="92%" height="1297" align="top"></a></div>

<details>
<summary><a name="btn-copy-svg"><img src="art/btn-copy.svg" alt="Copy as text" width="145" align="middle"></a></summary>

**Request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/loop-infinite' \
  -H 'Content-Type: application/json' \
  -d '{"active": true}'
```

**Request body**

```json
{
  "active": true
}
```

**Response 200**

```json
{
  "ok": true,
  "result": null
}
```

</details>

</details>

<details id="op-loopsection">
<summary><a name="op-loopsection-row-svg"><img src="art/op-loopsection-row.svg" alt="POST /command/loop-section. Loops one section." width="92%" height="38" align="middle"></a></summary>

<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="op-loopsection-body-svg"><img src="art/op-loopsection-body.svg" alt="Turns the loop of one section on or off. The result is null. If the service runs without --allow-control, it returns 403. If the body has no section, the service returns 400. If the body has no active, the service returns 400.
 Responses: 200, 400, 403, 409, default" width="92%" height="1532" align="top"></a></div>

<details>
<summary><a name="btn-copy-svg"><img src="art/btn-copy.svg" alt="Copy as text" width="145" align="middle"></a></summary>

**Request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/loop-section' \
  -H 'Content-Type: application/json' \
  -d '{"section": 3, "active": true, "song": 1}'
```

**Request body**

```json
{
  "section": 3,
  "active": true,
  "song": 1
}
```

**Response 200**

```json
{
  "ok": true,
  "result": null
}
```

</details>

</details>

<div id="tag-lengths"><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="tag-lengths-svg"><img src="art/tag-lengths.svg" alt="Operation Lengths. Find the length of songs. Needs --allow-control." width="92%" height="82" align="top"></a></div>

<details id="op-walksetlist">
<summary><a name="op-walksetlist-row-svg"><img src="art/op-walksetlist-row.svg" alt="POST /command/walk-setlist. Reads the order of the setlist." width="92%" height="38" align="middle"></a></summary>

<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="op-walksetlist-body-svg"><img src="art/op-walksetlist-body.svg" alt="Steps through the setlist to learn the song order. Playback MUST be stopped, or the service returns 409. The result is the list of song IDs in setlist order. The walk takes about 2 seconds for each song. If the service runs without --allow-control, it returns 403.
 Responses: 200, 400, 403, 409, def" width="92%" height="1365" align="top"></a></div>

<details>
<summary><a name="btn-copy-svg"><img src="art/btn-copy.svg" alt="Copy as text" width="145" align="middle"></a></summary>

**Request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/walk-setlist' \
  -H 'Content-Type: application/json' \
  -d '{"measure": "quick"}'
```

**Request body**

```json
{
  "measure": "quick"
}
```

**Response 200**

```json
{
  "ok": true,
  "result": null
}
```

</details>

</details>

<details id="op-measuresong">
<summary><a name="op-measuresong-row-svg"><img src="art/op-measuresong-row.svg" alt="POST /command/measure-song. Measures the length of the selected song." width="92%" height="38" align="middle"></a></summary>

<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="op-measuresong-body-svg"><img src="art/op-measuresong-body.svg" alt="Measures the song that Playback has selected. Playback MUST be stopped, or the service returns 409. The result is an object that holds the songId and the duration. If the service runs without --allow-control, it returns 403.
 Responses: 200, 400, 403, 409, default" width="92%" height="1314" align="top"></a></div>

<details>
<summary><a name="btn-copy-svg"><img src="art/btn-copy.svg" alt="Copy as text" width="145" align="middle"></a></summary>

**Request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/measure-song' \
  -H 'Content-Type: application/json' \
  -d '{"precise": false}'
```

**Request body**

```json
{
  "precise": false
}
```

**Response 200**

```json
{
  "ok": true,
  "result": null
}
```

</details>

</details>

<details id="op-measuresetlist">
<summary><a name="op-measuresetlist-row-svg"><img src="art/op-measuresetlist-row.svg" alt="POST /command/measure-setlist. Measures the length of every song." width="92%" height="38" align="middle"></a></summary>

<div><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="op-measuresetlist-body-svg"><img src="art/op-measuresetlist-body.svg" alt="Walks the setlist and measures each song. Playback MUST be stopped, or the service returns 409. The result maps each song ID to its measured length. If the service runs without --allow-control, it returns 403.
 Responses: 200, 400, 403, 409, default" width="92%" height="1314" align="top"></a></div>

<details>
<summary><a name="btn-copy-svg"><img src="art/btn-copy.svg" alt="Copy as text" width="145" align="middle"></a></summary>

**Request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/measure-setlist' \
  -H 'Content-Type: application/json' \
  -d '{"precise": false}'
```

**Request body**

```json
{
  "precise": false
}
```

**Response 200**

```json
{
  "ok": true,
  "result": null
}
```

</details>

</details>

<div id="errors"><a name="spacer-svg"><img src="art/spacer.svg" alt="" width="17" height="1" align="top"></a><a name="section-errors-svg"><img src="art/section-errors.svg" alt="Errors" width="92%" height="400" align="top"></a></div>

## Command-line tool

`playback-api` finds Playback, shows its state, and records events. It needs Python 3.9 or newer.

**You need:** Playback with **Allow Remote Connections** on. Playback can turn it off when it restarts.

### Install

1. Download the `.whl` file from the [latest release](../../releases/latest).
2. Run this command:

```bash
pip install playback_api-*-py3-none-any.whl
```

- **Without install:** download this folder and run `python3 -m playback_api` inside it.
- **Name:** use `python3 -m playback_api` instead of `playback-api` if you did not install.

### Try it

```bash
playback-api find            # is Playback on this computer?
playback-api find --scan     # not here? search your network for it
playback-api state --scan    # show what Playback is doing now
playback-api listen --scan   # live feed: song started, paused, resumed, ...
playback-api replay capture.jsonl   # replay a saved capture offline
```

- **Search:** the tool looks on your computer first. `--scan` also searches your network. Without `--scan` it never searches.
- **Address:** if you know it, use `--host <HOST>`.

### Control Playback

Control is off until you ask for it. These commands send controls:

```bash
playback-api play 2 --scan     # select song 2, then play
playback-api pause --scan
playback-api select 3 --scan   # choose song 3 (only works while stopped)
```

- **Song numbers:** a number is the place of the song in the setlist (1, 2, 3 ...).
- **First use:** the tool learns the order by stepping through the setlist. Do it while Playback does not play.

### Record a rehearsal

```bash
playback-api capture rehearsal.jsonl --hours 5     # listens only; sends nothing
playback-api replay rehearsal.jsonl                # turn it into events later
```

The tool reconnects by itself, so it can run through a whole practice.

### Faster play, pause, and stop

Playback reports its transport state once a second. The `--fast` option (or `fast_transport=True`) announces play, pause, and stop from the command itself.

```bash
playback-api listen --fast
```

- **Gain:** about half a second sooner on average. Quick taps are no longer lost.
- **Provisional events:** they carry `provisional: true`. The next heartbeat confirms them quietly.
- **Not confirmed:** you get `transport.reverted` with the real state.

### Song lengths

Playback never reports the length of a song. A seek far past the end stops at the end, and the heartbeat says where. That spot is the start of the final measure. It is the length to use for countdowns and plans.

```bash
playback-api measure-songs              # about 6 s per song, reads the start of the final measure (recommended)
playback-api measure-songs --precise    # optional, about 17 s per song: the end of the audio tail, and whether the song stops or carries on
playback-api walk-setlist --measure quick   # find the song order and measure in one pass
```

- **Needs:** control allowed, you stop the transport, and no loop armed (precise).
- **After:** the song, position, and fade go back.
- **Where it shows:** in `/setlist` and `state`, `duration` has the length. `durationSource` says where it came from: `file`, `measured-quick`, or `measured-precise`.
- **Order:** a quick value never replaces a precise one.

### Loops

State shows `singleLoop`, `infiniteLoop`, and `midiMuted`. Start the service with `--allow-control` first.

```bash
curl -X POST localhost:8787/command/loop-once -d '{"active": true}'      # repeat the playing section once
curl -X POST localhost:8787/command/loop-infinite -d '{"active": true}'  # repeat until switched off
```

### Use it from other programs

Start the service, then call it from any program. The API above describes every route.

```bash
playback-api serve --scan                    # read-only
playback-api serve --scan --allow-control    # also lets programs control Playback
```

## Know before you use it

- **There is no password.** Playback does not use one on this connection. Anyone on your network can control it. Use it only on a network you trust.
- **Names and lengths:** Playback does not share them. You can add them in a file (see `data/example-setlist.json`).
- **More detail:** see [`docs-reference.md`](docs-reference.md) and [`PROTOCOL.md`](PROTOCOL.md). `PROTOCOL.md` describes the WebSocket protocol of Playback.

## License

GNU GPL v3. See [`LICENSE`](LICENSE).
