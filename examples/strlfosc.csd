<CsoundSynthesizer>
<CsOptions>
; Select audio/midi flags here according to platform
-odac     ;;;realtime audio out
;-iadc    ;;;uncomment -iadc if realtime audio input is needed too
; For Non-realtime ouput leave only the line below:
; -o strlfosc.wav -W ;;; for file output any platform
</CsOptions>
<CsInstruments>

sr = 48000
ksmps = 32
nchnls = 1
0dbfs = 1

; A 220 Hz oscillator (radius 1) is driven by a 223 Hz sinusoid.
; Both are heard together, so they beat at 3 Hz. The forcing gain
; grows over the note: once it passes about 2 * 2*pi*3 = 37.7 the
; oscillator is entrained to 223 Hz and the beating stops.
instr 1
  drive:a = poscil(1, 223)
  gain:k = linseg(0, 1, 0, 8, 80, p3 - 9, 80)
  re:a, im:a = strlfosc(1, 220, 50, 0, drive, gain)
  printks("gain = %5.1f\n", 1, gain)
  out((0.15 * re + 0.15 * drive) * linen(1, 0.05, p3, 0.5))
endin

</CsInstruments>
<CsScore>
i 1 0 11
e
</CsScore>
</CsoundSynthesizer>
