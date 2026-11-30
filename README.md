# bulkmedia-convert
a BASH script that converts audio files, fixes metadata and titles

# The Problem
I find myself grabbing audio files from many different sources all with different naming conventions, formats and systems of organization. I created this simple script to 1. familiarize myself with ffmpeg (audio tool library) and 2. work on a tool I could see myself using day-to-day.

# How it Works
I deviated quite a bit from the original system architecture after realizing the embeding process with MusicBrainz and ollama seemed a little overboard and unneccessary. All it does currently is grab three different file types (.m4a, .flac, .wav -- the most common for music) and converts them to a standard .mp3 format using a public library called ffmpeg.

# Instructions

** please install ffmpeg, the script will not run without it
- windows "winget install ffmpeg"
- macOS (highly recommend to use homebrew) "brew install ffmpeg"

1. clone the repo to a local folder on your computer
2. create a folder titled "pre" or "post" (if you'd like to use a different name please change it in the first line of the script)
3. run the script in your terminal using "bash convert.sh"
4. after converting there will be the option to keep ("k") or rename ("r") your files, if kept the script will end there, if renamed, you can either type in a new title/artist name following the naming conventions or press enter to keep the same one. This process repeats for every song in the folder.
5. the process is over.

# Example Usage

```Stream mapping:
  Stream #0:0 -> #0:0 (flac (native) -> mp3 (libmp3lame))
Output #0, mp3, to 'post/Willy Rodriguez - Spirit Number - 06 My Sunny Waifu.mp3':
  Metadata:
    TIT2            : My Sunny Waifu
    TPE1            : Willy Rodriguez
    TDRC            : 2021
    COMMENT         : Visit https://willyrodriguez.bandcamp.com
    TALB            : Spirit Number
    TRCK            : 6
    TPE2            : Willy Rodriguez
    UNSYNCEDLYRICS  : (Sunny: Why can't I be her!!! Why can't I be cool like Her!!! PLEASE!!!! I WANNA BE HER!!!! I'm going to impulsively get my hair cut like this soon I just know it!!! I JUST KNOW IT!!! IF ONLY.... JUST ONLY!!! I COULD BE HER.... *SCREAM*)
                    : 
                    : WHOOO!!!!
                    : 
                    : OOOOOO's x4
                    : 
                    : she don't wanna do it, just like the movies (EY EY)
                    : want something special, I want some bussy (EY EY)
                    : femboys are crazy, just so amazing (EY EY)
                    : men want attention, I'm gonna give it (EY EY)
                    : 
                    : (AND MAYBE HE'll LOVE ME
                    : AND HUG ME, AND HOLD ME
                    : IF ONLY, IF ONLY
                    : HE WOULD, NOTICE ME) X2
                    : *SCREAM*
                    : 
                    : (Sunny: GRRR NO FREE T SHIRT
                    : Willy: You will regret this one day you'll roll your eyes at me now sunny but Believe me you're not getting my money.
                    : Sunny: NO I TAKE THE ROLLING EYES BACK!!!! I APOLOGIZE
                    : Willy: It's already set in motion.... GET FUCKED FEMBOY!!!
                    : SUNNY: I'M GOING TO DIE AREN'T I
                    : WILLY: ILL FIND YOU, YOU'RE FUCKING DEAD YOU HEAR ME!! DEAD!!! FUCKING DEAD!!!!!!!!!)
                    : 
                    : she's my onlyyy
                    : My one and onlyyy
                    : she's my Buddy
                    : SHE"S MY SUNNY
                    : She's my WAIFFUUUUUUUUUUUU
                    : She's my WAIFFUUUUUUUUUUUU (mark my words mother fucker I'll find you)
                    : She's my WAIFFUUUUUUUUUUUU
                    : She's my WAIFFUUUUUUUUUUUU( Mark my mother fucking words I'll find you)
                    : She's my WAIFFUUUUUUUUUUUU
                    : She's my WAIFFUUUUUUUUUUUU (Mark my mother fucking words I'll Love you)
                    : She's my WAIFFUUUUUUUUUUUU
                    : She's my WAIFFUUUUUUUUUUUU
                    : ( I'm NOT GAY IM NOT GAY I"m SORRY IM SORRY IM SORRY)
                    : (Sunny used to have a femboy account where he used to post pictures of his dick... but he deleted all of the pictures.... so.... I don't.... I don't know what I'm supposed to masturbate to now....)
                    : 
                    : *all the talking bits in this we're taken from Instagram stories Sunny Wrote or conversations I had with him*
    TSSE            : Lavf63.1.102
  Stream #0:0: Audio: mp3, 44100 Hz, stereo, s16p
    Metadata:
      encoder         : Lavc63.1.102 libmp3lame
[out#0/mp3 @ 0xbbac50300] video:0KiB audio:3706KiB subtitle:0KiB other streams:0KiB global headers:0KiB muxing overhead: 0.057596%
size=    3709KiB time=00:02:48.48 bitrate= 180.3kbits/s speed= 194x elapsed=0:00:00.86    
Keep names or rename? (k/r) r

Current: D'Angelo, Slingbaum - Kamikazi (Audio) - D'Angelo (128k)
New name (Title - Artist), or Enter to keep: Kamikazi - D'Angelo
Renamed to: Kamikazi - D'Angelo.mp3

Current: Icky Boys and Yucky Girls
New name (Title - Artist), or Enter to keep: Icky Boys and Yucky Girls - Willy Rodriguez
Renamed to: Icky Boys and Yucky Girls - Willy Rodriguez.mp3

Current: Magdalena Bay - Human Happens (Official Audio) - Magdalena Bay (128k)
New name (Title - Artist), or Enter to keep: Human Happens - Magdalena Bay
Renamed to: Human Happens - Magdalena Bay.mp3

Current: Willy Rodriguez - Spirit Number - 01 Icky Boys and Yucky Girls
New name (Title - Artist), or Enter to keep: 
Kept: Willy Rodriguez - Spirit Number - 01 Icky Boys and Yucky Girls.mp3

Current: Willy Rodriguez - Spirit Number - 02 Spirit Number
New name (Title - Artist), or Enter to keep: 
Kept: Willy Rodriguez - Spirit Number - 02 Spirit Number.mp3

Current: Willy Rodriguez - Spirit Number - 03 Heartbreak and Handjobs
New name (Title - Artist), or Enter to keep: 
Kept: Willy Rodriguez - Spirit Number - 03 Heartbreak and Handjobs.mp3

Current: Willy Rodriguez - Spirit Number - 04 I punched a hole in my wall
New name (Title - Artist), or Enter to keep: 
Kept: Willy Rodriguez - Spirit Number - 04 I punched a hole in my wall.mp3

Current: Willy Rodriguez - Spirit Number - 05 Old Family Buffet
New name (Title - Artist), or Enter to keep: 
Kept: Willy Rodriguez - Spirit Number - 05 Old Family Buffet.mp3

Current: Willy Rodriguez - Spirit Number - 06 My Sunny Waifu
New name (Title - Artist), or Enter to keep: 
Kept: Willy Rodriguez - Spirit Number - 06 My Sunny Waifu.mp3
```
# Milestones and Goals
- [x] create folder structure
- [x] figure out naming structure and logic
- [x] convert files to mp3s
- [x] create renaming structure and formatting
- [x] create video and .README
