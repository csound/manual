<CsoundSynthesizer>
<CsOptions>
-n -d -m0
</CsOptions>
<CsInstruments>
sr     = 48000
ksmps  = 64
nchnls = 1
0dbfs  = 1

; A sliceview is a window into another array. It does not copy: reads and
; writes through the view act on the source array. Moving the window is O(1).
instr 1
  ; --- a view shares its source ---------------------------------------
  iSource[] = [10, 20, 30, 40, 50, 60]
  iView[] sliceview iSource, 2, 4          ; indices 2, 3 and 4
  prints("view of iSource[2..4]:   %g %g %g\n", iView[0], iView[1], iView[2])

  iView[1] = 99                            ; write through the view
  prints("after iView[1] = 99:      %g %g %g\n",
          iSource[2], iSource[3], iSource[4])

  iSource[2] = 77                          ; write through the owner
  prints("after iSource[2] = 77:    %g\n", iView[0])

  ; --- whole-array assignment rebinds a view to the new source ---------
  iOther[] = [7, 8]
  iView = iOther                           ; iView now aliases iOther
  iView[0] = 5
  prints("after rebinding iOther[0]: %g\n", iOther[0])

  ; --- a k-rate sliding window -----------------------------------------
  ; The view is re-sliced every k-cycle, without copying the source.
  kSource:k[] = [0 ... 1000]
  windowLen:i = 32
  kStart init 0
  kCycle = eventcycles()
  if kCycle > 0 && kCycle <= 8 then
    kStart = kCycle * 32
  endif
  kWindow[] sliceview kSource, kStart, kStart + windowLen - 1
  if kCycle <= 8 then
    println("k-cycle %d: window [%d..%d] first=%g last=%g\n",
            kCycle, kStart, kStart + windowLen)
    printarray(kWindow)
  else
    turnoff
  endif
endin

; --- small benchmark: view versus copy, best of 3 ----------------------
instr Benchmark
  iN = 524288                              ; source elements
  iW = 1024                                ; window elements
  iReps = 3

  iBig[] = genarray(0, iN - 1)
  iView[] init iW
  iCopy[] init iW
  iSum init 0
  iChecksum init 0

  ; warm up both paths
  iView sliceview iBig, 0, iW - 1
  iSum sumarray iView
  iCopy slicearray iBig, 0, iW - 1
  iSum sumarray iCopy

  iViewBest init 1e9
  iCopyBest init 1e9
  iWindows init 0

  iRep init 0
  while iRep < iReps do
    ; --- shared view: re-slice and sum each window ---
    iStart init 0
    iEnd init iW - 1
    iCount init 0
    iT0 rtclock
    while iEnd < iN do
      iView sliceview iBig, iStart, iEnd
      iSum sumarray iView
      iChecksum += iSum
      iStart += iW
      iEnd += iW
      iCount += 1
    od
    iT1 rtclock
    iViewBest = (iT1 - iT0 < iViewBest) ? iT1 - iT0 : iViewBest
    iWindows = iCount

    ; --- slicearray: copy each window into owned storage, then sum ---
    iStart = 0
    iEnd = iW - 1
    iT0 rtclock
    while iEnd < iN do
      iCopy slicearray iBig, iStart, iEnd
      iSum sumarray iCopy
      iChecksum += iSum
      iStart += iW
      iEnd += iW
    od
    iT1 rtclock
    iCopyBest = (iT1 - iT0 < iCopyBest) ? iT1 - iT0 : iCopyBest
    iRep += 1
  od

  prints("Benchmark: %d windows of %d elements, best of %d\n",
         iWindows, iW, iReps)
  prints("  sliceview   %.3f ms  (%.4f ms/window)\n",
         1000 * iViewBest, 1000 * iViewBest / iWindows)
  prints("  slicearray  %.3f ms  (%.4f ms/window)\n",
         1000 * iCopyBest, 1000 * iCopyBest / iWindows)
  if iViewBest > 0 && iCopyBest > 0 then
    prints("  copy/view ratio: %.1fx\n", iCopyBest / iViewBest)
  endif
  prints("  checksum: %.1f\n", iChecksum)
endin

</CsInstruments>
<CsScore>
i 1 0 0.5
i "Benchmark" 0.05 0.01
e
</CsScore>
</CsoundSynthesizer>
