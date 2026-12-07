<!--
id:scale2
category:Signal Generators:Linear and Exponential Generators
-->
# scale2
Arbitrary signal scaling with optional smoothing.

Maps an input range to an output range at initialization (i-rate) or at each control cycle (k-rate). Only the k-rate form supports smoothing.

## Syntax
=== "Modern"
    ``` csound-orc
    iscl = scale2:i(iinput, imin, imax [, iinmin] [, iinmax])
    kscl = scale2(kinput, kmin, kmax [, kimin, kimax, ihtime])
    ```

=== "Classic"
    ``` csound-orc
    iscl scale2 iinput, imin, imax [, iinmin] [, iinmax]
    kscl scale2 kinput, kmin, kmax [, kimin, kimax, ihtime]
    ```

### Initialization

In the i-rate form (new in Csound 7.1), _iinput_ is clamped to the input range and mapped once. The lower input bound _iinmin_ defaults to 0; the upper bound _iinmax_ defaults to 1 and must exceed _iinmin_. These bounds map to _imin_ and _imax_, respectively. The output range may run in either direction.

_ihtime_ (k-rate form only) -- smoothing half-time in seconds. For a constant mapped value, this is the time needed to halve the remaining difference between the output and that value. Zero disables smoothing (the default). Negative values are not allowed.

### Performance

_kinput_ -- input value. Values below _kimin_ or above _kimax_ are clamped to those bounds before scaling.

_kmin_ -- output value corresponding to _kimin_.

_kmax_ -- output value corresponding to _kimax_. The output range may run in either direction.

_kimin_ -- Optional; Minimum of the incoming value range, defaulting to zero.

_kimax_ -- Optional; Maximum of the incoming value range, defaulting to one. It must be greater than _kimin_.

Smoothing starts from zero each time the opcode initializes. The output can therefore start outside the output range while it moves toward the mapped value. With smoothing disabled, the output is the mapped value immediately.

> :warning: **Warning**
> 
> The argument order is minimum before maximum, which differs from _scale_.

## Examples

To map an initial value from the input range 2 to 6 onto a descending output range of 8 to 0:

``` csound-orc
iscl = scale2:i(3, 8, 0, 2, 6)  ; iscl is 6
```

For a k-rate example, see [scale2.csd](../examples/scale2.csd).

``` csound-csd title="Example of the scale2 opcode." linenums="1"
--8<-- "examples/scale2.csd"
```

## See also

[Linear and Exponential Generators](../siggen/lineexp.md)

## Credits

Author: John ffitch after David Akbari<br>
December<br>
2020<br>
