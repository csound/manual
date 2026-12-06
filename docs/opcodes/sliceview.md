<!--
id:sliceview
category:Array Opcodes
-->
# sliceview
Create a shared, non-copying view into a range of another array.

_sliceview_ returns a one-dimensional array that refers directly to a contiguous
range of elements in another array. Unlike [slicearray](slicearray.md), it does
not copy the elements: reads and writes through the view act on the source
array, and moving the view to a new range costs constant time.

This makes it well suited to a sliding window over a large array: the window can
be repositioned on every control cycle without copying its contents.

## Syntax

=== "Modern"
    ``` csound-orc
    iarray[] = sliceview(iinarray[], istart [, iend])
    karray[] = sliceview(kinarray[], kstart [, kend])
    aarray[] = sliceview(ainarray[], kstart [, kend])
    Sarray[] = sliceview(Sinarray[], kstart [, kend])
    ```

=== "Classic"
    ``` csound-orc
    iarray[] sliceview iinarray[], istart [, iend]
    karray[] sliceview kinarray[], kstart [, kend]
    aarray[] sliceview ainarray[], kstart [, kend]
    Sarray[] sliceview Sinarray[], kstart [, kend]
    ```

For `k[]`, `a[]` and `S[]` outputs, _start_ and _end_ may be given at either
i-rate or k-rate. An i-rate pair is read once at initialization; a k-rate pair
re-slices the view on every control cycle. For `i[]` outputs the bounds are
i-rate. Complex arrays use the same form, for example
`kOut:Complex[] = sliceview(kIn:Complex[], kstart, kend)`.

### Initialization

_start_ -- index of the first element of the view.

_end_ -- index of the last element of the view, **inclusive**. A negative value
counts from the end: `-1` (the default when omitted) means the last element. If
_end_ is before _start_, the view has zero elements.

The source must be a one-dimensional array. Views of user-defined struct element
arrays are not (yet) supported.

## Performance

A view is an ordinary array variable that points into the source's storage. It
is one-dimensional, its capacity is its own length, and it cannot grow

``` csound-orc
kSource[] = [10, 20, 30, 40]
kWindow[] sliceview kSource, 1, 2
kWindow[0] = 99          ; kSource[1] is now 99
```

The view keeps the source buffer alive: freeing the source while views exist
does not free the shared storage, and the last view releases it.

While an array is the source of live views it cannot be grown, reinitialized, reshaped, or
otherwise replaced in a way that moves or rewrites its storage. The request
fails instead of silently detaching the views.

A **whole-array assignment** to a view variable rebinds it to the new source and
shares that storage:

``` csound-orc
kOther[] = [7, 8]
kWindow = kOther         ; kWindow now aliases kOther
kWindow[0] = 5           ; kOther[0] is now 5
```

Assigning to a variable that is not a view still copies independently. After a
view has been rebound, the `sliceview` opcode that created it stops updating it,
so the reassigned variable keeps working.

A new-style pass-by-reference UDO that receives an array can also receive a view,
it gets a reference of the view, so any change to the values within the UDO
not only change the view but the source itself. Classic `xin`/`xout` UDOs receive 
an independent copy. Audio arrays keep the usual rate-conversion copy rules.

Instruments that share a view or its source are ordered by the scheduler; they
do not run in parallel on the same storage.

## Benchmark

The example below re-slices a sliding window across a large array and processes
each window with [sumarray](sumarray.md). It compares the shared view with
[slicearray](slicearray.md), which copies every window into owned storage. The
reported times are the best of three runs, measured with [rtclock](rtclock.md).

A representative run:

``` text
Benchmark: 512 windows of 1024 elements, best of 3
  sliceview   0.605 ms  (0.0012 ms/window)
  slicearray  6.364 ms  (0.0124 ms/window)
  copy/view ratio: 10.5x
  checksum: 824632147968.0
```

The copy/view ratio is `slicearray time / sliceview time`, so a value above 1
means the shared view is faster. The gain grows with the window size and the
number of windows, because the view cost does not depend on the window length.
Absolute times and the ratio depend on the host, cache state and system load.
`rtclock` is coarse on Windows, so the printed times may be zero there.

## Examples

Here is an example of the sliceview opcode. It uses the file
[sliceview.csd](../examples/sliceview.csd).

``` csound-csd title="Example of the sliceview opcode." linenums="1"
--8<-- "examples/sliceview.csd"
```

## See also

[slicearray](slicearray.md) copies a range of an array.

[getrow](getrow.md) and [getcol](getcol.md) copy a row or column of a
two-dimensional array.

[reshapearray](reshapearray.md) changes the dimensions of an array.

[Array opcodes](../math/array.md)

## Credits

Author: Eduardo Moguillansky<br>
2026<br>

New in Csound version 7.1
