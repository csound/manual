<!--
id:swtseamix
category:Spectral Processing:Streaming
-->
# swtseamix

Combines two compatible SWT streams by selecting a winner per subband and crossfading between successive winners.

## Syntax

=== "Modern"
    ``` csound-orc
    wout:swt = swtseamix(w1, w2, kmode, kparam)
    ```

=== "Classic"
    ``` csound-orc
    wout:swt swtseamix w1, w2, kmode, kparam
    ```

### Initialization

_w1_ and _w2_ -- input SWT streams, normally produced by [swtanal](../opcodes/swtanal.md) or an equivalent source. They must have the same frame size, hop size, number of levels, capacity, wavelet family, wavelet order, boundary mode, window pair, OLA mode, and history depth.

_wout_ -- output SWT stream. It must be a different variable from _w1_ and _w2_. The output uses the metadata of _w1_, except that its latency is the greater of the two input latencies.

### Performance

_kmode_ -- winner-selection mode. Fractional values are rounded to an integer and values outside `0` to `2` are clamped:

- `0` -- bias mode.
- `1` -- hysteresis mode.
- `2` -- metric-selection mode.

_kparam_ -- parameter used by the active mode. Non-finite values fall back to `0`.

In mode `0`, _kparam_ is a bias in the range `-1` to `1`. Positive values favour _w2_ and negative values favour _w1_. The biased subband strengths are compared directly and the larger wins.

In mode `1`, _kparam_ is a nonnegative hysteresis margin, clamped to `0` to `1000000`. The previous winning input keeps a subband unless the other input's strength exceeds the winner's strength by the requested margin. This reduces rapid winner changes on near-equal subbands.

In mode `2`, _kparam_ selects the strength metric: `0` uses RMS energy and `1` uses peak magnitude. Other values are clamped to `0` or `1`.

For each band, `swtseamix` computes the selected strength for both inputs and sets target gains of `(1, 0)` when _w1_ wins or `(0, 1)` when _w2_ wins. The output crossfades from the previous gains to the target gains across the band coefficients:

```
alpha = (i + 1) / bandSize
weight1 = (1 - alpha) * previousGain1 + alpha * targetGain1
weight2 = (1 - alpha) * previousGain2 + alpha * targetGain2
coefficient = weight1 * w1coefficient + weight2 * w2coefficient
```

The winning input and its target gains are retained for the next frame. Silent and near-silent subbands use a small nonzero strength floor so the comparison stays finite.

`swtseamix` processes all frame positions available in both inputs and does not consume input frames. If either input is reinitialised (its generation or start time changes), winner history, crossfade state, and output history are reset. If `swtseamix` is skipped long enough that an input advances beyond the retained history, the unrecoverable frames are dropped, the output realigns to the oldest frames still available and restarts, and the winner and crossfade state are retained.

Incompatible input layouts and in-place use, where the output variable is the same as an input variable, are reported as errors.

## Examples

Here is an example that selects between two SWT streams and resynthesises the result. It uses the file [swtseamix.csd](../examples/swtseamix.csd).

``` csound-csd title="Example of the swtseamix opcode." linenums="1"
--8<-- "examples/swtseamix.csd"
```

## See also

- [swtanal](../opcodes/swtanal.md)
- [swtget](../opcodes/swtget.md)
- [swtmix](../opcodes/swtmix.md)
- [swtset](../opcodes/swtset.md)
- [swtsynth](../opcodes/swtsynth.md)
