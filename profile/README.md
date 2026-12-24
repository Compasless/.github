[![Compasless. Find the problem. Solve it, anyhow. A render of Arati, our red and black underwater vehicle, in a pool.](https://raw.githubusercontent.com/Compasless/.github/main/profile/assets/arati-pool.jpg)](https://compasless.github.io/)

# We build robots from the circuit board up

Our first machine is **Arati**, a vehicle that swims underwater on its own. We designed its control board, wrote the firmware and built the software that runs it. The code is here, with the measurements behind it.

**[Website](https://compasless.github.io/)** &nbsp;·&nbsp; **[Arati in 3D](https://compasless.github.io/arati/)** &nbsp;·&nbsp; **[SROT board](https://compasless.github.io/srot/)** &nbsp;·&nbsp; **[Blog](https://compasless.github.io/blog/)** &nbsp;·&nbsp; **[Build Arati](https://github.com/Compasless/arati_ws#run-it)** &nbsp;·&nbsp; **[Community](https://github.com/Compasless/community/discussions)**

<p>
<a href="https://compasless.github.io/arati/#run"><img src="https://raw.githubusercontent.com/Compasless/.github/main/profile/assets/pool.jpg" width="32.5%" alt="Photo: Arati swimming on its own in a pool, December 2026"></a>
<a href="https://compasless.github.io/srot/"><img src="https://raw.githubusercontent.com/Compasless/.github/main/profile/assets/srot.jpg" width="32.5%" alt="Render: the SROT control board"></a>
<a href="https://compasless.github.io/bondor/"><img src="https://raw.githubusercontent.com/Compasless/.github/main/profile/assets/bondor.jpg" width="32.5%" alt="Bondor, our ground station, showing a simulated dive"></a>
</p>

Left to right: Arati in the pool, the SROT board, and Bondor reading a simulated dive. Click one to open it.

## The projects

| Project | What it does |
|:---|:---|
| **[Arati](https://github.com/Compasless/arati_ws)** | The vehicle's brain. Missions, cameras, and Batighor, the screen we watch it on. ROS 2. |
| **[SROT](https://github.com/Compasless/srot-control-board)** | The control board and its firmware, Hengla. Holds level, depth and heading 500 times a second. |
| **[SROT Power](https://github.com/Compasless/srot_power_subsystem)** | A magnetic switch that cuts the thrusters, and battery readings. |
| **[Bondor](https://github.com/Compasless/srot-ground-station)** | The ground station. Drive, tune, and read back what happened. [Try it in your browser](https://compasless.github.io/bondor/). |
| **[ESC firmware](https://github.com/Compasless/srot-esc-firmware)** | Motor control that runs both ways, for thrusters. |
| **[ESC flasher](https://github.com/Compasless/srot-esc-flasher)** | Connects a computer to up to four motor controllers. |
| **[ESC configurator](https://github.com/Compasless/srot-esc-configurator)** | Sets them up [from the browser](https://compasless.github.io/srot-esc-configurator/). |

## In the water

On 18 December 2026 Arati swam its route five times with no cable, and finished all five. In the film we sent for SAUVC 2027 pre-qualification it swims alone for 31.9 seconds, using depth, heading and a clock.

[See the run](https://compasless.github.io/arati/#run) · [Both camera angles](https://compasless.github.io/arati_ws/sauvc-2027.html) · [What still needs a water test](https://compasless.github.io/arati_ws/capability-map.html)

## What broke, and how we fixed it

- **[The shake came from somewhere else.](https://compasless.github.io/blog/the-shake/)** Roll and pitch shook in bursts. We tuned roll and pitch, and nothing changed.
- **[Our safety switch went deaf at 15 cm.](https://compasless.github.io/blog/radio-does-not-swim/)** A healthy robot refused to push, because water swallowed one radio message.
- **[The dive that never arrived.](https://compasless.github.io/blog/the-dive-that-never-arrived/)** It was at the right depth, and it kept waiting to be there.

[All the stories](https://compasless.github.io/blog/) · [Follow one command from mission to propeller](https://compasless.github.io/engineering/)

<details>
<summary><b>How well does it turn? 15 measurements</b></summary>

We asked for four clockwise quarter turns. The board logged a heading after each one. Subtract adjacent headings and you get three angles per run. **Turn three came up shortest in all five comparisons.**

[Explore the turns on a compass](https://compasless.github.io/turns/) · [Download the readings](https://compasless.github.io/turns/turns.csv)

[![Five runs plotted against 90 degrees. Turn three ranged from 88.4 to 89.3 degrees. The underlying numbers are available below.](https://raw.githubusercontent.com/Compasless/.github/main/profile/assets/turns.svg)](https://compasless.github.io/turns/)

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

## Who we are

[Muhammad Fahim Faisal](https://fh1m.me/) works on perception, mission software and the link to the controller. [Rakibul Islam](https://rakibulislam1.github.io/portfolio/) works on the vehicle hardware, the SROT electronics and the Hengla firmware. [Why the robot is called Arati](https://compasless.github.io/arati_ws/why-arati.html).

**Come and talk.** Questions, broken robots and good graphs live in [the community](https://github.com/Compasless/community/discussions). There’s a mystery in there too: [turn three is always the shortest](https://github.com/Compasless/community/discussions/5), and we don’t know why.

**Build with us.** If your hull behaves differently, [open an issue](https://github.com/Compasless/arati_ws/issues/new) with the hardware, the command and a short trace. Each repository has its own license and build steps.
