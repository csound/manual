<!--
id:pv_export
category:Utilities
-->
# pv_export
Converts a .pvx file to a comma separated text file.

## Syntax
```
pv_export pv_file cstext_file
csound -U pv_export pv_file cstext_file
```

### Initialization

_pv_file_ - Name of the input .pvx file.

_cstext_file_ - Name of the output comma-separated text file.

The _pv_export_ utility generates a comma-separated text file for manual editing of a .pvx file produced by the [PVANAL](../utility/pvanal.md) utility. It can be used in combination with [pv_import](../utility/pv_import.md) to produce data for the [pvoc](../opcodes/pvoc.md) generator.

## Examples

Start with [fox.wav](../examples/fox.wav) in the current directory. Run
[pvanal](pvanal.md) with a 256-point FFT, then export the analysis as text.

```sh
csound -U pvanal -n 256 fox.wav fox.pvx
csound -U pv_export fox.pvx fox-pv.csv
```

Open `fox-pv.csv` in a text editor. The first four lines contain two sets
of header names and values. Find `AnalysisBins` on the third line and its
value, 129, on the fourth. Each subsequent row for this mono file contains
129 pairs of values, one amplitude and one frequency in Hz per bin.

## Credits

Author: John ffitch

1995
