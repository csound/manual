<!--
id:cntCycles
category:Instrument Control:Sensing and Control
-->
# cntcycles
Get the number of times a counter has cycled.

> :warning: **Deprecated alias**
>
> `cntCycles` is a deprecated alias of `cntcycles` in Csound 7. Use `cntcycles` in new code. The old name still works for compatibility.

Plugin opcode in counter.

## Syntax
=== "Modern"
    ``` csound-orc
    kval = cntcycles(icnt)
    ```

=== "Classic"
    ``` csound-orc
    kval cntCycles icnt
    ```

### Initialization

_icnt_ -- the handle of a counter object from a call to _cntcreate_.

### Performance

_kval_ -- number of times the counter has wrapped. Reading this value does not advance the counter.

## Examples

In [cntcycles.csd](../examples/cntcycles.csd), [count](count.md) advances a counter from 0 to 2. Read `cntcycles` after each call to see when the counter wraps.

``` csound-csd title="Count completed wraps" linenums="1"
--8<-- "examples/cntcycles.csd"
```

The first seven values are `0, 1, 2, 0, 1, 2, 0`. The corresponding wrap counts are `0, 0, 0, 1, 1, 1, 2`. The first wrap occurs on the fourth call, when `count` returns to 0.

## See also

[Program Flow Control: Counter](../control/pgmctl.md)

## Credits

By: John ffitch June 2020

New in version 6.15
