<!--
id:swtamp
category:Spectral Processing:Streaming
-->
# swtamp

Applies subband gain and optional waveshaping saturation to a stationary wavelet transform (SWT) stream.

## Syntax

=== "Modern"
    ``` csound-orc
    wout:swt = swtamp(wIn, kgain[, ksatmode, kdrive, kfn])
    wout:swt = kgain * wIn
    wout:swt = wIn * kgain
    ```

=== "Classic"
    ``` csound-orc
    wout:swt swtamp wIn, kgain[, ksatmode, kdrive, kfn]
    ```

### Initialization

_wIn_ -- input SWT stream, normally produced by [swtanal](../opcodes/swtanal.md) or an equivalent source. It must be an initialised SWT stream with a valid frame and history.

_wout_ -- output SWT stream. It must be a different variable from _wIn_. If _wout_ already has allocated storage, its frame size, hop size, number of levels, capacity, history depth, wavelet family, wavelet order, boundary mode, window pair, and OLA mode must match _wIn_. The output copies the metadata, current frame, and history of _wIn_, and applies the gain and shaping to the copied coefficients.

### Performance

_kgain_ -- gain applied to every output coefficient. It is k-rate. Non-finite values fall back to `0`.

_ksatmode_ -- saturation mode, an integer from `0` to `5`. Fractional values are truncated toward zero, and values outside the range are clamped. Non-finite values fall back to `0`. The default is `0`:

- `0` -- linear gain.
- `1` -- hyperbolic tangent saturation.
- `2` -- cubic soft clipping.
- `3` -- asymmetric tube-style saturation.
- `4` -- steep hard saturation.
- `5` -- function-table waveshaping.

_kdrive_ -- input drive applied before the nonlinear shaping. Values are clamped to `0` or greater, and non-finite values fall back to `1`. The default is `1`.

_kfn_ -- function-table number used by mode `5`. The default is `0`. When _kfn_ is k-rate it may change during performance. Mode `5` resolves the table during initialisation or when the table number changes during performance, and reports an error if the table is not valid.

For an input coefficient `x`, the drive sets `u = kdrive * x` and the shaped coefficient `y` is:

```
mode 0:  y = x
mode 1:  y = tanh(u)
mode 2:  y = u - u^3 / 3            (u clamped to -1 .. 1; y stays within -2/3 .. 2/3)
mode 3:  y = tanh(u) * (1 - b^2) / (1 + tanh(u) * b),  b = tanh(0.3)
mode 4:  y = 4u                     (clamped to -1 .. 1)
mode 5:  y = table(u)               (u clamped to -1 .. 1)
```

The output coefficient is `kgain * y`. In mode `0` the gain is applied directly to the input coefficient; in the other modes it follows the shaping. Non-finite shaped values are replaced by `0` before the gain is applied. Mode `3` is an asymmetric tube-style curve that is not odd-symmetric about zero. In mode `5` the table is read across its full length, mapping `-1` to the first table value and `1` to the last, with linear interpolation between points. Mode `5` reports an error if _kfn_ does not name a valid function table.

`swtamp` consumes the new input frames since its previous call and writes shaped copies to the output history. The current output frame is recomputed from the current input frame on each call, so coefficient edits made through [swtset](../opcodes/swtset.md) are reflected in the output. The input stream is not modified.

If the input is reinitialised (its generation or start time changes), or its frame count moves backwards, the output frame and history are cleared and the opcode restarts from the input's current position. If `swtamp` is skipped long enough that the input advances beyond the retained history, a performance error reports the history overrun.

The `*` operator provides the same linear gain as mode `0` and is commutative: both `kgain * wIn` and `wIn * kgain` are equivalent to `swtamp(wIn, kgain)`. The gain is k-rate and is applied to the stream as it is processed.

In-place use, where the output variable is the same as the input variable, and incompatible output layouts are reported as errors.

## Examples

Here is an example that applies tanh saturation to an SWT stream and then scales the result with the `*` operator. It uses the file [swtamp.csd](../examples/swtamp.csd).

``` csound-csd title="Example of the swtamp opcode." linenums="1"
--8<-- "examples/swtamp.csd"
```

## See also

- [swtanal](../opcodes/swtanal.md)
- [swtfilter](../opcodes/swtfilter.md)
- [swtget](../opcodes/swtget.md)
- [swtset](../opcodes/swtset.md)
- [swtsynth](../opcodes/swtsynth.md)
