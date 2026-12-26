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

  aCar = 0.2 * oscili(1, 220)
  aMod = 0.05 * oscili(1, 55) + 0.02 * oscili(1, 330)
  wCar:swt swtanal aCar, iN, iN, iFamily, iOrder, iLevels, 0, 0, 1
  wMod:swt swtanal aMod, iN, iN, iFamily, iOrder, iLevels, 0, 0, 1

  wVoc:swt swtvoc wCar, wMod, 1, 0.8, 1, 8, 0.15
  aOut = swtsynth(wVoc)
  out aOut
endin

</CsInstruments>
<CsScore>
i 1 0 8
e
</CsScore>
</CsoundSynthesizer>
