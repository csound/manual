<CsoundSynthesizer>
<CsOptions>
; Select audio/midi flags here according to platform
-odac     ;;;realtime audio out
;-iadc    ;;;uncomment -iadc if realtime audio input is needed too
; For Non-realtime ouput leave only the line below:
; -o strlosc-2.wav -W ;;; for file output any platform
</CsOptions>
<CsInstruments>

sr = 48000
ksmps = 32
nchnls = 1
0dbfs = 1

; Four slightly detuned oscillators coupled all-to-all. The coupling
; strength K grows from 0 over the note: the beating chorus collapses
; into a single synchronised tone as the oscillators phase-lock.
instr 1
  N:i = 4
  amp:k[] = fillarray(0.2, 0.2, 0.2, 0.2)
  freq:k[] = fillarray(220, 221.3, 219.1, 222.4)
  lam:k[] = fillarray(50, 50, 50, 50)
  beta:k[] = fillarray(0, 0, 0, 0)
  ; all-to-all weights, the diagonal is ignored
  W:k[][] init N, N
  row:k = 0
  while row < N do
    col:k = 0
    while col < N do
      W[row][col] = (row == col ? 0 : 1)
      col += 1
    od
    row += 1
  od
  ; spread the initial phases: identical oscillators stay identical
  amp0:i[] = fillarray(0.2, 0.2, 0.2, 0.2)
  phs:i[] = fillarray(0, 1.5, 3, 4.5)
  K:k = linseg(0, 2, 0, 6, 10, p3 - 8, 10)
  re:a[], im:a[] = strlosc(amp, freq, lam, beta, W, K, amp0, phs)
  mix:a = 0
  n:k = 0
  while n < N do
    mix += re[n]
    n += 1
  od
  out(mix * linen(1, 0.05, p3, 0.5))
endin

</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
