# Firmware modifications

### Restore display
Restore additional display functionality.  
Tested on `mini12864 v3.0`.

### BLTouch
Replace PRTouch with BLTouch.  

### OS optimizations
Cut away everything the printer can live without.  
Tested on firmware 1.2.3.28.

Features:  
1. Custom hostname (default: `Theseus`)
2. Blocked Creality network services in `/etc/hosts`
3. Blocked Creality services which are not needed in LAN-only operation
4. Disabled AI services
5. Klipper and Moonraker moved to the user home directory `/usr/data/home/user/`. This will be used later to detach klipper from root.
6. Added `ll` and `la` console aliases
7. Log level decreased to error-only (for stock GUI)
8. Skip initial configuration
9. Add emergency factory reset (by @psycho-neon)
10. Add automatic root agreement (by @psycho-neon)
11. Spoof random MAC, SN and Machine SN to system services.  
This will create semi-private mDNS broadcast service.  
Please note this is not permanent and the results may be inconsistent. Network interface MAC is unaffected.
12. Disable `mcu_update` due to obsolete firmware on FS

#### Usage
For the best result, perform unbricking procedure and update with offline OTA image to the latest version.  

1. Copy contents of `optimizer` to FAT32 drive.
2. Connect to the printer via your favourite interface (UART recommended)
3. `cd /tmp/udisk/sda1/[path]`
4. `chmod +x ./mod.sh`
5. `./mod.sh`

This will take some time, as builtin eMMC memory is quite slow.