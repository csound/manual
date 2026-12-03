<!--
id:swtfilter
category:Spectral Processing:Streaming
-->
# swtfilter
Creates a filtered copy of a streaming wavelet transform (SWT) with per-band gain control.

## Syntax
=== "Modern"
    ``` csound-orc
    wout:swt = swtfilter(wswt, xmode, xband, xslope)
    ```

=== "Classic"
    ``` csound-orc
    w:swt wout swtfilter wswt, xmode, xband, xslope
    ```

### Performance

_wswt_ -- source SWT stream, normally produced by [swtanal](../opcodes/swtanal.md).

_xmode_ -- filter mode: `0` for low-pass, `1` for high-pass, `2` for band-pass, or `3` for band-reject. Fractional, unrecognised, or non-finite values fall back to low-pass.

_xband_ -- fractional band centre. `0` is the approximation band `cA_J`; `1` to `J` select the detail bands `cD_J` to `cD_1` in coarsest-to-finest order. Values are clamped to `0` to `J`, so `J` selects the finest detail band. Non-finite values fall back to `0`.

_xslope_ -- gain transition sharpness. Values are clamped to `0.01` to `64`. Non-finite values fall back to `1`.

Each control may be k-rate or a-rate, independently of the others. Gains are applied to every coefficient sample of every frame:

```
LP = 1 / (1 + exp(slope * (b - centre)))
HP = 1 - LP
BP = exp(-slope * (b - centre)^2)
BR = 1 - BP
```

Here `b` is the band index and `centre` is the value of _xband_. Gains are clamped to `0` to `1`.

For a-rate controls, the output stream increases the latency by one frame size (`N`) so each filtered frame is available before synthesis begins. The control sample used for coefficient `n` of frame `m` is the source synthesis sample `m * H + L + n`, where `L` is the source latency and `H` is the hop size; the filtered stream starts the same frame at `m * H + L + N + n`. Controls are captured per synthesis sample, including overlapping frames. Uncaptured positions use the current control value; pending frames are flushed at note end.

For k-rate controls, the current k-rate value is applied to the whole output frame. `swtfilter` copies the source stream's metadata and history to the output stream, so the result can be resynthesised with [swtsynth](../opcodes/swtsynth.md) independently of the source. The source and output streams must not be the same variable.

## Examples

Here is an example that sweeps an a-rate band-pass centre through the SWT bands. It uses the file [swtfilter.csd](../examples/swtfilter.csd).

``` csound-csd title="Example of the swtfilter opcode." linenums="1"
--8<-- "examples/swtfilter.csd"
```

## See also

- [swtanal](../opcodes/swtanal.md)
- [swtget](../opcodes/swtget.md)
- [swtset](../opcodes/swtset.md)
- [swtsynth](../opcodes/swtsynth.md)
