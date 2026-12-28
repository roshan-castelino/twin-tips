# TwinTips

A low-cost machine that checks bare PCBs for broken traces and shorts. A turntable turns the board, an arm swings over it, and two spring-loaded probes touch a pair of pads.

Built by team Zenith RTOS for Hardware Hackathon 4.0, problem statement 10 (PS10).

> **Status: working prototype, not yet accurate enough for automatic testing.** The machine moves, calibrates and measures, but the probes can land off their pads. For now, reliable measurements need the probes placed by hand. See [Known problems](#known-problems).

<p align="center">
  <img src="photos/1_side_view.jpeg" width="600" alt="TwinTips prototype">
</p>

**[Watch the demo (1 min)](https://youtu.be/uctgtsE0-f4)** · **[Project page with 3D models](https://twin-tips.github.io)** · **[Build and user guide](docs/user_guide.md)**


## Why we built it

A broken trace or short is much cheaper to fix before soldering than after. Factories find them with flying-probe testers that cost lakhs of rupees. Students and small labs use a multimeter, which is slow and makes it easy to miss a net.

TwinTips tries to do the same job with hobby steppers, a servo, laser-cut acrylic, 3D-printed parts and an RP2040. The purchased components cost about ₹4,300, before fasteners, printing and laser cutting.

## How it works

1. **Load the board.** A web app reads the board's Gerber files and finds every pad.
2. **Move.** The firmware works out the table angle, arm angle and two probe positions that put both tips on the chosen pads.
3. **Touch and measure.** A servo lowers the probes, and the RP2040 reads the voltage between them.
4. **Decide.** A small neural network on the RP2040 labels the touch CONNECTED, OPEN, RESISTIVE or BAD_CONTACT. If it isn't sure, the machine touches again, up to four times in total.

With the board's netlist, the app can also plan a test of the whole board and report faults by net and pad.


## What works and what doesn't

| Part | Status |
| --- | --- |
| Control PCB | Made and assembled; 0 electrical rule errors in KiCad |
| Motion, calibration and auto-align | Running on the machine, shown in the demo video |
| Positioning maths | Checked in software on 200,000 random pad pairs |
| Touch classifier | 98.3% correct on 359 unseen **simulated** touches; not yet measured on real ones |
| Probe positioning | Not accurate enough; the error grows away from the table centre |
| Whole-board test | Written; no measured results on a real board yet |



## Hardware

| Part | Used for |
| --- | --- |
| Glyph 2040 (RP2040) | Controller |
| 4 × 28BYJ-48 steppers with ULN2003 drivers | Turntable, arm and two probe racks |
| MG995 servo | Raises and lowers the probes |
| Custom two-layer PCB, 84 × 66 mm | Connects everything and measures the probes |
| 3 mm acrylic and PLA parts | Frame, gears and racks |

| PCB top | PCB bottom |
| --- | --- |
| ![PCB top](hardware/control_pcb/board_top.png) | ![PCB bottom](hardware/control_pcb/board_bottom.png) |

| CAD model | Cover off |
| --- | --- |
| ![CAD model](hardware/cad/preview_full.png) | ![CAD model with the cover off](hardware/cad/preview_cover_off.png) |

## Try it

You can run the simulator without the machine. On Windows with Python 3.11:

```
git clone https://github.com/roshan-castelino/TwinTips.git
cd TwinTips
python -m venv .venv
.venv\Scripts\pip install -r firmware\tools\requirements.txt
.venv\Scripts\python firmware\sim\sim.py --help
```

To build the machine, flash it or test a board, follow the [build and user guide](docs/user_guide.md).


## Known problems

- **The probes land off their pads.** The error grows with distance from the table centre, which points to an angle or zero error rather than a fixed offset.
- **Nothing detects skipped steps.** The steppers have no position feedback, so the machine can drift.
- **No limit switches are fitted.** The table and arm zero are set by eye.
- **The classifier has only been trained on simulated touches.**
- **Limits by design:** pads must be at least 8.6 mm apart, fine-pitch pads are too small, and the board is flipped by hand to test the other side.

**Next steps:** fix the angle calibration, fit the limit switches, then measure the landing error and test a board with known faults.

## Repository layout

| Folder | Contents |
| --- | --- |
| [`firmware/`](firmware/) | RP2040 firmware in C, planning tools and simulator |
| [`host/`](host/) | Web app |
| [`hardware/control_pcb/`](hardware/control_pcb/) | KiCad project and Gerbers |
| [`hardware/cad/`](hardware/cad/) | STEP, laser-cutting and 3D-printing files |
| [`hardware/bom/`](hardware/bom/) | Parts and screw lists |
| [`tests/`](tests/) | Motor tests and calibration tool |
| [`docs/`](docs/) | User guide, firmware specification, slides and project page |

The [technical report](docs/report/TwinTips_report.pdf) was written for the hackathon. Its hardware test tables were not filled in.

## Use of AI tools

The firmware was planned in FirmGen (CraftifAI). We also used Claude to:
- check the PCB layout and the CAD model we designed
- help build the web app used for testing
- help edit our code
- edit this README and the user guide


## Contributors

| Name | Contribution |
| --- | --- |
| [Roshan Castelino](https://github.com/roshan-castelino) | PCB design, CAD design, electronic system design, hardware build |
| [Lucky Belel](https://github.com/belellucky-15) | Electronic design, control system, hardware build |
| [Sunit Dighe](https://github.com/ssdunit) | Embedded programming, hardware implementation, ML model design, web app for testing |
| [Soham Aney](https://github.com/sohshri796-cell) | CAD design, embedded programming, hardware implementation, control system |
