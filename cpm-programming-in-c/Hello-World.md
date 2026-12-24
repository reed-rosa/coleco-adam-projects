# Hello World in C on the Coleco ADAM

The first time I did this, I had a working C compiler on my PC and a perfectly good blank ADAM disk. The catch was that the disk was formatted for EOS. I needed a disk CP/M could read.

**[Download hello.dsk](https://raw.githubusercontent.com/reed-rosa/coleco-adam-projects/main/cpm-programming-in-c/disks/hello.dsk)** · [Run it in MAME](#run-it-in-mame) · [Download hello.c](https://raw.githubusercontent.com/reed-rosa/coleco-adam-projects/main/cpm-programming-in-c/source/hello.c)

## Make an ADAM CP/M disk with two commands

These are the two lines I wish I’d had when I started. Put [hello.c](source/hello.c) in an empty folder. Open a Windows Command Prompt configured for [z88dk 2.4](https://github.com/z88dk/z88dk/releases/tag/v2.4) in that folder.

```bat
zcc +cpm -subtype=adam -o hello.com hello.c -create-app
ren hello.img hello.dsk
```

**The trick is `-create-app`.** With `+cpm -subtype=adam`, z88dk compiles the program and puts `HELLO.COM` on a 160K ADAM CP/M disk called `hello.img`. If the build succeeds, the second line renames it to `hello.dsk`. It’s ready for drive B.

If the compiler reports an error, stop before renaming the image. The [build notes](#build-it-yourself) include the complete source and a way to check the result.

## Run it in MAME

`hello.dsk` is a **160K data disk for drive B**. It contains one program, `HELLO.COM`. You’ll need [MAME](https://www.mamedev.org/), the ADAM and disk drive firmware, and a bootable Coleco ADAM CP/M 2.2 disk. I used the CP/M and Assembler disk from the [ADAM Archive](https://adamarchive.org/). The firmware and operating system are separate from this example.

1. Make a folder called `disk` next to `mame.exe`.
2. Put a **copy** of your CP/M boot disk in that folder as `cpmasm.dsk`. Put `hello.dsk` beside it.
3. Open a Windows Command Prompt in the folder containing `mame.exe` and run this command.

```bat
mame.exe adam -window -flop1 ".\disk\cpmasm.dsk" -flop2 ".\disk\hello.dsk"
```

I tested the supplied disk with **MAME 0.279 on Windows**. Wait for the first `A>` prompt before typing.

<img src="screenshots/01-cpm-boot.png" alt="ADAM CP/M 2.2 after a cold boot, ready at the A prompt" width="560">

Switch to drive B and list the files. Press Enter after each command.

```text
B:
DIR
```

`DIR` should show `HELLO` with the extension `COM`. CP/M displays the name and extension in separate columns.

<img src="screenshots/02-directory.png" alt="Drive B directory showing HELLO with the COM extension" width="560">

Type the program name and press Enter **once**.

```text
HELLO
```

The program prints the following lines.

```text
HELLO WORLD!
Press ENTER to exit.
```

<img src="screenshots/03-hello-world.png" alt="ADAM running HELLO under CP/M and waiting for Enter" width="560">

The program is waiting for you. Press Enter again. The new `B>` prompt below the output tells you the program has finished.

<img src="screenshots/04-return.png" alt="ADAM back at the B prompt below the HELLO output after Enter" width="560">

If you already have a two-drive ADAM running CP/M, mount the data disk in B before booting and use the same commands.

### Troubleshooting

**If it won’t boot**, check that drive A has your CP/M system disk.

**If CP/M boots but can’t find HELLO**, try `DIR B:` from the A prompt. Check the filename on the `-flop2` line. The supplied disk is already formatted. Formatting it again will erase the example.

## Build it yourself

Download [hello.c](https://raw.githubusercontent.com/reed-rosa/coleco-adam-projects/main/cpm-programming-in-c/source/hello.c) into an empty working folder. I used the default Windows installation directory, `C:\z88dk`, for [z88dk 2.4](https://github.com/z88dk/z88dk/releases/tag/v2.4).

Open `hello.c` in a text editor before compiling. If you see HTML, you’ve saved the GitHub page. Use the direct download above or GitHub’s **Download raw file** button. Here’s the entire program.

```c
#include <stdio.h>

int main(void)
{
    puts("HELLO WORLD!");
    puts("Press ENTER to exit.");
    getchar();
    return 0;
}
```

Use the [two commands at the top](#make-an-adam-cpm-disk-with-two-commands). When I tested the Windows build, I added two checks.

1. Immediately after `zcc`, type `echo zcc exit code %ERRORLEVEL%`. A successful build reports `0`.
2. After `ren`, type `dir /b hello.*`. You should see `hello.c`, `hello.com` and `hello.dsk`.

<img src="screenshots/05-z88dk-build.png" alt="Windows Command Prompt compiling HELLO with z88dk, reporting exit code 0 and listing hello.com and hello.dsk" width="720">

Run `hello.com` under CP/M on the ADAM. On the PC, the file you want for MAME is `hello.dsk`.

With MAME closed, copy your new `hello.dsk` into the `disk` folder and [run it in MAME](#run-it-in-mame). Try changing the first string in `puts` to your name and rebuilding in a fresh folder. Seeing that change on the ADAM is a good check that you mounted the disk you just built.

### Using an existing CP/M disk

In my [original AtariAge post](https://forums.atariage.com/topic/385896-first-c-program-for-the-adam-in-cpm-mode/), I used ADAM Image Manager. That’s still handy when you want several programs on one disk. Open a spare CP/M-formatted data disk on the left, locate `hello.com` on the PC side, copy it to the left and save the image. Keep the boot disk separate.

## What I tested

The [z88dk 2.4 build](https://github.com/reed-rosa/coleco-adam-projects/actions/runs/51593867405) produced a 6,632-byte program and a 163,840-byte disk. The program read back from the disk matched the compiler output byte for byte.

The extracted program also printed both lines, accepted Enter and exited in a [Z80 CPU emulator](https://github.com/superzazu/z80) with simulated CP/M console and drive calls.

I have now tested the **published disk in full ADAM emulation with MAME 0.279**. Two separate cold starts, each with fresh copies of the CP/M and data disks and no saved state, reached `A>`. On both runs, `DIR` found `HELLO.COM`, `HELLO` printed both lines and waited, and the next Enter returned to `B>` below the output. The four ADAM screenshots are native 280 × 216 captures from MAME. The Command Prompt screenshot shows a separate Windows rebuild.

The separate Windows rebuild used zcc `v23854-4d530b6eb7-20251002`. It produced a 6,632-byte program and a 163,840-byte disk **identical byte for byte to the download**. Both MAME tests used scripted keystrokes with the host display disabled. I haven’t tested the interactive Windows keyboard and display setup.

[ADAM target notes from z88dk](https://github.com/z88dk/z88dk/wiki/Platform--Colecovision-Adam) · [RasterMagic journal](https://reed-rosa.github.io/#adam-cpm) · [All ADAM projects](../)
