<!--
id:strlosc
category:Signal Generators:Models and Emulations
-->
# strlosc
Stuart-Landau oscillator, single or as a bank of coupled oscillators.

_strlosc_ implements the Stuart-Landau oscillator, the normal form of a supercritical Hopf bifurcation: the simplest self-sustained oscillator with a stable limit cycle. With _beta_ = 0 it is the classic (isochronous) Hopf oscillator. The complex state _z = x + iy_ evolves as

```
dz/dt = lambda * (1 - |z|^2 / A^2) * z + i * (2*pi*freq + beta * (A^2 - |z|^2)) * z
```

where _A_ is the target amplitude. This is a normalised form: on the limit cycle (_|z| = A_) both the radial term and the _beta_ term vanish, so with _lambda_ > 0 the steady-state radius is exactly _A_ and the steady-state frequency is exactly _freq_. _lambda_ and _beta_ only shape how the oscillator gets there: attacks, resets and amplitude changes.

The array variant integrates _N_ oscillators together, sample by sample, with diffusive coupling, so that they can synchronise.

## Syntax
=== "Modern"
    ``` csound-orc
    re:a, im:a = strlosc(amp:k, freq:k, lambda:k, beta:k [, amp0:i, phs:i, enable:k, reset:k])
    re:a[], im:a[] = strlosc(amp:k[], freq:k[], lambda:k[], beta:k[], W:k[][], K:k, amp0:i[], phs:i[] [, enable:k, reset:k])
    ```

=== "Classic"
    ``` csound-orc
    are, aim strlosc kamp, kfreq, klambda, kbeta [, iamp0, iphs, kenable, kreset]
    are[], aim[] strlosc kamp[], kfreq[], klambda[], kbeta[], kW[][], kK, iamp0[], iphs[] [, kenable, kreset]
    ```

### Initialization

_amp0_ -- initial radius (default 1). Must be >= 0. With _lambda_ > 0 an initial radius of 0 is a fixed point and the oscillator stays silent. In the array variant it is required, and it must be a 1-D array of length _N_ (one value per oscillator).

_phs_ -- initial phase in radians (default 0). In the array variant it is required, and it must be a 1-D array of length _N_. Oscillators that start identical stay identical, so spread the initial phases.

### Performance

_re_, _im_ -- real and imaginary parts of _z_, i.e. two signals in quadrature. In the array variant _re[j]_ and _im[j]_ are the outputs of oscillator _j_.

_amp_ -- limit-cycle radius _A_. With _amp_ = 0 the output is silent and the state is left untouched.

_freq_ -- frequency in Hz on the limit cycle. It is not range-checked: keeping it below Nyquist is up to the user.

_lambda_ -- radial attraction rate (1/s).

* _lambda_ > 0: _z_ converges to the limit cycle; the larger the value, the faster.
* _lambda_ = 0: the radius is held.
* _lambda_ < 0: the limit cycle repels. _z_ decays towards 0 (damped oscillation) only while _|z| < A_; at _|z| = A_ the radius is held, and with _|z| > A_ it grows without bound.

_beta_ -- amplitude/frequency coupling (non-isochronicity). Away from the limit cycle the instantaneous frequency is

```
freq + beta * (A^2 - |z|^2) / (2*pi)
```

so _beta_ bends the pitch during attacks, resets and amplitude changes. With _beta_ > 0 an oscillator that grows towards the limit cycle starts sharp and glides down to _freq_; with _beta_ < 0 it starts flat and glides up.

_enable_ -- when 0 the state is frozen and the output holds its last value (default 1).

_reset_ -- on a 0 → non-zero transition the state is set back to _amp0_ and _phs_ (default 0). A state that has become non-finite is also set back, at the start of the next k-cycle.

_amp_, _freq_, _lambda_ and _beta_ are i- or k-rate in the single variant. In the array variant they are 1-D k-rate arrays of length _N_, checked at every k-cycle: shortening one of them during performance is a performance error.

#### Coupled oscillators

The array variant integrates _N_ oscillators with diffusive coupling:

```
dz_j/dt = f_j(z_j) + K * sum_k W[j][k] * (z_k - z_j)
```

where _f_j_ is the single-oscillator equation above with the parameters of oscillator _j_. _N_ is taken from _W_.

_W_ -- _N_ x _N_ coupling weights. _W[j][k]_ is how strongly oscillator _j_ receives from oscillator _k_ (row = receiver), so _W_ need not be symmetric. The diagonal is ignored. Values can change at k-rate; the size is fixed at init.

_K_ -- global coupling strength (1/s). The sum is not normalised: for all-to-all coupling divide _K_ (or _W_) by _N_ if the synchronisation threshold should not depend on _N_. _K_ = 0, or _W_ = 0, gives _N_ independent oscillators.

_enable_ and _reset_ act on all oscillators at once. An oscillator with _amp[j]_ = 0 is silent and disconnected: it neither receives nor transmits coupling.

Diffusive coupling vanishes between oscillators that are in phase with the same radius, so it does not disturb a synchronised state. For two oscillators with _W_ = [[0,1],[1,0]] whose angular frequencies differ by _dw = 2*pi*df_:

* they phase-lock when _K >= |dw| / 2 = pi * |df|_;
* the locked phase difference is _asin(dw / (2*K))_;
* the locked radius is _A * sqrt(1 + K * (cos(phi) - 1) / lambda)_.

Strong coupling between very detuned oscillators can drive them all to 0 (amplitude death), a known property of the model.

#### Integration

Each sample is advanced in three steps: an exact step for the radial term, a norm-preserving rotation for the _beta_ shear (Cayley form, no trigonometry per sample) and an exact rotation by _2*pi*freq/sr_, computed once per k-cycle. The radial term alone makes _|z|^2_ follow a logistic equation, whose closed-form solution over one sample is

```
|z'|^2 = A^2 * |z|^2 / (|z|^2 + (A^2 - |z|^2) * exp(-2 * lambda / sr))
```

This step has no stability limit: with _lambda_ > 0 the radius moves monotonically towards _A_ from any starting radius, whatever _lambda_, _amp0_ or a sudden change of _amp_.

In the coupled variant the coupling terms of all oscillators are first computed from the state at the start of the sample, so the result does not depend on the order of the oscillators. Each oscillator then adds its coupling as an explicit Euler step before the radial step. The cost is O(N^2) per sample; zero weights are skipped. The coupling step becomes unstable when _K * max_j sum_k |W[j][k]|_ approaches _sr_; keeping it well below is up to the user.

With _lambda_ < 0 and _|z| > A_ the model itself diverges in finite time: the oscillator outputs very large, then non-finite samples. Once its state is non-finite it is set back to _amp0_ and _phs_ at the start of the next k-cycle (in the array variant, only that oscillator is).

## Examples

Here is an example of the strlosc opcode, showing the effect of _lambda_ and _beta_ on the attack. It uses the file [strlosc.csd](../examples/strlosc.csd).

``` csound-csd title="Example of the strlosc opcode." linenums="1"
--8<-- "examples/strlosc.csd"
```

Here is an example of the array variant: four detuned oscillators that synchronise as the coupling strength grows. It uses the file [strlosc-2.csd](../examples/strlosc-2.csd).

``` csound-csd title="Example of the strlosc opcode with coupled oscillators." linenums="1"
--8<-- "examples/strlosc-2.csd"
```

## See also

[Models and Emulations](../siggen/models.md)

[strlfosc](../opcodes/strlfosc.md)

## Credits

Author: Pasquale Mainolfi<br>
Italy<br>
New in Csound version 7.0<br>
December 2026.
