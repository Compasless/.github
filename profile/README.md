[![Compasless. Find the problem. Solve it, anyhow. Open-source robotics in Dhaka, Bangladesh. A CAD rendering of Arati.](https://raw.githubusercontent.com/Compasless/.github/main/profile/assets/compasless.png)](https://compasless.github.io/)

[**Website**](https://compasless.github.io/)　·　[Engineering](https://compasless.github.io/engineering/)　·　[Watch the dive](https://compasless.github.io/#film)　·　[Why Arati · আরতি](https://compasless.github.io/arati_ws/why-arati.html)　·　[Build Arati](https://github.com/Compasless/arati_ws#run-it)

**We build robots in Dhaka and publish what it takes to make them work.** Our first machine is [Arati](https://compasless.github.io/arati_ws/), an autonomous underwater vehicle. You can follow a command from a mission written in Python to the spin of a propeller.

[**Muhammad Fahim Faisal**](https://fh1m.me/) works on perception, mission software and the link to the controller. [**Rakibul Islam**](https://rakibulislam1.github.io/portfolio/) leads the vehicle hardware, SROT electronics and Hengla firmware. In September 2026 we left BRACU Duburi on principle and decided to keep building together. [Fahim wrote about the name we gave the machine](https://compasless.github.io/arati_ws/why-arati.html) and what we owe the next two people who pull up chairs at the bench.

## The nine days before the film

- **9 December** · We asked motor one to spin. Motor three joined in at 4,020 rpm. The attitude controller was doing its job during a test that needed one motor at a time. [We changed the test.](https://github.com/Compasless/arati_ws/commit/2fcbb339cb330dd15ac84487a8a03de4e86bc16d)
- **14 December** · [First water.](https://github.com/Compasless/arati_ws/commit/478b7b3606f3f10db1248dfbcf1fbef914f849c6) We drove Arati by hand from the poolside, with ropes on the hull.
- **15 December** · Five commands took our depth target from 20 to 39 cm. Each move forgot the depth the previous one was holding. [We taught the controller to carry it across.](https://github.com/Compasless/srot-control-board/commit/94ebac7f15afa84c8c9e12a51cb90b5a74c07dc0) That night Arati [ran four missions with the tether unplugged.](https://github.com/Compasless/arati_ws/commit/be3cde103503d168d386feccfe782dc2d2ef0bc3)
- **18 December** · One rehearsal and four takes. [All five runs completed the route.](https://github.com/Compasless/arati_ws/commit/5b27a9caac6b3cb6a8bceaac8fe99b740801665a) In the film we submitted for SAUVC 2027 pre-qualification, Arati swims untethered for 31.9 seconds using depth, heading and a clock.

[Watch the two camera angles](https://compasless.github.io/arati_ws/sauvc-2027.html) · [Read the pool notebook](https://fh1m.me/notes/arati-water-tests/) · [See what still needs a water test](https://compasless.github.io/arati_ws/capability-map.html)

## A detail you can’t see in the film

We asked for four clockwise quarter turns. The board logged a heading after each one. Subtract adjacent headings and you get three angles per run. **Turn three came up shortest in all five comparisons.**

[Explore the turns on a compass](https://compasless.github.io/turns/) · [Download the readings](https://compasless.github.io/turns/turns.csv)

[![Five runs plotted against 90 degrees. Turn three ranged from 88.4 to 89.3 degrees. The underlying numbers are available below.](https://raw.githubusercontent.com/Compasless/.github/main/profile/assets/turns.svg)](https://compasless.github.io/turns/)

<details>
<summary>Read the 15 measurements and check the arithmetic</summary>

| Run, 18 December 2026 | Turn 2 | Turn 3 | Turn 4 |
|:---|---:|---:|---:|
| Rehearsal | 89.4° | 88.4° | 89.3° |
| Take 1 | 89.9° | 88.6° | 89.4° |
| Take 2 | 89.5° | 88.6° | 89.5° |
| Take 3 | 90.0° | 88.8° | 89.4° |
| Take 4 | 89.6° | 89.3° | 89.5° |

The chart uses the differences printed in the run table. Take 3 lists 89.4° for its last turn. Subtracting the displayed headings gives 89.3° instead, a 0.1° discrepancy. For the rehearsal, the headings were 95.0°, 184.4°, 272.8° and 2.1°. The last change crosses north, so it measures 360° − 272.8° + 2.1° = 89.3°. The table starts after turn one because the log summary gives no initial heading. These readings describe rotation. The vehicle could still drift sideways.

[Original run table](https://github.com/Compasless/arati_ws/blob/main/.claude/context/platform/srot-integration.md#the-video-runs-in-detail) · [The control settings we used](https://github.com/Compasless/srot-control-board/commit/f05edaf25e3856d41a474ee39a608fa2fd594004)

</details>

## Follow a command

[Trace the command across five stages, replay 46 depth readings and run the test locally.](https://compasless.github.io/engineering/)

| Where to look | What you can inspect |
|---|---|
| [Arati on Kutum](https://github.com/Compasless/arati_ws) | The ROS 2 mission runner, perception, recordings and Batighor operator interface. |
| [SROT and Hengla](https://github.com/Compasless/srot-control-board) | The 500 Hz attitude and depth controller, the mixer and the path to seven thrusters on Arati. |
| [SROT power](https://github.com/Compasless/srot_power_subsystem) | How a magnet cuts thruster power locally and how the board reports battery state. |
| [Bondor](https://github.com/Compasless/srot-ground-station) | The ground station, radio bridge, instrument displays and log analysis. |
| [ESC firmware](https://github.com/Compasless/srot-esc-firmware) | Reversible motor control for underwater thruster development. |
| [ESC flasher](https://github.com/Compasless/srot-esc-flasher) | The ESP32 interface between a computer and up to four motor controllers. |
| [ESC configurator](https://github.com/Compasless/srot-esc-configurator) | The source for our [browser workbench](https://compasless.github.io/srot-esc-configurator/). |

## Bring a measurement

If your hull behaves differently, [open an issue](https://github.com/Compasless/arati_ws/issues/new) with the revision, hardware, command and a short trace. A small failing test is welcome too. Check each repository for its own license and build instructions.
