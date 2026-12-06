<!--
id:strlfosc
category:Signal Generators:Models and Emulations
-->
# strlfosc
Stuart-Landau oscillator driven by external audio signals, single or as a bank of coupled oscillators.

_strlfosc_ is [strlosc](../opcodes/strlosc.md) driven by external audio signals, which are added to the real part of the complex state _z_:

```
dz/dt   = f(z) + gain * force
dz_n/dt = f_n(z_n) + K * sum_k W[n][k] * (z_k - z_n) + sum_m G[n][m] * F[m]
```

where _f_ is the Stuart-Landau equation of [strlosc](../opcodes/strlosc.md). A driving signal close enough in frequency entrains the oscillator, which then runs at the frequency of the source instead of its own. The array variant drives _N_ (optionally coupled) oscillators with _M_ sources, routed through a gain matrix.

## Syntax
=== "Modern"
    ``` csound-orc
    re:a, im:a = strlfosc(amp:k, freq:k, lambda:k, beta:k, force:a, gain:k [, amp0:i, phs:i, enable:k, reset:k])
    re:a[], im:a[] = strlfosc(amp:k[], freq:k[], lambda:k[], beta:k[], W:k[][], K:k, F:a[], G:k[][], amp0:i[], phs:i[] [, enable:k, reset:k])
    ```

=== "Classic"
    ``` csound-orc
    are, aim strlfosc kamp, kfreq, klambda, kbeta, aforce, kgain [, iamp0, iphs, kenable, kreset]
    are[], aim[] strlfosc kamp[], kfreq[], klambda[], kbeta[], kW[][], kK, aF[], kG[][], iamp0[], iphs[] [, kenable, kreset]
    ```

### Initialization

_amp0_ -- initial radius (default 1). Must be >= 0. In the array variant it is required, and it must be a 1-D array of length _N_.

_phs_ -- initial phase in radians (default 0). In the array variant it is required, and it must be a 1-D array of length _N_.

### Performance

_re_, _im_, _amp_, _freq_, _lambda_, _beta_, _W_, _K_, _enable_ and _reset_ are those of [strlosc](../opcodes/strlosc.md).

_force_ -- driving signal of the single oscillator.

_gain_ -- forcing gain (1/s). With _gain_ = 0 the output is exactly that of [strlosc](../opcodes/strlosc.md).

_F_ -- 1-D array of _M_ >= 1 driving signals (sources). The index in _F_ only names the source: which oscillators receive it is set by _G_.

_G_ -- _N_ x _M_ forcing gains (1/s). _G[n][m]_ is how strongly oscillator _n_ receives source _m_ (row = receiver, as in _W_). A column of _G_ sends one source to several oscillators; a row with several non-zero values mixes several sources into one oscillator. With _G_ = 0 the output is exactly that of [strlosc](../opcodes/strlosc.md). Values can change at k-rate; the size is fixed at init. The single variant is the 1 x 1 case.

_N_ is taken from _W_, which must be _N_ x _N_. To drive independent oscillators, pass _K_ = 0 or a _W_ of zeros.

The forcing is ignored while _enable_ = 0 and by oscillators with _amp_ = 0. It does not enter the coupling directly: a forced oscillator passes its response on to the others through its own state.

#### Entrainment

A sinusoid of amplitude _E_ (gain included) and frequency _fF_ entrains an oscillator of radius _A_ and frequency _f0_, which then runs at _fF_, when approximately (phase reduction, large _lambda_)

```
2*pi*|fF - f0| <= E / (2*A)
```

The factor 2 comes from the real input: only the co-rotating half of a real sinusoid entrains. The scale is 1/s, so a full-scale signal (_E_ = 1) with _A_ = 1 locks only within about 0.08 Hz, and gains of tens to hundreds are typical: 1 Hz of detuning with _A_ = 1 needs _E_ >= 4*pi, about 12.6.

#### Integration

The forcing is added as an explicit Euler step after the coupling and before the exact radial step of [strlosc](../opcodes/strlosc.md), so a forcing sample shows up in the output one sample later. The forcing does not depend on the state, so it adds no stability limit. In the array variant it costs O(N*M) per sample; zero gains are skipped. With both coupling and forcing the cost is O(N^2 + N*M) per sample: the forcing term dominates when there are more sources than oscillators (_M_ > _N_).

## Examples

Here is an example of the strlfosc opcode: an oscillator entrained by a sinusoid as the forcing gain grows. It uses the file [strlfosc.csd](../examples/strlfosc.csd).

``` csound-csd title="Example of the strlfosc opcode." linenums="1"
--8<-- "examples/strlfosc.csd"
```

Here is an example of the array variant, routing two sources to three oscillators through the gain matrix. It uses the file [strlfosc-2.csd](../examples/strlfosc-2.csd).

``` csound-csd title="Example of the strlfosc opcode with an array of oscillators." linenums="1"
--8<-- "examples/strlfosc-2.csd"
```

## See also

[Models and Emulations](../siggen/models.md)

[strlosc](../opcodes/strlosc.md)

## Credits

Author: Pasquale Mainolfi<br>
Italy<br>
New in Csound version 7.0<br>
December 2026.
