<CsoundSynthesizer>
<CsOptions>
-n -d
</CsOptions>
<CsInstruments>
sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  iStart = rtclock:i()
  kNow = rtclock:k()
  kElapsed = kNow - iStart
  kEvent = eventtime()
  printks "Event %.3f s, real time %.6f s\n", 0.25, kEvent, kElapsed
endin
</CsInstruments>
<CsScore>
i 1 0 1
e
</CsScore>
</CsoundSynthesizer>