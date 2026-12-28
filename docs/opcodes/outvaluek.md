<!--
id:outvaluek
category:Signal I/O:Signal Output
-->
# outvaluek
Sends a string to a user-defined channel at performance time.

## Syntax
=== "Modern"
    ``` csound-orc
    outvaluek(Schannel, Smessage)
    ```

=== "Classic"
    ``` csound-orc
    outvaluek Schannel, Smessage
    ```

### Performance

_Schannel_ -- Channel name

_Smessage_ -- The string or string variable sent to the channel

**NB**: `outvaluek Schannel, Svalue` works only at performance. If not gated in any way (by enclosing it within an if-clause),
it will fire every cycle. 

Use [outvalue](outvalue.md) to send strings at init time

## Examples

Here is an example of the outvaluek opcode. It uses the file [outvaluek.csd](../examples/outvaluek.csd).

``` csound-csd title="Example of the outvaluek opcode." linenums="1"
--8<-- "examples/outvaluek.csd"
```

## See also

[Signal Output](../sigio/output.md)
[outvalue](outvalue.md)

## Credits

Author: Eduardo Moguillansky, 2026

Available since csound 7.1
