in_dir=pre
out_dir=post

shopt -s nocasematch

for f in "$in_dir"/*; do
  case "$f" in
    *.wav|*.flac|*.m4a)
      base="$(basename "${f%.*}")"
      ffmpeg -nostdin -n -i "$f" -vn -codec:a libmp3lame -q:a 2 "$out_dir/$base.mp3"
      ;;
    *.mp3)
      cp "$f" "$out_dir/"
      ;;
  esac
done
