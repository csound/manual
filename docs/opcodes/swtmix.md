<!--
id:swtmix
category:Spectral Processing:Streaming
-->
# swtmix

Mixes two compatible stationary wavelet transform (SWT) streams coefficient by coefficient.

## Syntax

=== "Modern"
    ``` csound-orc
    wout:swt = swtmix(w1, w2)
    wout:swt = swtmix(w1, w2, kbal)
    wout:swt = w1 + w2
    ```

=== "Classic"
    ``` csound-orc
    wout:swt swtmix w1, w2
    wout:swt swtmix w1, w2, kbal
    ```

The balanced three-argument form is registered internally as `swtmix.b`, but it is called with the base name `swtmix`; Csound selects the variant from the argument types.

### Initialization

_w1_ and _w2_ -- input SWT streams, normally produced by [swtanal](../opcodes/swtanal.md) or an equivalent source. They must have the same frame size, hop size, number of levels, capacity, wavelet family, wavelet order, boundary mode, window pair, OLA mode, and history depth.

_wout_ -- output SWT stream. It must be a different variable from _w1_ and _w2_. The output uses the metadata of _w1_, except that its latency is the greater of the two input latencies.

### Performance

_kbal_ -- balance between the two inputs for the three-argument form. A value of `0` selects _w1_, a value of `1` selects _w2_, and values between them produce a weighted mix:

```
coefficient = (1 - kbal) * w1coefficient + kbal * w2coefficient
```

Values are clamped to `0` to `1`. Non-finite values fall back to `0.5`.

Plain `swtmix` and the `+` operator use equal weights:

```
coefficient = 0.5 * (w1coefficient + w2coefficient)
```

The `+` overload is available only when both operands are SWT streams.

`swtmix` processes all frame positions available in both inputs and writes the mixed frames to the output. It does not consume input frames, so the inputs can be reused by other opcodes. If either input is reinitialised (its generation or start time changes), the mixer clears its output history and restarts from frame zero. If `swtmix` is skipped long enough that an input advances beyond the retained history, the unrecoverable frames are dropped and the mixer realigns to the oldest frames still available, restarting the output.

Incompatible input layouts and in-place use, where the output variable is the same as an input variable, are reported as errors.

## Examples

Here is an example that mixes two SWT streams and resynthesises the result. It uses the file [swtmix.csd](../examples/swtmix.csd).

``` csound-csd title="Example of the swtmix opcode." linenums="1"
--8<-- "examples/swtmix.csd"
```

## See also

- [swtanal](../opcodes/swtanal.md)
- [swtget](../opcodes/swtget.md)
- [swtseamix](../opcodes/swtseamix.md)
- [swtset](../opcodes/swtset.md)
- [swtsynth](../opcodes/swtsynth.md)
