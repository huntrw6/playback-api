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
