<CsoundSynthesizer>
<CsOptions>
-m0
</CsOptions>
<CsInstruments>

sr     = 44100
ksmps  = 64
nchnls = 2
0dbfs  = 1

instr 1
  sig1:a = diskin2("./beats.wav", 1, 0, 1)
  sig2:a = diskin2("./finneganswake1.flac", 1, 0, 1)
  
  which:a = oscili:a(1, 1/8)
  sig:a = sig1 * cmp(which, ">=", 0) + sig2 * cmp(which, "<", 0)
  
  dbstr0:S = "=================================================="
  maxindex:i = strlen(dbstr0) - 1
  
  vu:k = vudb(sig, 0.001, 0.4)
  vumax:k = lagud(vu, 0.05, 20)
  prints("\n")
  if metro(120) == 1 then
    n:k = int(linlin(vu, 0, 1, -80, 0)^3 * maxindex)
    dbstr:S = strsubk(dbstr0, 0, n)
    printsk("\r%03d dB [%s                        ", vumax, dbstr)
  endif
  
  outall(sig)
endin

schedule(1, 0, -1)
</CsInstruments>
</CsoundSynthesizer>

<bsbPanel units="pt">
 <label/>
 <objectName/>
 <x>100</x>
 <y>100</y>
 <width>320</width>
 <height>240</height>
 <visible>true</visible>
 <uuid/>
 <bgcolor mode="background">#353535</bgcolor>
 <foreground>#f0f0f0</foreground>
 <zoom>100</zoom>
</bsbPanel>
