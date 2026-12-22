# BLTouch

Some mainboards may have functional `BLTouch` connector.  

## Software

### Restore klipper script
Download `bltouch.py` from [here](https://github.com/Klipper3d/klipper/tree/https://github.com/Klipper3d/klipper/blob/1ff0a5494aba59cffb3a912c82e474aa5eebdd03/klippy/extras/bltouch.py) to `klippy/extras` on the printer.

Or you can:  
```
cd /usr/share/klipper/klippy/extras/
wget https://github.com/Klipper3d/klipper/blob/1ff0a5494aba59cffb3a912c82e474aa5eebdd03/klippy/extras/bltouch.py
```

### Config
Copy `bltouch.cfg` and `sensorless_bltouch.cfg` to `/usr/data/printer_data/config/`.  

Add `[include bltouch.cfg]` to `printer.cfg`.  
Change `[include sensorless.cfg]` to `[include sensorless_bltouch.cfg]`

## Hardware

Stock BLTouch cable needs to be modified, as the mainboard has only PicoBlade connector.  

Before modifying your cable, please double-check pinout of your sensor in the manual.

| MB Name |   MB Pin | BLTouch color |  Klipper name |
| :-----: | :------: | ------------: |  -----------: |
|     OUT |  `^PC14` |         White |  `sensor_pin` |
|     GND |      GND |         Black |               |
|      IN |   `PC13` |        Yellow | `control_pin` |
|      5V |       5V |           Red |               |
|     GND |      GND |          Blue |               |