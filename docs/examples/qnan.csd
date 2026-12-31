<CsoundSynthesizer>
<CsOptions>
-n -d
</CsOptions>
<CsInstruments>
sr = 48000
ksmps = 48
0dbfs = 1

instr 1
  ; Try a negative input, zero and a positive input on successive cycles.
  kInput = timeinstk() - 2
  kRoot = sqrt(kInput)
  if qnan(kRoot) == 1 then
    printks "No real square root for %d\n", 0, kInput
  else
    printks "Square root of %d = %g\n", 0, kInput, kRoot
  endif
endin
</CsInstruments>
<CsScore>
i 1 0 0.003
e
</CsScore>
</CsoundSynthesizer>
