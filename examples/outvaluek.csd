<CsoundSynthesizer>
<CsOptions>
-n -d
</CsOptions>
<CsInstruments>
sr = 48000
ksmps = 48
0dbfs = 1

instr 1
  kCycle = timeinstk()
  if kCycle == 1 || kCycle == 3 then
    Smessage = sprintfk("Cycle %d", kCycle)
    outvaluek "status", Smessage
    printks "%s\n", 0, Smessage
  endif
endin
</CsInstruments>
<CsScore>
i 1 0 0.005
e
</CsScore>
</CsoundSynthesizer>
