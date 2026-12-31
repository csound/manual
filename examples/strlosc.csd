<CsoundSynthesizer>
<CsOptions>
; Select audio/midi flags here according to platform
-odac     ;;;realtime audio out
;-iadc    ;;;uncomment -iadc if realtime audio input is needed too
; For Non-realtime ouput leave only the line below:
; -o strlosc.wav -W ;;; for file output any platform
</CsOptions>
<CsInstruments>

sr = 48000
ksmps = 32
nchnls = 2
0dbfs = 1

; Each note starts from a small radius (amp0 = 0.01) and is pulled
; onto the limit cycle at a rate set by lambda (p5). Away from the
; limit cycle beta (p6) bends the pitch, so the attack glides into
; the steady-state frequency (p4).
instr 1
  freq:i = p4
  lam:i = p5
  beta:i = p6
  re:a, im:a = strlosc(0.3, freq, lam, beta, 0.01, 0)
  env:a = linen(1, 0.01, p3, 0.3)
  ; the two outputs are in quadrature
  out(re * env, im * env)
endin

</CsInstruments>
<CsScore>
;      freq  lambda  beta
i 1 0   2    220     5       0     ; slow attack, no pitch bend
i 1 2.5 2    220     30      0     ; faster attack
i 1 5   2    220     8       20000 ; attack glides down into 220 Hz
i 1 7.5 2    220     8      -20000 ; attack glides up into 220 Hz
e
</CsScore>
</CsoundSynthesizer>
