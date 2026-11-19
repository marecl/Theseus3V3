# Adding external display

**Warning**
Adding an external display will soft-disable main display.

### mini12864
Copy entire `klippy/extras/display` from [here](https://github.com/Klipper3d/klipper/tree/1ff0a5494aba59cffb3a912c82e474aa5eebdd03) to klipper directory on the printer.

In `klippy/configfile.py` substitute `getchoice` function with [this](https://github.com/Klipper3d/klipper/blob/a86759335197374d2787c87477b21e2af6fa07e1/klippy/configfile.py#L76):
```
def getchoice(self, option, choices, default=sentinel, note_valid=True):
    if type(choices) == type([]):
        choices = {i: i for i in choices}
    if choices and type(list(choices.keys())[0]) == int:
        c = self.getint(option, default, note_valid=note_valid)
    else:
        c = self.get(option, default, note_valid=note_valid)
    if c not in choices:
        raise error("Choice '%s' for option '%s' in section '%s'"
                    " is not a valid choice" % (c, option, self.section))
    return choices[c]
```