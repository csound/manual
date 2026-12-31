<CsoundSynthesizer>
<CsOptions>
; Select audio/midi flags here according to platform
-odac     ;;;realtime audio out
;-iadc    ;;;uncomment -iadc if realtime audio input is needed too
; For Non-realtime ouput leave only the line below:
; -o strlfosc-2.wav -W ;;; for file output any platform
</CsOptions>
<CsInstruments>

sr = 48000
ksmps = 32
nchnls = 2
0dbfs = 1

; Three uncoupled oscillators (K = 0) and two driving sources.
; G routes the sources: source 0 (222 Hz) drives oscillators 0 and 1,
; source 1 (443 Hz) drives oscillator 2. The gains are raised after
; 3 seconds: each oscillator is pulled to the frequency of its source
; and the beating against the sources (right channel) stops.
instr 1
  amp:k[] = fillarray(1, 1, 1)
  freq:k[] = fillarray(220, 223.5, 440)
  lam:k[] = fillarray(50, 50, 50)
  beta:k[] = fillarray(0, 0, 0)
  W:k[][] init 3, 3
  amp0:i[] = fillarray(1, 1, 1)
  phs:i[] = fillarray(0, 2, 4)
  F:a[] init 2
  F[0] = poscil(1, 222)
  F[1] = poscil(1, 443)
  ; G is N x M: row = oscillator, column = source
  G:k[][] init 3, 2
  g:k = linseg(0, 3, 0, 1, 60, p3 - 4, 60)
  G[0][0] = g
  G[1][0] = g
  G[2][1] = g
  re:a[], im:a[] = strlfosc(amp, freq, lam, beta, W, 0, F, G, amp0, phs)
  oscs:a = (re[0] + re[1] + re[2]) / 3
  env:a = linen(1, 0.05, p3, 0.5)
  out(0.2 * oscs * env, 0.1 * (oscs + (F[0] + F[1]) / 2) * env)
endin

</CsInstruments>
<CsScore>
i 1 0 9
e
</CsScore>
</CsoundSynthesizer>
