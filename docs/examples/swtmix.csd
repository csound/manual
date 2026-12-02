<CsoundSynthesizer>
<CsOptions>
-n -d -m0
</CsOptions>
<CsInstruments>
sr = 44100
ksmps = 32
nchnls = 1
0dbfs = 1
instr 1
  a1 = 0.2 * oscili(1, 440)
  a2 = 0.1 * oscili(1, 660)
  w1:swt swtanal a1, 512, 128, 1, 4, 4, 0, 1, 2
  w2:swt swtanal a2, 512, 128, 1, 4, 4, 0, 1, 2
  kbal = 0.25
  wmix:swt = swtmix(w1, w2, kbal)
  aOut = swtsynth(wmix)
  out aOut
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
e
</CsScore>
</CsoundSynthesizer>
