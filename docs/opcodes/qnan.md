<!--
id:qnan
category:Mathematical Operations:Mathematical Functions
-->
# qnan
Returns the number of times the argument is not a number.

## Syntax
``` csound-orc
qnan(x) (no rate restriction)
```

## Examples

[qnan.csd](../examples/qnan.csd) checks the result of [sqrt](sqrt.md) before using it. The first input, -1, produces a NaN (not a number), so `qnan` returns 1. The next two inputs, 0 and 1, have real square roots, so `qnan` returns 0.

``` csound-csd title="Example of the qnan opcode." linenums="1"
--8<-- "examples/qnan.csd"
```

## See also

[Mathematical Functions](../math/mathfunc.md)

## Credits

Written by John ffitch.

New in Csound 5.14
