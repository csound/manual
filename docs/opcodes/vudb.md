<!--
id:vudb
category:Instrument Control:Sensing and Control
-->
# vudb
Lagged amplitude follower in decibels.


Equivalent to `lagud(dbamp(rms(signal)+1e-12), kup, kdown)`, useful to show the amplitude
of a signal in decibels as in a volume unit meter. 

## Syntax
=== "Modern"
    ``` csound-orc
    db:k = vudb(sig:a, lagup:k=0.05, lagdown:k=0.5, highpass:i=10)
    ```

=== "Classic"
    ``` csound-orc
    kdb rms asig, [klagup, klagdown, ihighpass]
    ```

### Initialization

_ihighpass_ (optional, default=10) -- low-pass filter cutoff for rms calculation 

### Performance

_sig_ -- input audio signal

_lagup_ -- 60dB lag time in secs for upgoing signal, defaults to 0.05

-lagdown_ -- 60dB lag time in secs for down signal, defaults to _lagup_ * 10


### Output

_db_ -- lagged rms of the input signal, in dB


## Examples

[vudb.csd](../examples/vudb.csd).

``` csound-csd title="Example of the vudb opcode." linenums="1"
--8<-- "examples/vudb.csd"
```

## See also

[Sensing and Control: Envelope followers](../control/sensing.md)
[lagud](lagud.md)
[dbamp](dbamp.md)
[rms](rms.md)
