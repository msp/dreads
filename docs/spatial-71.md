# 7.1 Spatial Panning & A/V Authoring

**Status: 2026-12-11 — design agreed, not yet built.** No spatial code exists in the
engine yet; this is the spec plus the authoring flow we settled on. The capture path
below is verified against a real test capture (see Background §5).

Cousins: [`visualization-osc.md`](./visualization-osc.md) (the LFO/OSC engine this reuses),
[`osc-install-capture.md`](./osc-install-capture.md) and
[`installation-playback.md`](./installation-playback.md) (the parked phones/cues thread),
[`reaper-render.md`](./reaper-render.md), and the A/V session checklist at
`/Users/spatial/Library/Graphics/ISF/dreads/docs/session-prep.md`.

---

## Summary (the settled approach)

### Spatial build (SC)

- **Panner: VBAP** at real 7.1 speaker angles (`sc3-plugins`, already a dependency). The
  pan control is **normalised 0–1** ("where around the room"), so `PanAz` (even ring) is a
  cheap future swap without reworking anything.
- **One panner per voice** — 6 voices (3 Plaits + 3 samplers), each spatialised
  independently.
- **Position = `base + (pan-LFO × depth)`** — the same `value + LFO×mod` model the tonal
  params already use. So "fix it in the mix" and "throw it round the room" are the *same*
  knobs: depth 0 + a chosen base = nailed in place; depth up + a saw/sine shape = motion.
  This reuses the existing LFO engine wholesale — `pan` becomes one more modulatable param
  (shape/freq/width, patch-saved, VDMX-reported).
- **Width lever, per voice, modulatable.** Each voice feeds **two panner points (L/R)**
  placed at `centre ± width/2`. Width 0 → single point (crisp fly-around, effectively
  mono); width up → Plaits' internal stereo (two decorrelated engine outputs + stereo
  reverb) becomes genuine **angular spread**, preserved, rotating coherently. One
  continuous lever spans point ↔ wide, so nothing of Plaits' nice stereo is lost.
- **FX returns (reverb/delay/clouds): diffuse fill** (wrap the room), not placed — only dry
  voices fly around. Changeable later.
- **LFE:** VBAP doesn't feed it. Explicit **low-passed mono sum → `_LFE`, mixed −10 dB**.
  Open sub-choice: global sum vs. a per-voice LFE-send amount (start global).
- **Output modes:** new **7.1 (8-ch)** mode on a **defined speaker order**, alongside the
  untouched stereo and 18-ch per-voice-stems-to-Reaper modes. The speaker order is pinned
  once in the VBAP array; the named-file export (below) follows from it deterministically.
- The existing sample `panDur` L→R auto-sweep is a separate legacy behaviour; the new pan
  layer supersedes it conceptually (reconcile when building).

### Authoring & capture flow

Authoring is a **non-deterministic live jam** (watch VDMX, monitor on the 6.1 rig, capture
takes you like). The sync problem — audio frame 0 = video frame 0 for the Unreal
pre-visualisation — is solved by a single realisation:

> **VDMX's Movie Recorder captures the *entire* UCX device (all 18 ch), frame-locked to
> the video.** So enabling **TotalMix loopback on outputs 1–8** puts the full 8-channel 7.1
> feed *inside the movie*, already synced to picture.

Flow:

1. Jam. Monitor 6.1. In TotalMix, loopback on outputs 1–8.
2. VDMX Movie Recorder: source = Fireface UCX, ProRes 4444, **constant 60 fps** (project
   FPS locked — see session-prep). Records video + 18-ch audio; ch 1–8 = the 7.1 feed.
3. Post: **one ffmpeg demux** of ch 1–8 → 8 named files `_L _C _R _LFE _Ls _Rs _Lb _Rb`
   → hand to Unreal. That's the whole asset prep.

No separate audio recorder, no stereo reference, no cross-correlation, no anchor click —
audio and video share one file and one zero.

### Playback / room calibration

Deliverable is 8 WAV files on known channels. Any playback engine (Reaper in the room,
QLab, a media server, Unreal) applies **per-channel gain trims** for room balancing (sides
down, fronts up). This is a playback-side operation, separate from authoring — so the
"keep Reaper open in the room to tweak balance" plan is fully compatible.

### Caveats (none blocking)

- **16-bit** capture. Fine for previs. If a real show later needs pristine 24/32-bit, add
  an SC `DiskOut` render *then* — sync stays trivial because the movie's 8-ch is a perfect
  reference. Not worth it now.
- **Loopback level control** (RME) not yet figured out; levels captured a little low but
  healthy. Problem for another day. (Channel unevenness in the test was just different
  sample levels, not a routing issue.)
- **Constant FPS is required** — it's what keeps video frame-locked to the audio timeline.
- **Channel order → names** is fixed by the VBAP speaker order; pin it at build time.

