<!--
id:getcfg
category:Instrument Control:Sensing and Control
-->
# getcfg
Return various configuration settings at init time as a string or a number.

_getcfg_ runs at initialization time only.

## Syntax
=== "Modern"
    ``` csound-orc
    Svalue = getcfg(command)
    ivalue = getcfg(command)
    ```

=== "Classic"
    ``` csound-orc
    Svalue getcfg command
    ivalue getcfg command
    ```

### Initialization

_command_ -- a string selecting the setting to return. String-valued settings require an S output; numeric settings require an i output. The recognized commands are:

* `"input"` -- the input sound file name (`-i`) or input device, or an empty string if there is no input file (S output)
* `"output"` -- the output sound file name (`-o`) or output device, or an empty string if there is no output file (S output)
* `"realtime"` -- 1 if real-time audio input or output is being used, and 0 otherwise (i output)
* `"beatmode"` -- 1 if running in beat mode (`-t` command line option), and 0 otherwise (i output)
* `"os"` -- the host operating system name (S output)
* `"version"` -- the Csound version as a string with the form `<major>.<minor>.<patch>` (S output)
* `"apiversion"` -- the Csound API version as a string with the form `<major>.<minor>` (S output)
* `"outputbuffer"` -- the output buffer size in samples (i output)
* `"inputbuffer"` -- the input buffer size in bytes, equal to the input buffer sample count multiplied by the sample size (i output)

An unknown command, or a command whose result type does not match the output variable type, causes an initialization error.

### Legacy integer options

The original integer-argument form is still supported and always returns a string:

``` csound-orc
Svalue = getcfg(iopt)
Svalue getcfg iopt
```

_iopt_ -- the parameter to be returned, can be one of:

*  1: the maximum length of string variables in characters; this is at least the value of the -+max_str_len command line option - 1.

> :memo: **Note**

> In Csound6 there is no maximum string length so the returned value is meaningless

*  2: the input sound file name (-i), or empty if there is no input file
*  3: the output sound file name (-o), or empty if there is no output file
*  4: return "1" if real time audio input or output is being used, and "0" otherwise
*  5: return "1" if running in beat mode (-t command line option), and "0" otherwise
*  6: the host operating system name
*  7: return "1" if a callback function for the chnrecv and chnsend opcodes has been set, and "0" otherwise (which means these opcodes do nothing)

## Examples

Here is an example of the getcfg opcode. It uses the file [getcfg.csd](../examples/getcfg.csd).

``` csound-csd title="Example of the getcfg opcode." linenums="1"
--8<-- "examples/getcfg.csd"
```

The output should include lines like these (buffer sizes depend on the audio configuration):

```
------------------------------
Input sound file/device : adc
Output sound file/device : dac
Realtime : 1
Beat mode : 0
Host OS : Linux
Csound version : 7.1.0
API version : 7.1
Output buffer size : 2048
Input buffer size : 8192
------------------------------
```

## See also

[Sensing and Control: System](../control/sensing.md)

## Credits

Author: Istvan Varga<br>
2006<br>

New in version 5.02
