<!--
id:rtclock
category:Instrument Control:Time Reading
-->
# rtclock
Read the real time clock from the operating system.

## Syntax
=== "Modern"
    ``` csound-orc
    ires = rtclock()
    kres = rtclock()
    ```

=== "Classic"
    ``` csound-orc
    ires rtclock
    kres rtclock
    ```

### Initialization and performance

`rtclock` returns elapsed real time in seconds since Csound initialized its timer. The i-rate form reads the clock once at initialization. The k-rate form reads it on each control cycle.

The clock resolution depends on the platform and build. Consecutive readings can be equal.

## Examples

The example [rtclock.csd](../examples/rtclock.csd) measures how long it takes to render a one-second event offline. It subtracts the initial clock reading from each new reading and prints the difference alongside [eventtime](eventtime.md). The render may take much less than one second of real time.

``` csound-csd title="Example of the rtclock opcode." linenums="1"
--8<-- "examples/rtclock.csd"
```

## See also

[systime](systime.md), [Time Reading](../control/timeread.md)

## Credits

Author: John ffitch

New in version 4.10
