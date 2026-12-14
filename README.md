# io16

A Max patch for sound that moves between four rooms. It was made for *Same Different Same*, a sound piece after Samuel Beckett's *Quad*.

![The map: four sounds moving between the rooms](images/map.png)

## What does this patch do?

io16 connects four rooms by sound. Each room has an instrument microphone, a room microphone and its own loudspeakers. The patch sits in the middle: it takes in every microphone, sends any sound to any speaker, and can record, repeat and change the sound on the way.

Its center is **QUAD**. In Beckett's *Quad*, four players walk fixed courses around a square. Here **four sounds walk through four rooms**:

1. A sound is recorded in one room.
2. In the next move it is played in another room, from one of the speakers there.
3. While it plays, the microphone of that room records it again.
4. In the move after that, the new recording goes on to the next room.

So every sound slowly collects the acoustics of the rooms it has been through. It stays the same sound, and it keeps changing. The full plan is 25 courses of 8 moves. At the default 24 seconds per move, that is about 80 minutes.

Around QUAD there is a complete instrument for live use: a mixer, a library of the recorded sounds, a delay, sound processes, convolution, and a map on which you place sounds by dragging them.

## The seven tabs

| Tab | What it is for |
|---|---|
| **MIXER** | Sends any input to any output, with a level in every cell. Gains, optional limiters, headphones, test tones |
| **QUAD** | Runs the piece. The plan and the path of each sound can be changed by clicking |
| **LIBRARY** | Lists the recorded sounds and plays them with four players: loop, part of a sound, random jumps, pitch |
| **DELAY** | Four voices of up to twelve echoes. Each echo has its own time and its own speaker |
| **PROCESS** | Multiplies the sound of two rooms, freezes a moment, or turns a sound into a cloud of grains |
| **SPACES** | Puts sounds into the acoustics of another space (convolution), and measures real rooms with a sweep |
| **MAP** | A floor plan. Place sounds in the rooms, and watch them move |

**RECORD**, in the top bar, saves every input and every output as its own WAV file.

<table>
  <tr><td><img src="images/mixer.png" alt="Mixer tab"></td><td><img src="images/quad.png" alt="Quad tab"></td></tr>
  <tr><td><img src="images/library.png" alt="Library tab"></td><td><img src="images/delay.png" alt="Delay tab"></td></tr>
  <tr><td><img src="images/process.png" alt="Process tab"></td><td><img src="images/spaces.png" alt="Spaces tab"></td></tr>
</table>

*The pictures are drawn from the patch's own screen code, with example settings.*

## What you need

- **Max 9** (made with 9.2).
- **HISSTools Impulse Response Toolbox**, a free package, for the SPACES tab. Install it in Max with **File → Show Package Manager**.
- **An audio interface.** The full setup uses 10 inputs and 14 outputs: 1–12 for the speakers, 13–14 for headphones. The patch was made for an Allen & Heath Qu-16 mixer and handles up to 16 inputs and 16 outputs.

The screens use the font Rockwell. You can choose another one at the top of `io16.look.js`.

## Getting started

1. Download the repository (**Code → Download ZIP**) and unzip it. Keep all the files together in one folder.
2. Open `io16_v15.maxpat` in Max.
3. Choose your audio interface in **Options → Audio Status**.
4. Turn your speakers down. Click **audio off** and then **outputs off** in the top bar to switch them on. No sound reaches the speakers before that.
5. On the **MIXER** tab, check each speaker with the test tone.
6. On the **QUAD** tab, check the microphones of each room, then press **START**.

Settings save themselves in `io16.json`. The outputs, recording and everything that plays are always off when the patch opens.

**Feedback:** a microphone that plays in its own room can feed back. The patch marks these cells in red, but it does not stop them.

**Disk space:** with 10 inputs and 12 outputs, RECORD writes 22 files at once, about 11.5 GB per hour at 48 kHz.

[MANUAL.txt](MANUAL.txt) explains every tab in detail.

## Inputs and speakers

| Room | Instrument mic | Room mic | Speakers |
|---|---|---|---|
| A – Youth Stage | input 1 | input 2 | 1–2 |
| B – Coffee Room | input 3 | input 4 | 3–4 |
| C – Sanctuary | input 5 | input 6 | 5–7 |
| D – Theatre | input 7 | input 8 | 8–12 |

Inputs 9 and 10 are the left and right channels of a synth.

## Looking inside

Leave presentation mode and the main patch becomes a picture of the sound: inputs on the left, units in the middle, outputs on the right. Each unit is its own file, and the `.js` file with the same name draws its screen.

To save CPU, parts that are off are asleep: Max calculates nothing in them until you turn them on.

You can also control the patch from any message box in Max:

```text
; io16 outputs 1
; io16 cell 1 3 -6
; io16 quadstart
; io16 mute 1
```

The second line sends input 1 to output 3 at -6 dB. The full list is in the main patch.

## Using it in another space

- **Names and microphones:** change them on the MIXER and QUAD tabs.
- **Speaker positions:** drag the speakers on the MAP tab.
- **Room shapes:** change them in `io16.map.js`. Measurements are in feet.
- **Number of rooms:** QUAD is built for four.

## Credits

Concept and design by **Parsa Ferdowsi**. The patch was built with help from Claude (Anthropic).

Based on *Quad* by Samuel Beckett. This is an independent project, not connected with or endorsed by the Beckett Estate.

## License

The patch is released under the [MIT License](LICENSE).

The license does not cover Beckett's work. The plan of courses inside `io16.quad.js` follows the movement plan of *Quad*, and no rights to that work or to its performance are given here.
