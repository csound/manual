<CsoundSynthesizer>
<CsOptions>
-n -d
</CsOptions>
<CsInstruments>
sr = 44100
ksmps = 32
0dbfs = 1

instr 1
  iCounter = cntcreate(2)
  kValue = count(iCounter)
  kWraps = cntcycles(iCounter)
  printks "Value %d, wraps %d\n", 0, kValue, kWraps
  if timeinstk() == 7 then
    turnoff
  endif
endin
</CsInstruments>
<CsScore>
i 1 0 1
e
</CsScore>
</CsoundSynthesizer>
