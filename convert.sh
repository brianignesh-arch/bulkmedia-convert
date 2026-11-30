in_dir=pre
out_dir=post

# certain extension case matches
shopt -s nocasematch

# for each song in the folder
for f in "$in_dir"/*; do
  case "$f" in
    # case switch selecting certain files
    *.wav|*.flac|*.m4a)
      # stripping and getting the filenames
      base="$(basename "${f%.*}")"

      # conversion logic using ffmpeg
      ffmpeg -nostdin -n -i "$f" -vn -codec:a libmp3lame -q:a 2 "$out_dir/$base.mp3"
      ;;
    *.mp3)
      # if mp3 it copies
      cp "$f" "$out_dir/"
      ;;
  esac
done

while true; do
  # rename logic
  printf 'Keep names or rename? (k/r) '

  # reads the user's choice
  read -r choice || { echo; exit 1; }  
  case "$choice" in
    k|K) echo "Keeping names."; break ;;
    r|R) choice=r; break ;;
    *)   echo "Please type k or r." ;;
  esac
done
 
# if choice r --> if not the script ends
if [[ $choice == r ]]; then
  # grabs every song in the output directory and runs a nested loop in it
  songs=("$out_dir"/*.mp3)   
  for song in "${songs[@]}"; do
    old="$(basename "${song%.*}")"

    # inner loop for the actual keep logic
    while true; do
      printf '\nCurrent: %s\nNew name (Title - Artist), or Enter to keep: ' "$old"
      read -r new || { echo; exit 1; }
      new="${new%.mp3}"              
      target="$out_dir/$new.mp3"

      # if equal to the old name or just enter is pressed it keeps the old name
      if [[ -z $new || $new == "$old" ]]; then
        echo "Kept: $old.mp3"
        break
      fi

      # an illegal character "/" it tries again in the same loop
      if [[ $new == */* ]]; then
        echo "Names can't contain '/'. Try again."
        continue
      fi

      # tries again if repeating another song's name also checking capitalization
      if [[ -e $target && ! $target -ef $song ]]; then
        echo "Warning: \"$new.mp3\" already exists. Pick a different name."
        continue
      fi

      # makes sure the format is standardized with the central dash
      if [[ $new != ?*" - "?* ]]; then
        echo "Use the format Title - Artist (e.g. Thriller - Michael Jackson). Try again."
        continue
      fi
 
      # renames the file
      mv -- "$song" "$target"
      echo "Renamed to: $new.mp3"
      break
    done
  done
fi
