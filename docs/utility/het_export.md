<!--
id:het_export
category:Utilities
-->
# het_export
Converts a .het file to a comma separated text file.

## Syntax
```
het_export het_file cstext_file
csound -U het_export het_file cstext_file
```

### Initialization

_het_file_ - Name of the input .het file.

_cstext_file_ - Name of the output comma-separated text file.

The _het_export_ utility generates a comma-separated text file for manual editing of a .het file produced by the [HETRO](../utility/hetro.md) utility. It can be used in combination with [het_import](../utility/het_import.md) to produce data for the [adsyn](../opcodes/adsyn.md) generator.

## Examples

Run these commands in a directory containing [fox.wav](../examples/fox.wav).
The first command analyzes one harmonic over the first half second. It starts
with eight breakpoints per track to keep the exported lines short.

```sh
csound -U hetro -h 1 -n 8 -d 0.5 fox.wav fox.het
csound -U het_export fox.het fox-het.csv
```

Open `fox-het.csv` in a text editor. The first line starts with `HETRO 1,-1`
and contains the amplitude track. The next line starts with `-2` and contains
the frequency track. Each track lists pairs of times in milliseconds and
values. For example, `-2,0,100` starts the frequency track at 100 Hz at time zero.

## Credits

Author: John ffitch

1995
