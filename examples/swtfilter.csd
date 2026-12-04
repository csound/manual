<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>

sr = 44100
ksmps = 32
nchnls = 1
0dbfs = 1

instr 1
  iN = 512
  iFamily = 1
  iOrder = 4
  iLevels = 4

  aInput = 0.2 * oscili(1, 220) + 0.05 * oscili(1, 1800)
  wIn:swt swtanal aInput, iN, iN, iFamily, iOrder, iLevels, 0, 0, 1

  aMode = 2
  aBand = iLevels * phasor(0.25)
  aSlope = 8
  wFiltered:swt swtfilter wIn, aMode, aBand, aSlope

  aOut = swtsynth(wFiltered)
  out aOut
endin

</CsInstruments>
<CsScore>
i 1 0 8
e
</CsScore>
</CsoundSynthesizer>
