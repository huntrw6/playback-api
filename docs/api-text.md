# MultiTracks Playback API

<img src="badges/version.svg" alt="version 2.2.0" height="20">

**Read song/transport state and control it on device or over the local network.**

Unofficial. Not made by or connected to MultiTracks.

This page describes the small web service that the `playback-api serve` command starts. It reads the state of MultiTracks Playback and sends commands to it. Playback can change its protocol and break this service.

The service has no password and no token. Anyone who can reach the port can read the state. Use it only on a network that you trust.

By default, the service is read only. The commands in the Transport, Songs and sections, Loops, and Lengths groups work only when you start it with `--allow-control`. Without this option, each of them returns `403`.

License: [GNU GPL v3.0 or later](https://spdx.org/licenses/GPL-3.0-or-later.html)

> [!TIP]
> The full reference page has filters, tables, and the dark theme: [`index.html`](index.html).

## Contents

- [Connection](#connection)
- [Operation State](#operation-state) (4)
- [Operation Transport](#operation-transport) (6)
- [Operation Songs and sections](#operation-songs-and-sections) (4)
- [Operation Loops](#operation-loops) (3)
- [Operation Lengths](#operation-lengths) (3)
- [Errors](#errors)

## Connection

### Base URL

Add the path of each operation to this address.

```text
http://127.0.0.1:8787
```

The address is `http://{host}:{port}`. Change these values to match your setup.

| Name | Default | Description |
|---|---|---|
| `host` | `127.0.0.1` | The address that the service listens on. The `--bind` option sets it. |
| `port` | `8787` | The port that the service listens on. The `--http-port` option sets it. |

### Authentication

This API has no authentication. Send each request without credentials.

## Operation State

Read the state of Playback, its events, and its setlist.

<details>
<summary><img src="badges/get.svg" alt="GET" height="22" align="absmiddle"> <code>/state</code> &nbsp;Returns the current state of Playback.</summary>

Returns the current state as one JSON object. The state includes the song, the position, and whether Playback plays.

**Responses**

| Code | Description |
|---|---|
| `200` | The current state. |
| `default` | Any other result. This page does not document it. |

**Response Body** (`200`)

`application/json` · State

| Field Name | Type | Description |
|---|---|---|
| `connected` | boolean | The value `true` means the service has a connection to Playback. |
| `lastError` | string or null | The last connection error, or `null`. |
| `songId` | integer or null | The real ID of the song that Playback has selected. |
| `songNumber` | integer or null | The place of the song in the setlist, from 1. |
| `songName` | string or null | The name of the song, if a data file gives it. |
| `songCount` | integer or null | The number of songs in the setlist, if the service knows it. |
| `position` | number or null | The position in the song, in seconds. |
| `playing` | boolean or null | The value `true` means Playback plays. |
| `pad` | boolean or null | The state of the pad. |
| `duration` | number or null | The length of the song, in seconds, if the service knows it. |
| `durationSource` | string or null | The source of the length. The values are `file`, `measured-quick`, and `measured-precise`. |
| `remaining` | number or null | The time left in the song, in seconds. |
| `sectionId` | integer or null | The real ID of the section that plays. |
| `sectionNumber` | integer or null | The place of the section in the song, from 1. |
| `fadedOut` | boolean or null | The value `true` means the tracks are out. The value `null` means unknown. |
| `setlistVersion` | integer or null | The version number of the setlist. |
| `setlist` | array of integer | The song IDs in setlist order. The list is empty until the service learns the order. |
| `setlistState` | string or null | The state of the setlist. The values are `ready`, `downloading`, `unsaved`, and `midi-cues-unsaved`. |
| `infiniteLoop` | boolean or null | The state of the infinite loop. The value `null` means unknown. |
| `fastTransport` | boolean | The value `true` means the service runs with `--fast`. |
| `singleLoop` | boolean or null | The state of the single loop. The value `null` means unknown. |
| `midiMuted` | boolean or null | The state of the MUTE MIDI toggle. The value `null` means unknown. |
| `setlistId` | integer or null | The ID of the setlist, if the service saw it load. |
| `setlistName` | string or null | The name of the setlist, if the service saw it load. |
| `muted` | array of string | The mixer channels that have the mute on. |
| `soloed` | array of string | The mixer channels that have the solo on. |
| `heartbeatAge` | number or null | The seconds since the last message from Playback. |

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

**Example request**

```bash
curl -X GET 'http://127.0.0.1:8787/state'
```

</details>

<details>
<summary><img src="badges/get.svg" alt="GET" height="22" align="absmiddle"> <code>/events</code> &nbsp;Returns the recent events.</summary>

Returns the events that the service kept in memory, as a JSON array. Each event has a `seq` number. The `since` parameter returns only the events that have a larger `seq`.

**Parameters**

| Name | In | Type | Description |
|---|---|---|---|
| `since` | query | integer | A `seq` number. The default is `0`, which returns all kept events. Default: `0`. |

**Responses**

| Code | Description |
|---|---|
| `200` | The kept events, oldest first. |
| `default` | Any other result. This page does not document it. |

**Response Body** (`200`)

`application/json` · array of Event

| Field Name | Type | Description |
|---|---|---|
| `type` | string | **REQUIRED**. The name of the event, such as `song.started`, `song.paused`, or `song.resumed`. |
| `ts` | number | **REQUIRED**. The time of the event, in seconds since 1970. |
| `seq` | integer | **REQUIRED**. The number of the event. It grows by one for each event. |

```json
[
  {
    "type": "song.started",
    "ts": 1767225600.0,
    "seq": 121
  }
]
```

**Example request**

```bash
curl -X GET 'http://127.0.0.1:8787/events'
```

</details>

<details>
<summary><img src="badges/get.svg" alt="GET" height="22" align="absmiddle"> <code>/setlist</code> &nbsp;Returns the setlist.</summary>

Returns the songs in setlist order. Each song has a number, an ID, a name, a length, and a list of sections. The `name` and the `duration` are `null` if the service does not know them.

**Responses**

| Code | Description |
|---|---|
| `200` | The setlist. |
| `default` | Any other result. This page does not document it. |

**Response Body** (`200`)

`application/json` · Setlist

| Field Name | Type | Description |
|---|---|---|
| `version` | integer or null | **REQUIRED**. The version number of the setlist. |
| `songs` | array of object | **REQUIRED**. The songs, in setlist order. |
| `songs[].number` | integer | The place of the song in the setlist, from 1. |
| `songs[].id` | integer | The real ID of the song. |
| `songs[].name` | string or null | The name of the song, if a data file gives it. |
| `songs[].duration` | number or null | The length of the song, in seconds. |
| `songs[].durationSource` | string or null | The source of the length. The values are `file`, `measured-quick`, and `measured-precise`. |
| `songs[].sections` | array of object | The sections of the song. |
| `songs[].sections[].number` | integer | The place of the section in the song, from 1. |
| `songs[].sections[].id` | integer | The real ID of the section. |
| `songs[].sections[].start` | number | The start of the section, in seconds. |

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

**Example request**

```bash
curl -X GET 'http://127.0.0.1:8787/setlist'
```

</details>

<details>
<summary><img src="badges/get.svg" alt="GET" height="22" align="absmiddle"> <code>/stream</code> &nbsp;Streams the events of Playback.</summary>

Opens a Server-Sent Events stream and keeps it open. The first message has the event name `state` and the current state as its data. Each later message has one event. The event name is the `type` of the event, and the data is the event as JSON. If the stream is quiet, the service sends the comment `: keepalive` every 15 seconds.

**Responses**

| Code | Description |
|---|---|
| `200` | The service opened the stream. |
| `default` | Any other result. This page does not document it. |

**Response Body** (`200`)

`text/event-stream` · string


```json
event: state
data: {"songId": 91000001, "playing": false}

event: song.started
data: {"type": "song.started", "ts": 1767225600.0, "seq": 121}

: keepalive

```

**Example request**

```bash
curl -X GET 'http://127.0.0.1:8787/stream'
```

</details>

## Operation Transport

Play, pause, seek, and set the pad and the fade. Needs `--allow-control`.

<details>
<summary><img src="badges/post.svg" alt="POST" height="22" align="absmiddle"> <code>/command/play</code> &nbsp;Starts playback.</summary>

Sends the play command to Playback. The `result` is `null`. If the service runs without `--allow-control`, it returns `403`.

**Request Body**

The command needs no body.

`application/json` · object


```json
{}
```

**Responses**

| Code | Description |
|---|---|
| `200` | Playback accepted the command. |
| `400` | The body is not valid JSON, or it lacks a needed field, or a value has the wrong type. `application/json` · CommandError (see [Errors](#errors)) |
| `403` | The service runs without `--allow-control`. `application/json` · CommandError (see [Errors](#errors)) |
| `409` | Playback refused the command. Playback has no connection, or a safety rule blocked it, or the song or the section is unknown. `application/json` · CommandError (see [Errors](#errors)) |
| `default` | Any other result. This page does not document it. |

**Response Body** (`200`)

`application/json` · CommandResult

| Field Name | Type | Description |
|---|---|---|
| `ok` | boolean | **REQUIRED**. The value is always `true`. |
| `result` | any | **REQUIRED**. The value that the command returns. Most commands return `null`. |

```json
{
  "ok": true,
  "result": null
}
```

**Example request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/play' \
  -H 'Content-Type: application/json' \
  -d '{}'
```

</details>

<details>
<summary><img src="badges/post.svg" alt="POST" height="22" align="absmiddle"> <code>/command/pause</code> &nbsp;Pauses playback.</summary>

Sends the pause command to Playback. The `result` is `null`. If the service runs without `--allow-control`, it returns `403`.

**Request Body**

The command needs no body.

`application/json` · object


```json
{}
```

**Responses**

| Code | Description |
|---|---|
| `200` | Playback accepted the command. |
| `400` | The body is not valid JSON, or it lacks a needed field, or a value has the wrong type. `application/json` · CommandError (see [Errors](#errors)) |
| `403` | The service runs without `--allow-control`. `application/json` · CommandError (see [Errors](#errors)) |
| `409` | Playback refused the command. Playback has no connection, or a safety rule blocked it, or the song or the section is unknown. `application/json` · CommandError (see [Errors](#errors)) |
| `default` | Any other result. This page does not document it. |

**Response Body** (`200`)

`application/json` · CommandResult

| Field Name | Type | Description |
|---|---|---|
| `ok` | boolean | **REQUIRED**. The value is always `true`. |
| `result` | any | **REQUIRED**. The value that the command returns. Most commands return `null`. |

```json
{
  "ok": true,
  "result": null
}
```

**Example request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/pause' \
  -H 'Content-Type: application/json' \
  -d '{}'
```

</details>

<details>
<summary><img src="badges/post.svg" alt="POST" height="22" align="absmiddle"> <code>/command/return-to-start</code> &nbsp;Returns to the start of the song.</summary>

Sends the return-to-start command to Playback. The `result` is `null`. If the service runs without `--allow-control`, it returns `403`.

**Request Body**

The command needs no body.

`application/json` · object


```json
{}
```

**Responses**

| Code | Description |
|---|---|
| `200` | Playback accepted the command. |
| `400` | The body is not valid JSON, or it lacks a needed field, or a value has the wrong type. `application/json` · CommandError (see [Errors](#errors)) |
| `403` | The service runs without `--allow-control`. `application/json` · CommandError (see [Errors](#errors)) |
| `409` | Playback refused the command. Playback has no connection, or a safety rule blocked it, or the song or the section is unknown. `application/json` · CommandError (see [Errors](#errors)) |
| `default` | Any other result. This page does not document it. |

**Response Body** (`200`)

`application/json` · CommandResult

| Field Name | Type | Description |
|---|---|---|
| `ok` | boolean | **REQUIRED**. The value is always `true`. |
| `result` | any | **REQUIRED**. The value that the command returns. Most commands return `null`. |

```json
{
  "ok": true,
  "result": null
}
```

**Example request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/return-to-start' \
  -H 'Content-Type: application/json' \
  -d '{}'
```

</details>

<details>
<summary><img src="badges/post.svg" alt="POST" height="22" align="absmiddle"> <code>/command/seek</code> &nbsp;Moves to a time in the song.</summary>

Moves the playhead to the time in the body. The `result` is `null`. If the service runs without `--allow-control`, it returns `403`. If the body has no `seconds`, the service returns `400`.

**Request Body** **\*** required

`application/json` · object

| Field Name | Type | Description |
|---|---|---|
| `seconds` | number | **REQUIRED**. The time in the song, in seconds. |

```json
{
  "seconds": 90.5
}
```

**Responses**

| Code | Description |
|---|---|
| `200` | Playback accepted the command. |
| `400` | The body is not valid JSON, or it lacks a needed field, or a value has the wrong type. `application/json` · CommandError (see [Errors](#errors)) |
| `403` | The service runs without `--allow-control`. `application/json` · CommandError (see [Errors](#errors)) |
| `409` | Playback refused the command. Playback has no connection, or a safety rule blocked it, or the song or the section is unknown. `application/json` · CommandError (see [Errors](#errors)) |
| `default` | Any other result. This page does not document it. |

**Response Body** (`200`)

`application/json` · CommandResult

| Field Name | Type | Description |
|---|---|---|
| `ok` | boolean | **REQUIRED**. The value is always `true`. |
| `result` | any | **REQUIRED**. The value that the command returns. Most commands return `null`. |

```json
{
  "ok": true,
  "result": null
}
```

**Example request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/seek' \
  -H 'Content-Type: application/json' \
  -d '{"seconds": 90.5}'
```

</details>

<details>
<summary><img src="badges/post.svg" alt="POST" height="22" align="absmiddle"> <code>/command/pad</code> &nbsp;Turns the pad on or off.</summary>

Turns the pad of Playback on or off. The `result` is `null`. If the service runs without `--allow-control`, it returns `403`. If the body has no `on`, the service returns `400`.

**Request Body** **\*** required

`application/json` · object

| Field Name | Type | Description |
|---|---|---|
| `on` | boolean | **REQUIRED**. The value `true` turns the pad on. The value `false` turns it off. |

```json
{
  "on": true
}
```

**Responses**

| Code | Description |
|---|---|
| `200` | Playback accepted the command. |
| `400` | The body is not valid JSON, or it lacks a needed field, or a value has the wrong type. `application/json` · CommandError (see [Errors](#errors)) |
| `403` | The service runs without `--allow-control`. `application/json` · CommandError (see [Errors](#errors)) |
| `409` | Playback refused the command. Playback has no connection, or a safety rule blocked it, or the song or the section is unknown. `application/json` · CommandError (see [Errors](#errors)) |
| `default` | Any other result. This page does not document it. |

**Response Body** (`200`)

`application/json` · CommandResult

| Field Name | Type | Description |
|---|---|---|
| `ok` | boolean | **REQUIRED**. The value is always `true`. |
| `result` | any | **REQUIRED**. The value that the command returns. Most commands return `null`. |

```json
{
  "ok": true,
  "result": null
}
```

**Example request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/pad' \
  -H 'Content-Type: application/json' \
  -d '{"on": true}'
```

</details>

<details>
<summary><img src="badges/post.svg" alt="POST" height="22" align="absmiddle"> <code>/command/fade</code> &nbsp;Fades the tracks out or in.</summary>

Fades the tracks out or back in. The `result` is `null`. If the service runs without `--allow-control`, it returns `403`. If the body has no `out`, the service returns `400`.

**Request Body** **\*** required

`application/json` · object

| Field Name | Type | Description |
|---|---|---|
| `out` | boolean | **REQUIRED**. The value `true` fades the tracks out. The value `false` fades them back in. |

```json
{
  "out": true
}
```

**Responses**

| Code | Description |
|---|---|
| `200` | Playback accepted the command. |
| `400` | The body is not valid JSON, or it lacks a needed field, or a value has the wrong type. `application/json` · CommandError (see [Errors](#errors)) |
| `403` | The service runs without `--allow-control`. `application/json` · CommandError (see [Errors](#errors)) |
| `409` | Playback refused the command. Playback has no connection, or a safety rule blocked it, or the song or the section is unknown. `application/json` · CommandError (see [Errors](#errors)) |
| `default` | Any other result. This page does not document it. |

**Response Body** (`200`)

`application/json` · CommandResult

| Field Name | Type | Description |
|---|---|---|
| `ok` | boolean | **REQUIRED**. The value is always `true`. |
| `result` | any | **REQUIRED**. The value that the command returns. Most commands return `null`. |

```json
{
  "ok": true,
  "result": null
}
```

**Example request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/fade' \
  -H 'Content-Type: application/json' \
  -d '{"out": true}'
```

</details>

## Operation Songs and sections

Select songs and jump to sections. Needs `--allow-control`.

<details>
<summary><img src="badges/post.svg" alt="POST" height="22" align="absmiddle"> <code>/command/select-song</code> &nbsp;Selects a song.</summary>

Selects the song in the body. If Playback plays, the service returns `409`. If the song is not in the setlist, the service also returns `409`. The `result` is `null`. If the service runs without `--allow-control`, it returns `403`. If the body has no `song`, the service returns `400`.

**Request Body** **\*** required

`application/json` · object

| Field Name | Type | Description |
|---|---|---|
| `song` | integer | **REQUIRED**. The number of the song in the setlist, or the real ID of the song. |

```json
{
  "song": 3
}
```

**Responses**

| Code | Description |
|---|---|
| `200` | Playback accepted the command. |
| `400` | The body is not valid JSON, or it lacks a needed field, or a value has the wrong type. `application/json` · CommandError (see [Errors](#errors)) |
| `403` | The service runs without `--allow-control`. `application/json` · CommandError (see [Errors](#errors)) |
| `409` | Playback refused the command. Playback has no connection, or a safety rule blocked it, or the song or the section is unknown. `application/json` · CommandError (see [Errors](#errors)) |
| `default` | Any other result. This page does not document it. |

**Response Body** (`200`)

`application/json` · CommandResult

| Field Name | Type | Description |
|---|---|---|
| `ok` | boolean | **REQUIRED**. The value is always `true`. |
| `result` | any | **REQUIRED**. The value that the command returns. Most commands return `null`. |

```json
{
  "ok": true,
  "result": null
}
```

**Example request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/select-song' \
  -H 'Content-Type: application/json' \
  -d '{"song": 3}'
```

</details>

<details>
<summary><img src="badges/post.svg" alt="POST" height="22" align="absmiddle"> <code>/command/next-song</code> &nbsp;Selects the next song.</summary>

Selects the next song of the setlist. If Playback plays, the service returns `409`. The `result` is `null`. If the service runs without `--allow-control`, it returns `403`.

**Request Body**

The command needs no body.

`application/json` · object


```json
{}
```

**Responses**

| Code | Description |
|---|---|
| `200` | Playback accepted the command. |
| `400` | The body is not valid JSON, or it lacks a needed field, or a value has the wrong type. `application/json` · CommandError (see [Errors](#errors)) |
| `403` | The service runs without `--allow-control`. `application/json` · CommandError (see [Errors](#errors)) |
| `409` | Playback refused the command. Playback has no connection, or a safety rule blocked it, or the song or the section is unknown. `application/json` · CommandError (see [Errors](#errors)) |
| `default` | Any other result. This page does not document it. |

**Response Body** (`200`)

`application/json` · CommandResult

| Field Name | Type | Description |
|---|---|---|
| `ok` | boolean | **REQUIRED**. The value is always `true`. |
| `result` | any | **REQUIRED**. The value that the command returns. Most commands return `null`. |

```json
{
  "ok": true,
  "result": null
}
```

**Example request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/next-song' \
  -H 'Content-Type: application/json' \
  -d '{}'
```

</details>

<details>
<summary><img src="badges/post.svg" alt="POST" height="22" align="absmiddle"> <code>/command/previous-song</code> &nbsp;Selects the previous song.</summary>

Selects the previous song of the setlist. If Playback plays, the service returns `409`. The `result` is `null`. If the service runs without `--allow-control`, it returns `403`.

**Request Body**

The command needs no body.

`application/json` · object


```json
{}
```

**Responses**

| Code | Description |
|---|---|
| `200` | Playback accepted the command. |
| `400` | The body is not valid JSON, or it lacks a needed field, or a value has the wrong type. `application/json` · CommandError (see [Errors](#errors)) |
| `403` | The service runs without `--allow-control`. `application/json` · CommandError (see [Errors](#errors)) |
| `409` | Playback refused the command. Playback has no connection, or a safety rule blocked it, or the song or the section is unknown. `application/json` · CommandError (see [Errors](#errors)) |
| `default` | Any other result. This page does not document it. |

**Response Body** (`200`)

`application/json` · CommandResult

| Field Name | Type | Description |
|---|---|---|
| `ok` | boolean | **REQUIRED**. The value is always `true`. |
| `result` | any | **REQUIRED**. The value that the command returns. Most commands return `null`. |

```json
{
  "ok": true,
  "result": null
}
```

**Example request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/previous-song' \
  -H 'Content-Type: application/json' \
  -d '{}'
```

</details>

<details>
<summary><img src="badges/post.svg" alt="POST" height="22" align="absmiddle"> <code>/command/section</code> &nbsp;Jumps to a section.</summary>

Moves the playhead to the start of the section in the body. A section number counts inside one song. The `result` is `null`. If the service runs without `--allow-control`, it returns `403`. If the body has no `section`, the service returns `400`.

**Request Body** **\*** required

`application/json` · object

| Field Name | Type | Description |
|---|---|---|
| `section` | integer | **REQUIRED**. The number of the section in the song, or the real ID of the section. |
| `song` | integer | The song for a section number. The default is the song that Playback has selected. |

```json
{
  "section": 4,
  "song": 2
}
```

**Responses**

| Code | Description |
|---|---|
| `200` | Playback accepted the command. |
| `400` | The body is not valid JSON, or it lacks a needed field, or a value has the wrong type. `application/json` · CommandError (see [Errors](#errors)) |
| `403` | The service runs without `--allow-control`. `application/json` · CommandError (see [Errors](#errors)) |
| `409` | Playback refused the command. Playback has no connection, or a safety rule blocked it, or the song or the section is unknown. `application/json` · CommandError (see [Errors](#errors)) |
| `default` | Any other result. This page does not document it. |

**Response Body** (`200`)

`application/json` · CommandResult

| Field Name | Type | Description |
|---|---|---|
| `ok` | boolean | **REQUIRED**. The value is always `true`. |
| `result` | any | **REQUIRED**. The value that the command returns. Most commands return `null`. |

```json
{
  "ok": true,
  "result": null
}
```

**Example request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/section' \
  -H 'Content-Type: application/json' \
  -d '{"section": 4, "song": 2}'
```

</details>

## Operation Loops

Turn the loops on or off. Needs `--allow-control`.

<details>
<summary><img src="badges/post.svg" alt="POST" height="22" align="absmiddle"> <code>/command/loop-once</code> &nbsp;Repeats the playing section once.</summary>

Turns the single loop on or off. The loop repeats the playing section once. Playback then turns it off. The `result` is `null`. If the service runs without `--allow-control`, it returns `403`. If the body has no `active`, the service returns `400`.

**Request Body** **\*** required

`application/json` · object

| Field Name | Type | Description |
|---|---|---|
| `active` | boolean | **REQUIRED**. The value `true` turns the loop on. The value `false` turns it off. |

```json
{
  "active": true
}
```

**Responses**

| Code | Description |
|---|---|
| `200` | Playback accepted the command. |
| `400` | The body is not valid JSON, or it lacks a needed field, or a value has the wrong type. `application/json` · CommandError (see [Errors](#errors)) |
| `403` | The service runs without `--allow-control`. `application/json` · CommandError (see [Errors](#errors)) |
| `409` | Playback refused the command. Playback has no connection, or a safety rule blocked it, or the song or the section is unknown. `application/json` · CommandError (see [Errors](#errors)) |
| `default` | Any other result. This page does not document it. |

**Response Body** (`200`)

`application/json` · CommandResult

| Field Name | Type | Description |
|---|---|---|
| `ok` | boolean | **REQUIRED**. The value is always `true`. |
| `result` | any | **REQUIRED**. The value that the command returns. Most commands return `null`. |

```json
{
  "ok": true,
  "result": null
}
```

**Example request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/loop-once' \
  -H 'Content-Type: application/json' \
  -d '{"active": true}'
```

</details>

<details>
<summary><img src="badges/post.svg" alt="POST" height="22" align="absmiddle"> <code>/command/loop-infinite</code> &nbsp;Repeats the playing section until you stop it.</summary>

Turns the infinite loop on or off. The `result` is `null`. If the service runs without `--allow-control`, it returns `403`. If the body has no `active`, the service returns `400`.

**Request Body** **\*** required

`application/json` · object

| Field Name | Type | Description |
|---|---|---|
| `active` | boolean | **REQUIRED**. The value `true` turns the loop on. The value `false` turns it off. |

```json
{
  "active": true
}
```

**Responses**

| Code | Description |
|---|---|
| `200` | Playback accepted the command. |
| `400` | The body is not valid JSON, or it lacks a needed field, or a value has the wrong type. `application/json` · CommandError (see [Errors](#errors)) |
| `403` | The service runs without `--allow-control`. `application/json` · CommandError (see [Errors](#errors)) |
| `409` | Playback refused the command. Playback has no connection, or a safety rule blocked it, or the song or the section is unknown. `application/json` · CommandError (see [Errors](#errors)) |
| `default` | Any other result. This page does not document it. |

**Response Body** (`200`)

`application/json` · CommandResult

| Field Name | Type | Description |
|---|---|---|
| `ok` | boolean | **REQUIRED**. The value is always `true`. |
| `result` | any | **REQUIRED**. The value that the command returns. Most commands return `null`. |

```json
{
  "ok": true,
  "result": null
}
```

**Example request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/loop-infinite' \
  -H 'Content-Type: application/json' \
  -d '{"active": true}'
```

</details>

<details>
<summary><img src="badges/post.svg" alt="POST" height="22" align="absmiddle"> <code>/command/loop-section</code> &nbsp;Loops one section.</summary>

Turns the loop of one section on or off. The `result` is `null`. If the service runs without `--allow-control`, it returns `403`. If the body has no `section`, the service returns `400`. If the body has no `active`, the service returns `400`.

**Request Body** **\*** required

`application/json` · object

| Field Name | Type | Description |
|---|---|---|
| `section` | integer | **REQUIRED**. The number of the section in the song, or the real ID of the section. |
| `active` | boolean | **REQUIRED**. The value `true` turns the loop on. The value `false` turns it off. |
| `song` | integer | The song for a section number. The default is the song that Playback has selected. |

```json
{
  "section": 3,
  "active": true,
  "song": 1
}
```

**Responses**

| Code | Description |
|---|---|
| `200` | Playback accepted the command. |
| `400` | The body is not valid JSON, or it lacks a needed field, or a value has the wrong type. `application/json` · CommandError (see [Errors](#errors)) |
| `403` | The service runs without `--allow-control`. `application/json` · CommandError (see [Errors](#errors)) |
| `409` | Playback refused the command. Playback has no connection, or a safety rule blocked it, or the song or the section is unknown. `application/json` · CommandError (see [Errors](#errors)) |
| `default` | Any other result. This page does not document it. |

**Response Body** (`200`)

`application/json` · CommandResult

| Field Name | Type | Description |
|---|---|---|
| `ok` | boolean | **REQUIRED**. The value is always `true`. |
| `result` | any | **REQUIRED**. The value that the command returns. Most commands return `null`. |

```json
{
  "ok": true,
  "result": null
}
```

**Example request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/loop-section' \
  -H 'Content-Type: application/json' \
  -d '{"section": 3, "active": true, "song": 1}'
```

</details>

## Operation Lengths

Find the length of songs. Needs `--allow-control`.

<details>
<summary><img src="badges/post.svg" alt="POST" height="22" align="absmiddle"> <code>/command/walk-setlist</code> &nbsp;Reads the order of the setlist.</summary>

Steps through the setlist to learn the song order. Playback **MUST** be stopped, or the service returns `409`. The `result` is the list of song IDs in setlist order. The walk takes about 2 seconds for each song. If the service runs without `--allow-control`, it returns `403`.

**Request Body** **\*** required

`application/json` · object

| Field Name | Type | Description |
|---|---|---|
| `measure` | string | Set `quick` or `precise` to measure the length of each song during the walk. If you leave it out, the walk measures nothing. |

```json
{
  "measure": "quick"
}
```

**Responses**

| Code | Description |
|---|---|
| `200` | Playback accepted the command. |
| `400` | The body is not valid JSON, or it lacks a needed field, or a value has the wrong type. `application/json` · CommandError (see [Errors](#errors)) |
| `403` | The service runs without `--allow-control`. `application/json` · CommandError (see [Errors](#errors)) |
| `409` | Playback refused the command. Playback has no connection, or a safety rule blocked it, or the song or the section is unknown. `application/json` · CommandError (see [Errors](#errors)) |
| `default` | Any other result. This page does not document it. |

**Response Body** (`200`)

`application/json` · CommandResult

| Field Name | Type | Description |
|---|---|---|
| `ok` | boolean | **REQUIRED**. The value is always `true`. |
| `result` | any | **REQUIRED**. The value that the command returns. Most commands return `null`. |

```json
{
  "ok": true,
  "result": null
}
```

**Example request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/walk-setlist' \
  -H 'Content-Type: application/json' \
  -d '{"measure": "quick"}'
```

</details>

<details>
<summary><img src="badges/post.svg" alt="POST" height="22" align="absmiddle"> <code>/command/measure-song</code> &nbsp;Measures the length of the selected song.</summary>

Measures the song that Playback has selected. Playback **MUST** be stopped, or the service returns `409`. The `result` is an object that holds the `songId` and the `duration`. If the service runs without `--allow-control`, it returns `403`.

**Request Body** **\*** required

`application/json` · object

| Field Name | Type | Description |
|---|---|---|
| `precise` | boolean | The value `true` also plays the last seconds of the song in silence. The default is `false`. |

```json
{
  "precise": false
}
```

**Responses**

| Code | Description |
|---|---|
| `200` | Playback accepted the command. |
| `400` | The body is not valid JSON, or it lacks a needed field, or a value has the wrong type. `application/json` · CommandError (see [Errors](#errors)) |
| `403` | The service runs without `--allow-control`. `application/json` · CommandError (see [Errors](#errors)) |
| `409` | Playback refused the command. Playback has no connection, or a safety rule blocked it, or the song or the section is unknown. `application/json` · CommandError (see [Errors](#errors)) |
| `default` | Any other result. This page does not document it. |

**Response Body** (`200`)

`application/json` · CommandResult

| Field Name | Type | Description |
|---|---|---|
| `ok` | boolean | **REQUIRED**. The value is always `true`. |
| `result` | any | **REQUIRED**. The value that the command returns. Most commands return `null`. |

```json
{
  "ok": true,
  "result": null
}
```

**Example request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/measure-song' \
  -H 'Content-Type: application/json' \
  -d '{"precise": false}'
```

</details>

<details>
<summary><img src="badges/post.svg" alt="POST" height="22" align="absmiddle"> <code>/command/measure-setlist</code> &nbsp;Measures the length of every song.</summary>

Walks the setlist and measures each song. Playback **MUST** be stopped, or the service returns `409`. The `result` maps each song ID to its measured length. If the service runs without `--allow-control`, it returns `403`.

**Request Body** **\*** required

`application/json` · object

| Field Name | Type | Description |
|---|---|---|
| `precise` | boolean | The value `true` also plays the last seconds of each song in silence. The default is `false`. |

```json
{
  "precise": false
}
```

**Responses**

| Code | Description |
|---|---|
| `200` | Playback accepted the command. |
| `400` | The body is not valid JSON, or it lacks a needed field, or a value has the wrong type. `application/json` · CommandError (see [Errors](#errors)) |
| `403` | The service runs without `--allow-control`. `application/json` · CommandError (see [Errors](#errors)) |
| `409` | Playback refused the command. Playback has no connection, or a safety rule blocked it, or the song or the section is unknown. `application/json` · CommandError (see [Errors](#errors)) |
| `default` | Any other result. This page does not document it. |

**Response Body** (`200`)

`application/json` · CommandResult

| Field Name | Type | Description |
|---|---|---|
| `ok` | boolean | **REQUIRED**. The value is always `true`. |
| `result` | any | **REQUIRED**. The value that the command returns. Most commands return `null`. |

```json
{
  "ok": true,
  "result": null
}
```

**Example request**

```bash
curl -X POST 'http://127.0.0.1:8787/command/measure-setlist' \
  -H 'Content-Type: application/json' \
  -d '{"precise": false}'
```

</details>

## Errors

A request that fails gets a status code of 400 or higher. The response body has these fields.

| Field Name | Type | Description |
|---|---|---|
| `ok` | boolean | **REQUIRED**. The value is always `false`. |
| `error` | string | **REQUIRED**. A short text that says why the command failed. |

```json
{
  "ok": false,
  "error": "control is disabled (start with allow_control=True / --allow-control)"
}
```
