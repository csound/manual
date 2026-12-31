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
  aInput = 0.2 * oscili(1, 220)
  wIn:swt swtanal aInput, 512, 128, 1, 4, 4, 0, 1, 2

  ; tanh saturation with drive 2 and output gain 0.8
  wSat:swt = swtamp(wIn, 0.8, 1, 2)

  ; the multiplication operator applies linear gain
  wGain:swt = wSat * 0.5

  aOut = swtsynth(wGain)
  out aOut
endin

</CsInstruments>
<CsScore>
i 1 0 3
e
</CsScore>
</CsoundSynthesizer>
