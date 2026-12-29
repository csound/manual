<!--
id:powoftwo
category:Mathematical Operations:Mathematical Functions
-->
# powoftwo
Raises 2 to the power of the input value.

## Syntax
``` csound-orc
powoftwo(x)
```

### Performance

_powoftwo_ returns 2<sup>_x_</sup> at i-rate, k-rate or a-rate. At a-rate it calculates the result for each sample.

Csound 7 does not clip the exponent to a fixed range. For example, `powoftwo(16)` returns 65536 and `powoftwo(-6)` returns 0.015625. The result is limited by the floating-point precision of the build. A sufficiently large positive exponent can produce positive infinity, and a sufficiently large negative exponent can produce zero.

## Examples

Here is an example of the powoftwo opcode. It uses the file [powoftwo.csd](../examples/powoftwo.csd).

``` csound-csd title="Example of the powoftwo opcode." linenums="1"
--8<-- "examples/powoftwo.csd"
```

Its output should include a line like this:

```
instr 1:  iQuantize = 32768.000
instr 1:  iQuantize = 2048.000
instr 1:  iQuantize = 128.000
instr 1:  iQuantize = 8.000
instr 1:  iQuantize = 2.000
instr 1:  iQuantize = 1.000
```

## See also

[Mathematical Functions](../math/mathfunc.md)

## Credits

Author: Gabriel Maldonado<br>
Italy<br>
June 1998<br>

Author: John ffitch<br>
University of Bath, Codemist, Ltd.<br>
Bath, UK<br>
July 1999<br>

New in Csound version 3.57
