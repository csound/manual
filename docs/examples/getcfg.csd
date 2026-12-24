<CsoundSynthesizer>
<CsOptions>
; Select audio/midi flags here according to platform
-odac     ;;;realtime audio out
-iadc     ;;;realtime audio input
</CsOptions>
<CsInstruments>

sr = 44100
ksmps = 32
nchnls = 2
0dbfs  = 1

instr 1

Sinput = getcfg("input")
Soutput = getcfg("output")
irealtime = getcfg("realtime")
ibeatmode = getcfg("beatmode")
Sos = getcfg("os")
Sversion = getcfg("version")
Sapiversion = getcfg("apiversion")
ioutputbuffer = getcfg("outputbuffer")
iinputbuffer = getcfg("inputbuffer")

prints("------------------------------\n")
prints("Input sound file/device : %s\n", Sinput)
prints("Output sound file/device : %s\n", Soutput)
prints("Realtime : %d\n", irealtime)
prints("Beat mode : %d\n", ibeatmode)
prints("Host OS : %s\n", Sos)
prints("Csound version : %s\n", Sversion)
prints("API version : %s\n", Sapiversion)
prints("Output buffer size : %d\n", ioutputbuffer)
prints("Input buffer size : %d\n", iinputbuffer)
prints("------------------------------\n")

endin

</CsInstruments>
<CsScore>
i 1 0 0
e
</CsScore>
</CsoundSynthesizer>
