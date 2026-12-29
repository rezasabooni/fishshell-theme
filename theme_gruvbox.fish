#!/usr/bin/fish

function theme_gruvbox
    set_theme_base
    set_theme_dark_hardest
    set_theme_palette
    set_theme_ls_colors
    return 0
end

function set_theme_base
    __set_color 1 'cc/24/1d'
    __set_color 2 '98/97/1a'
    __set_color 3 'd7/99/21'
    __set_color 4 '45/85/88'
    __set_color 5 'b1/62/86'
    __set_color 6 '68/9d/6a'
end

function set_theme_dark_hardest
    set -l bg '00/00/00'
    command printf "\033]11;rgb:$bg\007"

    set -l fg 'eb/db/b2'
    command printf "\033]10;rgb:$fg\007"

    __set_color 0 $bg
    __set_color 7 'a8/99/84'
    __set_color 8 '92/83/74'
    __set_color 9 'fb/59/34'
    __set_color 10 'b8/bb/26'
    __set_color 11 'fa/bd/2f'
    __set_color 12 '83/a5/98'
    __set_color 13 'd3/86/9b'
    __set_color 14 '8e/c0/7c'
    __set_color 15 $fg
end

function set_theme_palette
    __set_color 236 '32/30/2f'
    __set_color 234 '1d/20/21'
    __set_color 233 '00/00/00'

    __set_color 235 '28/28/28'
    __set_color 237 '3c/38/36'
    __set_color 239 '50/49/45'
    __set_color 241 '66/5c/54'
    __set_color 243 '7c/6f/64'

    __set_color 244 '92/83/74'
    __set_color 245 '92/83/74'

    __set_color 228 'f2/e5/bc'
    __set_color 230 'f9/f5/d7'

    __set_color 229 'fb/f1/c7'
    __set_color 223 'eb/db/b2'
    __set_color 250 'd5/c4/a1'
    __set_color 248 'bd/ae/93'
    __set_color 246 'a8/99/84'

    __set_color 167 'fb/49/34'
    __set_color 142 'b8/bb/26'
    __set_color 214 'fa/bd/2f'
    __set_color 109 '83/a5/98'
    __set_color 175 'd3/86/9b'
    __set_color 108 '8e/c0/7c'
    __set_color 208 'fe/80/19'

    __set_color 88 '9d/00/06'
    __set_color 100 '79/74/0e'
    __set_color 136 'b5/76/14'
    __set_color 24 '07/66/78'
    __set_color 96 '8f/3f/71'
    __set_color 66 '42/7b/58'
    __set_color 130 'af/3a/03'
end

function __set_color
    command printf "\033]4;$argv[1];rgb:$argv[2]\007"
end

function set_theme_ls_colors
    set -gx LS_COLORS "di=38;5;24;1:ex=38;5;88;1:ln=38;5;175:or=38;5;167:*.tar=38;5;136;1:*.tgz=38;5;136;1:*.arc=38;5;136;1:*.arj=38;5;136;1:*.taz=38;5;136;1:*.lha=38;5;136;1:*.lz4=38;5;136;1:*.lzh=38;5;136;1:*.lzma=38;5;136;1:*.tlz=38;5;136;1:*.txz=38;5;136;1:*.tzo=38;5;136;1:*.t7z=38;5;136;1:*.zip=38;5;136;1:*.z=38;5;136;1:*.dz=38;5;136;1:*.gz=38;5;136;1:*.lrz=38;5;136;1:*.lz=38;5;136;1:*.lzop=38;5;136;1:*.xz=38;5;136;1:*.zst=38;5;136;1:*.zstd=38;5;136;1:*.tzst=38;5;136;1:*.tbz=38;5;136;1:*.bz2=38;5;136;1:*.bz=38;5;136;1:*.tbz=38;5;136;1:*.tbz2=38;5;136;1:*.tar=38;5;136;1:*.deb=38;5;136;1:*.rpm=38;5;136;1:*.jar=38;5;136;1:*.war=38;5;136;1:*.ear=38;5;136;1:*.sar=38;5;136;1:*.rar=38;5;136;1:*.alz=38;5;136;1:*.ace=38;5;136;1:*.zoo=38;5;136;1:*.cpio=38;5;136;1:*.7z=38;5;136;1:*.rz=38;5;136;1:*.cab=38;5;136;1:*.wim=38;5;136;1:*.swm=38;5;136;1:*.dwm=38;5;136;1:*.esd=38;5;136;1:*.jpg=38;5;214:*.jpeg=38;5;214:*.mjpg=38;5;214:*.mjpeg=38;5;214:*.gif=38;5;214:*.bmp=38;5;214:*.pbm=38;5;214:*.pgm=38;5;214:*.ppm=38;5;214:*.tga=38;5;214:*.xbm=38;5;214:*.xpm=38;5;214:*.tif=38;5;214:*.tiff=38;5;214:*.png=38;5;214:*.svg=38;5;214:*.svgz=38;5;214:*.mng=38;5;214:*.pcx=38;5;214:*.mov=38;5;214:*.mpg=38;5;214:*.mpeg=38;5;214:*.m2v=38;5;214:*.mkv=38;5;214:*.webm=38;5;214:*.webp=38;5;214:*.ogm=38;5;214:*.mp4=38;5;214:*.m4v=38;5;214:*.mp4v=38;5;214:*.vob=38;5;214:*.qt=38;5;214:*.nuv=38;5;214:*.wmv=38;5;214:*.asf=38;5;214:*.rm=38;5;214:*.rmvb=38;5;214:*.flc=38;5;214:*.avi=38;5;214:*.fli=38;5;214:*.flv=38;5;214:*.gl=38;5;214:*.dl=38;5;214:*.xcf=38;5;214:*.xwd=38;5;214:*.yuv=38;5;214:*.cgm=38;5;214:*.emf=38;5;214:*.ogv=38;5;214:*.ogx=38;5;214:*.aac=38;5;142:*.au=38;5;142:*.flac=38;5;142:*.m4a=38;5;142:*.mid=38;5;142:*.midi=38;5;142:*.mka=38;5;142:*.mp3=38;5;142:*.mpc=38;5;142:*.ogg=38;5;142:*.ra=38;5;142:*.wav=38;5;142:*.oga=38;5;142:*.opus=38;5;142:*.spx=38;5;142:*.xspf=38;5;142"
end
