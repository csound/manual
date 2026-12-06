<!--
id:swtvoc
category:Spectral Processing:Streaming
-->
# swtvoc
Applies modulator-derived subband gains to a carrier SWT stream.

## Syntax
=== "Modern"
    ``` csound-orc
    wout:swt = swtvoc(wcar, wmod, kmode, kdepth, kwinmode, kwinsize, ksmooth)
    ```

=== "Classic"
    ``` csound-orc
    wout:swt swtvoc wcar, wmod, kmode, kdepth, kwinmode, kwinsize, ksmooth
    ```

### Performance

_wcar_ -- carrier SWT stream, normally produced by [swtanal](../opcodes/swtanal.md).

_wmod_ -- modulator SWT stream, normally produced by [swtanal](../opcodes/swtanal.md). It must have the same frame size, hop size, wavelet family, wavelet order, boundary mode, window pair, OLA mode, latency, and history depth as _wcar_.

_wout_ -- output SWT stream. It must be a different variable from _wcar_ and _wmod_.

_kmode_ -- gain mode: `0` applies the modulator RMS directly, and `1` applies a carrier-normalised gain. Fractional, unrecognised, or non-finite values fall back to `0`.

_kdepth_ -- depth of carrier-normalised gain in mode `1`. Values are clamped to `0` to `1`. Non-finite values fall back to `0`.

_kwinmode_ -- RMS window: `0` uses the current frame, `1` uses a moving window of frames, and `2` uses an exponential moving average over frames. Fractional, unrecognised, or non-finite values fall back to `0`.

_kwinsize_ -- window length in frames for modes `1` and `2`. Values are clamped to `1` to the stream history depth. Non-finite values fall back to `1`. The exponential weighting factor is `2 / (kwinsize + 1)`, or `1` when _kwinsize_ is `1`.

_ksmooth_ -- smoothing coefficient applied between successive frame gains. Values are clamped to `0` to `0.99`. Non-finite values fall back to `0`.

All controls are k-rate and are applied to the whole output frame. For each band, mode `0` computes:

```
gain = modRms
```

Mode `1` computes:

```
gain = 1 + depth * (modRms / (carRms + 1e-12) - 1)
```

All gains are clamped to `0` to `16`. The moving and exponential RMS states are reset when either input stream is reinitialised or its frame count moves backwards. `swtvoc` copies the carrier stream's metadata and history to the output stream, so the result can be resynthesised with [swtsynth](../opcodes/swtsynth.md) independently of the inputs.

## Examples

Here is an example that applies moving-window RMS gains from a modulator to a carrier. It uses the file [swtvoc.csd](../examples/swtvoc.csd).

``` csound-csd title="Example of the swtvoc opcode." linenums="1"
--8<-- "examples/swtvoc.csd"
```

## See also

- [swtanal](../opcodes/swtanal.md)
- [swtfilter](../opcodes/swtfilter.md)
- [swtget](../opcodes/swtget.md)
- [swtset](../opcodes/swtset.md)
- [swtsynth](../opcodes/swtsynth.md)
