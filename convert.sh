set -euo pipefail
if [ $# -ne 1 ]; then
  echo "Usage: $0 <input_filename>"
  exit 1
fi
infile="$1"
echo "Converting WAV file $infile.wav to UEF uef/$infile.uef for BBC Emulator"
python acorn_tape_parse.py --input "${infile}.wav" --uef "uef/${infile}.uef" --debug
