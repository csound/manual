<!--
id:fillarray
category:Array Opcodes
-->
# fillarray
Fills an array from a list of values or a text file.


## Syntax
=== "Modern"
    ``` csound-orc
    karray[] = fillarray(ival1, ival2,.....ivaln)
    karray = fillarray(ival1, ival2,.....ivaln)
    karray = fillarray(kval1, kval2,.....kvaln)
    iarray[] = fillarray(Sfilename)
    karray[] = fillarray(Sfilename)
    Sarray[] = fillarray(Sval1, Sval2, ...)
    ```

=== "Classic"
    ``` csound-orc
    karray[] fillarray ival1, ival2,.....ivaln
    karray fillarray ival1, ival2,.....ivaln
    karray fillarray kval1, kval2,.....kvaln
    iarray[] fillarray Sfilename
    karray[] fillarray Sfilename
    Sarray[] fillarray Sval1, Sval2, ...
    ```

The following expression can also be used,

```
array:{i,k}[] = [val1, val2, ..., valN]
```

where _val1_ etc are as above for `fillarray`.

### Initialization

_ival1,...ivaln_ -- values to place in the vector.

In the second form the answer array must be pre-declared, and it may be a multidimensional array which if filled in row-major order.

With an i-rate or k-rate output array, a single string argument names a text file. _fillarray_ reads the numbers once at initialization. Separate the numbers with spaces, commas or line breaks. For example, if `values.txt` contains `1, -2.5, 3e1`, the following statement fills `iNumbers` with `[1, -2.5, 30]`.

``` csound-orc
iNumbers[] = fillarray("values.txt")
```

Use [string2array](string2array.md) when the string itself contains the numbers. With a string array as the output, _fillarray_ stores the supplied strings as elements.

``` csound-orc
SNames[] = fillarray("red", "blue")
```

### Performance

In the third form the vector is regenerated at k-rate with values _kval1,..., kvaln_.

## Examples

Here is an example of the fillarray opcode. It uses the file [fillarray.csd](../examples/fillarray.csd).

``` csound-csd title="Example of the fillarray opcode." linenums="1"
--8<-- "examples/fillarray.csd"
```

## See also

[string2array](string2array.md) reads numeric values from a string at initialization.

[Array opcodes](../math/array.md)

## Credits

Author: John ffitch<br>
Codemist Ltd<br>
2013<br>

New in version 6.00

Third, k-rate, form new in 6.12
