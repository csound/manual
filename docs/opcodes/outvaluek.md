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

In [outvaluek.csd](../examples/outvaluek.csd), [timeinstk](timeinstk.md) counts control cycles. The instrument runs for five cycles and sends two messages to the host on the `status` channel, `Cycle 1` and `Cycle 3`.

The host receives the strings through its output channel callback. If you run the example from the command line without a callback, Csound warns that `OutputChannelCallback` is not set. [printks](printks.md) also prints both messages so you can follow the example in the console.

``` csound-csd title="Example of the outvaluek opcode." linenums="1"
--8<-- "examples/outvaluek.csd"
```

## See also

[Signal Output](../sigio/output.md)
[outvalue](outvalue.md)

## Credits

Author: Eduardo Moguillansky, 2026

Available since csound 7.1
