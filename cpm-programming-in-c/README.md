# Hello World in C on the Coleco ADAM

The first time I did this, I had a working C compiler on my PC and a perfectly good blank ADAM disk. The catch was that the disk was formatted for EOS. I needed a disk CP/M could read.

With z88dk 2.4, the same command that compiles the program can make the disk. If you just want to try it, I’ve included that disk here.

**[Download hello.dsk](https://raw.githubusercontent.com/reed-rosa/coleco-adam-projects/main/cpm-programming-in-c/disks/hello.dsk)** · [View hello.c](source/hello.c) · [Build it yourself](#build-it-yourself)

## Run it in MAME

`hello.dsk` is a **160K data disk for drive B**. It contains one program, `HELLO.COM`. You’ll need [MAME](https://www.mamedev.org/), the ADAM and disk drive firmware, and a bootable Coleco ADAM CP/M 2.2 disk. I used the CP/M and Assembler disk from the [ADAM Archive](https://adamarchive.org/). The firmware and operating system are separate from this example.

1. Make a folder called `disk` next to `mame.exe`.
2. Put a **copy** of your CP/M boot disk in that folder as `cpmasm.dsk`. Put `hello.dsk` beside it.
3. Open a Windows Command Prompt in the folder containing `mame.exe` and run this command.

```bat
mame.exe adam -window -flop1 ".\disk\cpmasm.dsk" -flop2 ".\disk\hello.dsk"
```

At the `A>` prompt, type each line and press Enter.

```text
B:
DIR
HELLO
```

`DIR` should show `HELLO` with the extension `COM`. The program should print the following lines.

```text
HELLO WORLD!
Press ENTER to exit.
```

Press Enter to return to `B>`. If you already have a two-drive ADAM running CP/M, mount the data disk in B before booting and use the same commands.

**If it won’t boot**, check that drive A has your CP/M system disk. **If CP/M boots but can’t find HELLO**, try `DIR B:` from the A prompt. Check the filename on the `-flop2` line. The supplied disk is already formatted. Formatting it again will erase the example.

## Build it yourself

Download [hello.c](https://raw.githubusercontent.com/reed-rosa/coleco-adam-projects/main/cpm-programming-in-c/source/hello.c) into an empty working folder. I used the default Windows installation directory, `C:\z88dk`, for [z88dk 2.4](https://github.com/z88dk/z88dk/releases/tag/v2.4).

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

Open a command prompt configured for z88dk in the folder containing `hello.c`.

```bat
zcc +cpm -subtype=adam -o hello.com hello.c -create-app
ren hello.img hello.dsk
```

- `+cpm` targets CP/M. `-subtype=adam` selects the ADAM and its disk format.
- `hello.com` is the Z80 program. Run it on the ADAM under CP/M.
- `-create-app` also produces `hello.img`, a raw disk image containing the program. The rename changes only the extension.

With MAME closed, copy your new `hello.dsk` into the `disk` folder and repeat the steps above. Try changing the first string in `puts` to your name. Seeing that change on the ADAM is a good check that you mounted the disk you just built.

### Using an existing CP/M disk

In my [original AtariAge post](https://forums.atariage.com/topic/385896-first-c-program-for-the-adam-in-cpm-mode/), I used ADAM Image Manager. That’s still handy when you want several programs on one disk. Open a spare CP/M-formatted data disk on the left, locate `hello.com` on the PC side, copy it to the left and save the image. Keep the boot disk separate.

## What I tested

The [z88dk 2.4 build](https://github.com/reed-rosa/coleco-adam-projects/actions/runs/51593867405) produced a 6,632-byte program and a 163,840-byte disk. The program read back from the disk matched the compiler output byte for byte.

The extracted program printed both lines, accepted Enter and exited in a [Z80 CPU emulator](https://github.com/superzazu/z80) with simulated CP/M console and drive calls. **A full MAME boot with this particular disk still needs verification.** My original MAME run used a different disk.

[ADAM target notes from z88dk](https://github.com/z88dk/z88dk/wiki/Platform--Colecovision-Adam) · [RasterMagic journal](https://reed-rosa.github.io/#adam-cpm) · [All ADAM projects](../)
