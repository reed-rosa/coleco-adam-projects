# The Whole Thing

**A collection of Coleco ADAM and ColecoVision source code by [Thom Cherryhomes (tschak909)](https://github.com/tschak909).**

When I started programming the ADAM, I had a heck of a time finding recent source code to study. I wanted to see how somebody else had done it. How do you get something on the screen? How do you draw those six SmartKeys at the bottom? How do you read a block off a disk?

I kept running across Thom’s projects. I put together a little Bash script to pull over the whole thing in one shot.

## Three files worth opening first

1. [Hello World](https://github.com/tschak909/adam-hello-world/blob/main/src/main.c) takes three calls to set the video mode, pick the colors and print the message. Compare that with [my CP/M version](../cpm-programming-in-c/Hello-World.md).
2. [SmartKeys](https://github.com/tschak909/adam-smartkeys-test/blob/main/adam-smartkeys-test.c) shows how to draw the six labels. Look for `SMARTKEYS_LEGEND_ATTR_ODD` and `SMARTKEYS_LEGEND_ATTR_EVEN` to see how Thom alternates the two shades of blue.
3. [Block read](https://github.com/tschak909/adam-block-read/blob/main/src/main.c) asks for a device number and a block number. Follow `eos_read_block` to see where the 1,024 bytes go and how the program displays them.

## Get all 19 repositories

[Open whole_thing.bash](whole_thing.bash) and click **Download raw file**. Save it in the folder where you want the collection. On Windows, open **Git Bash** in that folder. On Linux or macOS, use a terminal with Bash and Git installed.

```bash
bash whole_thing.bash
```

The script creates a `tschak909` folder with a separate Git clone of each project. It skips anything already there, so you can run it again without disturbing your changes. It names any failed downloads and prints a count at the end. It never builds or runs the programs.

To download just the block reader, run this instead.

```bash
git clone https://github.com/tschak909/adam-block-read.git
```

## What’s in the collection?

### ADAM examples and libraries

| Project | What to look for |
| --- | --- |
| [adam-hello-world](https://github.com/tschak909/adam-hello-world) | Print a message with z88dk. |
| [adam-smartkeys-test](https://github.com/tschak909/adam-smartkeys-test) | Draw a SmartKeys display. |
| [smartkeyslib](https://github.com/tschak909/smartkeyslib) | Add a SmartWriter-style interface to a C program. |
| [eoslib](https://github.com/tschak909/eoslib) | Call the ADAM’s Elementary Operating System (EOS) from C. |
| [adam-block-read](https://github.com/tschak909/adam-block-read) | Read and display a block using eoslib. |
| [fujinet-adam-logo](https://github.com/tschak909/fujinet-adam-logo) | Set up the video display processor and show the FujiNet logo. |

### ADAM programs and diagnostics

| Project | What it does |
| --- | --- |
| [adam-sonic-screwdriver](https://github.com/tschak909/adam-sonic-screwdriver) | Manages files and disks under EOS. |
| [adam-qcopy](https://github.com/tschak909/adam-qcopy) | Copies data in blocks using a 32 KB buffer. |
| [adam-vram-tester](https://github.com/tschak909/adam-vram-tester) | Tests video RAM. |
| [vhs-head](https://github.com/tschak909/vhs-head) | Provides a boot menu and configuration screen for the ADAMnet Disk Emulator (ADE). |
| [scott-free-adam](https://github.com/tschak909/scott-free-adam) | Runs Scott Adams text adventures on the ADAM. |
| [adam-tapewipe](https://github.com/tschak909/adam-tapewipe) | **Erases the tape in drive 1 when run.** Read the code before trying it. |

### Disks and Digital Data Packs

| Project | What it covers |
| --- | --- |
| [eos-tools](https://github.com/tschak909/eos-tools) | Command-line tools for EOS disk and tape images. |
| [ddp](https://github.com/tschak909/ddp) | Creating a Digital Data Pack image for an EOS program. |
| [formatting-digital-data-packs](https://github.com/tschak909/formatting-digital-data-packs) | Formatting tape media with MAME’s `castool`. |

### ColecoVision and background material

| Project | What it covers |
| --- | --- |
| [os7lib](https://github.com/tschak909/os7lib) | Calling ColecoVision OS-7 ROM routines from C. |
| [colecovision-targ](https://github.com/tschak909/colecovision-targ) | A game example that puts os7lib to work. |
| [find-pascal](https://github.com/tschak909/find-pascal) | Searching a ColecoVision ROM for Pascal entry points. |
| [the-big-adam-talk](https://github.com/tschak909/the-big-adam-talk) | Materials from Thom’s presentation on the ADAM. |

## A later addition

In my [July follow-up](https://forums.atariage.com/topic/386513-learning-assembly/page/2/#findComment-5857421) I mentioned [eosfs](https://github.com/tschak909/eosfs), a C99 tool for creating and editing EOS disk and tape images. To add it to the original 19, run this from the same folder as the script.

```bash
git clone https://github.com/tschak909/eosfs.git tschak909/eosfs
```

---

I posted [the original script on AtariAge](https://forums.atariage.com/topic/386513-learning-assembly/page/2/#findComment-5830957) in the *Learning Assembly* thread. This version keeps my December 13, 2025 list and adds a check for existing folders and a download summary. Each clone gets the current code from Thom’s repository. Check each project for credits and license terms.

Dan Eicher (dhe) · [Coleco ADAM projects](../README.md)
