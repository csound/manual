<CsoundSynthesizer>
<CsOptions>
-n -d
</CsOptions>
<CsInstruments>
sr = 48000
ksmps = 48
0dbfs = 1

instr 1
  ; Deliberately overflow the exponential to obtain positive infinity.
  iLarge = exp(1000)
  printfi "Positive infinity: %d\n", 1, qinf(iLarge)
  printfi "Negative infinity: %d\n", 1, qinf(-iLarge)
  printfi "Finite value: %d\n", 1, qinf(exp(1))
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
e
</CsScore>
</CsoundSynthesizer>
