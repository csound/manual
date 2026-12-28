<!--
id:strget
category:Strings:Definition
-->
# strget
Set  a string variable at initialization time to the value stored in [strset](../opcodes/strset.md) table at the specified index, or a string p-field from the score.

If there is no string defined for the index, the variable is left unchanged and keeps the value it had. A variable that was never assigned is empty, but in an instrument it may still hold the string of an earlier note, so assign a default before _strget_ where one is needed.

## Syntax
=== "Modern"
    ``` csound-orc
    Sdst = strget(indx)
    ```

=== "Classic"
    ``` csound-orc
    Sdst strget indx
    ```

### Initialization

_indx_ -- strset index, or score p-field

_Sdst_ -- destination string variable

## Examples

Here is an example of the strget opcode. It uses the file [strget.csd](../examples/strget.csd).

``` csound-csd title="Example of the strget opcode." linenums="1"
--8<-- "examples/strget.csd"
```

## See also

[String Manipulation Opcodes](../strings/manipulate.md)

## Credits

Author: Istvan Varga

2005
