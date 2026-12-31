<!--
id:qinf
category:Mathematical Operations:Mathematical Functions
-->
# qinf
Counts infinite values, using the sign of the first infinity.

## Syntax
``` csound-orc
qinf(x) (no rate restriction)
```

## Examples

[qinf.csd](../examples/qinf.csd) uses [exp](exp.md) to produce an overflow at initialization. For these single values, `qinf` returns 1 for positive infinity, -1 for negative infinity and 0 for a finite number.

``` csound-csd title="Example of the qinf opcode." linenums="1"
--8<-- "examples/qinf.csd"
```

## See also

[Mathematical Functions](../math/mathfunc.md)

## Credits

Written by John ffitch.

New in Csound 5.14
