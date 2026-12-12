# WAV-to-UEF conversion help

This repository contains a working installation of Dominic Ford's Acorn Tape Reader for converting digital cassette recordings into Unified Emulator Format (UEF) tape images for the BBC Micro and Acorn Electron.

## Convert using convert.sh

Install Python and the dependencies required by the [original utility](https://github.com/dcf21/acorn-tape-reader). From the repository root, using Git Bash or another Bash shell:

1. Copy the WAV file into the repository root (for example `aircraftid.wav`).
2. Ensure the `uef/` directory exists.
3. Run the wrapper with the filename without its extension:

```bash
mkdir -p uef
bash convert.sh aircraftid
```

The output is `uef/aircraftid.uef`. Check the conversion messages for errors before using the file. The wrapper expects a root-directory WAV file, not a file in `wav/`.

## Convert using separate WAV and UEF directories

Alternatively, keep the original recordings in `wav/` and invoke Acorn Tape Reader directly:

```bash
python acorn_tape_parse.py --input wav/aircraftid.wav --uef uef/aircraftid.uef
```

This example uses the Aircraft Identifier recording included in the repository. Retain the original recording and avoid overwriting existing output that you wish to keep.

## Recovery and playback

See the [illustrated Word guide](documents/Convert%20tape%20to%20PC%20emulator%20files.docx) and the [Acorn Software Recovery and Preservation guide](https://github.com/bondandpollard/bbc-basic/blob/main/RECOVERY.md) for the complete cassette-to-WAV-to-UEF-to-BASIC procedure.

WAV files can be played from a PC into the cassette input of the original microcomputer. UEF files can be loaded in [Elkulator](https://www.elkulator.acornelectron.co.uk/) or [BeebEm](http://www.mkw.me.uk/beebem/). Compatible BASIC programs can be listed in the emulator and saved as editable `.bas` files.

**NB:** BBC Micro and Electron software is not always cross-compatible. A tape image may contain multiple BASIC or machine-code files. The original WAV and UEF files should be retained for preservation.

## Related conversion utilities

- [acorn-wav-to-basic](https://github.com/bondandpollard/acorn-wav-to-basic) — direct WAV-to-BASIC source conversion for a single complete standard cassette BASIC program. No intermediate UEF or emulator is needed.
- [acorn-uef-to-wav](https://github.com/bondandpollard/acorn-uef-to-wav) — FreeUEF for generating cassette audio from UEF tape images.

## Further development

BeebEm has a tape-recording facility that can save BASIC programs to a UEF image. My earlier attempt to save an amended listing using `SAVE "MYFILE"` after selecting Record did not produce a working UEF. A reliable direct BASIC-to-UEF or BASIC-to-WAV converter is a separate development objective, not a feature of this utility.

The [BBC BASIC archive](https://github.com/bondandpollard/bbc-basic) contains recovered software and links to the modern browser applications. [Stairway to Hell](http://www.stairwaytohell.com/) is an online Acorn software archive.
