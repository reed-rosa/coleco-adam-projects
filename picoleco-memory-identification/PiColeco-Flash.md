# How much flash is in my PiColeco?

I have two PiColecos, an older orange one and a newer black and silver one. When the subject of 4 MB MegaCarts came up on AtariAge, I got to wondering how much memory I had in each cartridge.

On the board I opened up for these pictures, the answer was **16 MiB of flash**. The giveaway was the `128` stamped on the little eight-pin chip.

## Which chip do I look at?

Unplug the cartridge from the console and disconnect the USB cable before opening the case. On my purple Pico board, the flash chip sits just below the **BOOTSEL** button, between the button and the square chip with the Raspberry Pi logo.

| Flash storage | RP2040 microcontroller |
| :---: | :---: |
| [![Eight-pin flash chip with 128 in the second line of the marking](photos/flash.jpg)](photos/flash.jpg) | [![Square RP2040 with a Raspberry Pi logo and pins on all four sides](photos/rp2040.jpg)](photos/rp2040.jpg) |
| Four pins on each of two sides. Read the second line. | Pins on all four sides. The RP2 marking identifies the processor. |

The lettering was so faint I had to get out my iPhone. If you’re having trouble reading yours, try moving the light off to one side and enlarging the photo. Click either picture above for a closer look.

## How does 128 turn into 16?

I read the beginning of the part number as `25FQ128`. The **128** gives the flash capacity in megabits. There are eight bits in a byte, so **128 ÷ 8 = 16 MiB**.

| Capacity code | Flash density | Total storage |
| ---: | ---: | ---: |
| `16` | 16 Mbit | 2 MiB |
| `32` | 32 Mbit | 4 MiB |
| `64` | 64 Mbit | 8 MiB |
| `128` | 128 Mbit | 16 MiB |

This table applies to flash parts that use this numbering scheme. If your markings differ, check the part number against the manufacturer’s data sheet. The color of the board alone won’t tell you how much flash you have.

The RP2040 has its own working RAM. The flash chip holds the firmware and cartridge files, so the space available for games will be smaller than the total above.

## Latest firmware

[Download the latest PiColeco firmware](https://github.com/mvancopp1/PiCOLECO) from [mvancopp1](https://github.com/mvancopp1). For the 16 MiB ColecoVision cartridge shown here, choose the highest-numbered `PICOLECO_…M.uf2` file without `Pencil` in its name.

## Where this started

Thanks to **plasticbugs** for pointing out the eight-pin chip and **mvancopp** for explaining how to read the capacity. The discussion is in [4Mbyte MegaCart support now in PiColeco!](https://forums.atariage.com/topic/395067-4mbyte-megacart-support-now-in-picoleco/) on AtariAge.

[My December 1 note about the markings](https://forums.atariage.com/topic/395067-4mbyte-megacart-support-now-in-picoleco/#findComment-5930366) · [My December 10 result](https://forums.atariage.com/topic/395067-4mbyte-megacart-support-now-in-picoleco/#findComment-5935299) · [aotta’s PiCOLECO project](https://github.com/aotta/PiCOLECO) · [Raspberry Pi’s RP2040 documentation](https://www.raspberrypi.com/documentation/microcontrollers/microcontroller-chips.html)

---

Dan Eicher (dhe) · [Coleco ADAM projects](../README.md)