### Parked / future (don't inflate now)

- **Phones participation** — control data (OSC) to audience devices for native
  visuals/synthesis. For a pre-canned render it becomes *another timed stream captured at
  authoring and aligned to the same zero* — the model here extends to it cleanly. Prior
  design: `osc-install-capture.md`, `installation-playback.md`.
- **The "screen goes black → phones take over" moment** is a **cue / section transition**
  (show-control layer), distinct from the continuous streams. Home: the QLab-cue thinking
  in `installation-playback.md`.
- **Per-voice OSC positions** already stream (~60 Hz, to VDMX). Not needed for the
  channel-based 7.1 render; kept as the option for an Atmos-style / object-based version.
- **Two VBAP arrays** (room 6.1 for monitoring vs. venue 7.1 for delivery) — the normalised
  control makes this just a decode swap, if/when monitoring fidelity needs it.
- **In-space A/V sync** (real venue, not previs) — out of scope; no show confirmed.

---

## Background — how we got here (so the discounted thinking isn't lost)

The destination (swap in *n* channel files, synced to the video) is roughly where we
started. The value of the journey was ruling things out and understanding *why* the final
answer is both correct and simple. Recorded here in case a later constraint forces a
rethink.

### 1. The spatial model

- Confirmed the **per-voice panner** unit (each voice already owns its LFO sources, so each
  moves independently), and that **placement and motion are one formula** (`base + LFO×depth`),
  not two modes — a voice can ride from locked-front to flying-around by automating depth.
- **PanAz vs VBAP:** chose VBAP for accurate 7.1, but kept the control normalised so PanAz
  stays a cheap option. Noted they're also *creatively* different — VBAP's real (uneven) 7.1
  angles make a steady sweep feel like it speeds through the front; PanAz's even ring glides
  uniformly.
- **Mono-point vs keep-stereo** turned out to be a false binary. Checked the source: Plaits
  genuinely outputs two decorrelated channels + stereo reverb — real stereo worth keeping.
  Resolved into **two panner points at `centre ± width/2`**: width 0 collapses to a point,
  width up preserves the stereo as spatial spread. One lever, no lost character.

### 2. What we first thought the sync would need

A multi-part rig: SC renders pristine 8-ch **plus** a stereo fold-down reference; VDMX bakes
the stereo reference into the movie; in post, **cross-correlate** SC's audio against the
movie's audio (the music itself as the sync signal, à la Resolve "auto sync by waveform");
an **anchor click** at the top for abstract material with no transients to lock onto; an
**ffmpeg script** to align and export the named files. This also required solving a
**channel-budget problem** — the UCX mk1 has only 8 analog outs, all used for monitoring, so
no spare pair for the stereo reference (options were a digital SPDIF/ADAT output, or a
software virtual device via Rogue Amoeba Loopback, which is already installed).

### 3. What we discounted, and why

- **Reaper in the signal path** — it was never load-bearing. *TotalMix* does the loopback
  sum; Reaper is incidental (and, in the venue, just a playback/room-trim engine).
- **Co-triggering both recorders over OSC** — OSC + scsynth start latency gives only
  "nearly" aligned zeros; not frame-accurate. Useless for A/V.
- **A visual clapperboard frame** — a per-session burden, and unnecessary once we saw the
  sync is **audio-to-audio** (SC capture ↔ the movie's embedded audio), with the video
  riding along on its own embedded track. An audio-only click was the most we'd have needed.
- **Deterministic offline re-render** — authoring is a live jam, non-deterministic, so there's
  nothing to re-render.

### 4. The two-phase framing that sharpened the question

- **Phase 1 — authoring:** live jam, 6.1 monitoring, VDMX on screen, capture takes.
- **Phase 2 — Unreal pre-viz:** a render for curators — modelled cinema, projection, light
  driven by the visual content, haze, and spatial audio picked up per camera position.
  Unreal auto-syncs *if* audio frame 0 = video frame 0. The whole problem was that two
  separate record buttons produce two different zeros.

### 5. How it collapsed to the simple answer

The key fact (confirmed in `session-prep.md` and then by a live test): **VDMX records the
whole device, not a selectable subset.** So instead of a stereo reference, enable loopback
on **all 8** output channels — VDMX then captures the full 7.1 feed into the movie,
frame-locked to picture. That removes the separate recorder, the reference submix (and the
entire channel-budget problem), the cross-correlation, and the anchor click.

**Test capture** (`26.12.11-Main Output-18.36.56.mov`): ProRes video + `pcm_s16le` 48 kHz
18-ch audio; channels **1–8 carried signal** (−19 to −30 dB), 9–18 silent. Loopback on 1–8
coexisted with live speaker monitoring. Confirmed.

Result: the authoring flow in the Summary — record in VDMX, one ffmpeg demux to named
files, into Unreal. No sync machinery at all.
