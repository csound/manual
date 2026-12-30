# User Defined Opcodes (UDO)

User Defined Opcodes are functions written in Csound code. They are located in the global space of the orchestra code, or loaded in a text file via [#include](../opcodes/include.md).

The definition of a User Defined Opcode starts with the keyword [opcode](../opcodes/opcode.md) and ends with the keyword [endop](../opcodes/endop.md). The syntax and implementation of UDOs has changed in Csound 7; so there are two different syntax conventions which can be used.

For a complete example that reads typed data and schedules notes, see the [JSON score loader UDO](../opcodes/jsonunmarshalfile.md#read-a-score-with-a-udo).

## Old style UDO definition

The implementation is described in detail in the manual page for [opcode](../opcodes/opcode.md).

## New style UDO definition

User Defined Opcodes now follow the syntax `opcode name(inargs):(outargs)`.


``` csound-orc
opcode myop(inval:i):(i)
  xout(inval+1)
endop

opcode empty():void
  puts("empty!", 1)
endop

instr 1
  print(myop(17))
  empty()
endin
schedule(1, 0, 0)
```

<span style="color:red">Give example for pass-by-reference as difference to old style UDOs.</span>

## Array inputs and outputs

Use one pair of brackets after the element type in a UDO signature. For example, `i[]` accepts an array of i-rate numbers with any number of dimensions. Each array counts as one argument. This applies to both classic and modern UDOs.

You can write `i[][]` to show that you expect a matrix. Csound still accepts a vector. If the code needs a matrix, check the **rank** (number of dimensions) with [lenarray](../opcodes/lenarray.md) before using two indices.

### Calling a UDO before its definition

Use `declare` to give Csound the signature before the first call. The declaration and definition must agree on the number, order and types of the inputs and outputs. The number of bracket pairs can differ on either side.

``` csound-orc
declare ColumnCount(x:i[]):i

instr 1
  matrix:i[][] init 2, 3
  vector:i[] init 6
  prints "Matrix %d, vector %d\n", ColumnCount(matrix), ColumnCount(vector)
endin

opcode ColumnCount(x:i[][]):i
  columns:i init 0
  if lenarray(x, 0) == 2 then
    columns = lenarray(x, 2)
  endif
  xout columns
endop

schedule(1, 0, 0.01)
```

This prints `Matrix 3, vector 0`. Both arrays hold six numbers. Only the matrix has a second dimension. The UDO returns zero for any other rank.

### Overloading

Csound ignores rank when choosing an overload. If the only difference between two overloads is `i[]` versus `k[]`, an i-rate array selects `i[]` even if you wrote `i[][]` for the variable.

Two declarations or two definitions of the same UDO cannot differ only in the rank of an input or output. To handle vectors and matrices differently, use separate names or check the rank inside one UDO.
