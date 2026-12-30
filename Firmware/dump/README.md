# Backup dumps
This directory contains firmware backups for used MCUs.  
Normally firmware is available in klipper directory on the filesystem, but they don't contain the bootloader.  

# Disclaimer
Apart from the main one, this is important.

For some reason, FW shipped in the firmware **is different from the one flashed onto mcus**. Despite having the same "version" in the firmware, they are different.  

**DO NOT TRIGGER THE UPDATE MANUALLY. CREATE A FULL FLASH COPY BEFOREHAND**.

Full dumps are not shared because I have no idea if mine are correct. Yes, I've triggered the update. No, I don't have spares.

## Obtaining your own firmware
Thanks to open source community it's relatively easy to do it.

Hardware:  
* RaspberryPi Pico based board
* Jumper wires (4 lines)
* Pin headers

Software:  
* Linux machine (recommended)  
* PicoProbe firmware (mainline)  
* OpenOCD (mainline)  
* Configuration file for GD32 [here](https://github.com/gd32-rs/gd32-openocd/blob/master/target/gd32f30x.cfg)  

### Connection
Solder wires/headers directly to the board. For mainboard wires are recommended, as there are pads only. Bed and nozzle PCB can get away with pin headers, but they'd need to be removed before reassembly.

Every board has programming pads exposed and labeled.  
|   board   | raspi |
|-----------|-------|
|   **3V3** |   3V3 |
|   **DIO** |   GP3 |
|   **CLK** |   GP2 |
|   **GND** |   GND |
|  **nRST** |   N/C |

Based on my own tests, USB port should be able to power all 3 boards (separately).  

### Reading process

All boards have a blue LED which will light up on power up.  
There are not red LEDs. If you see one, that's something burning.  

Once connected, launch OpenOCD:<br>
`openocd -f interface/cmsis-dap.cfg -c "transport select swd" -f gd32f30x.cfg -c init -c "reset halt"`

If the target is not halted, IC will timeout and reset every couple of seconds.

After OpenOCD server starts, launch a new terminal instance and (preferably) run:<br>
`telnet localhost 4444`<br>
`flash read_bank 0 [file]`  

Read will take 10-15 seconds. As always, several reads are recommended.

### Troubleshooting

Sometimes openOCD can throw `cannot read IDR`.  

1. Check wiring (data/clock)
2. Connect `nRST` to ground

I haven't had success with picoprobe apparent *reset* pin.