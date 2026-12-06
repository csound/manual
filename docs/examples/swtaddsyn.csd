<CsoundSynthesizer>
<CsOptions>
; Select audio/midi flags here according to platform
; Audio out   Audio in
-odac    ;;;RT audio I/O
; For non-realtime output leave only the line below:
; -o swtaddsyn.wav -W ;;; for file output any platform
</CsOptions>
<CsInstruments>

sr = 44100
ksmps = 32
nchnls = 1
0dbfs = 1

instr 1
  iN = 512
  iH = 512
  iFamily = 1          ; Daubechies
  iOrder = 4
  iLevels = 4
  iBoundary = 0        ; periodic
  iWindow = 0          ; no window
  iOla = 1             ; direct reconstruction

  kratio  linseg 1, 1, 1, 2, 2
  kstretch = 1.02
  kshift = 0
  kthresh = 0.001
  kslew = 0.3

  aInput = 0.2 * oscili(1, 440)
  wIn:swt swtanal aInput, iN, iH, iFamily, iOrder, iLevels, iBoundary, iWindow, iOla
  aOut swtaddsyn wIn, kratio, kstretch, kshift, kthresh, kslew
  out aOut
endin

</CsInstruments>
<CsScore>
i 1 0 3
e
</CsScore>
</CsoundSynthesizer>
