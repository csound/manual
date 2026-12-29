<!--
id:print
category:Signal I/O:Printing and Display
-->
# print
Prints numeric values or a single string at initialization.

## Syntax
=== "Modern"
    ``` csound-orc
    print(iarg [, iarg1] [, iarg2] [...])
    print(Stext)
    ```

=== "Classic"
    ``` csound-orc
    print iarg [, iarg1] [, iarg2] [...]
    print Stext
    ```

### Initialization

_iarg, iarg1, iarg2, ..._ -- i-rate variables or expressions.

_Stext_ -- a single string. _print_ writes the string as is and appends a newline. For example, `print("50% complete")` prints a literal percent sign. For formatted output, use [prints](prints.md).

### Performance

_print_ runs on each initialization pass through the instrument.

> :memo: **Note**
>
> For numeric arguments, _print_ truncates decimal places and may not show the complete value. Csound's precision depends on whether it is the floats (32-bit) or double (64-bit) version, since most internal calculations use one of these formats. If you need more resolution in the console output, you can try [printf](../opcodes/printf.md).

## Examples

Here is an example of the print opcode. It uses the file [print.csd](../examples/print.csd).

``` csound-csd title="Example of the print opcode." linenums="1"
--8<-- "examples/print.csd"
```

Its output should include lines like these:

```
instr 1:  irand = 2.930
instr 1:  irand = 0.420
instr 1:  irand = 2.316
```

## See also

[Printing and Display](../sigio/pdisplay.md)
