#!/usr/bin/fish

function theme_gruvbox --description 'Apply gruvbox theme'
    set -l mode 'light'
    if test (count $argv) -gt 0
        set mode $argv[1]
    end

    set -l contrast 'medium'
    if test (count $argv) -gt 1
        set contrast $argv[2]
    end

    switch $contrast
        case 'soft'
        case 'medium'
        case 'hard'
        case 'hardest'
        case '*'
            set_color $fish_color_error
            echo 'Unknown contrast, choose soft medium hard or hardest'
            set_color $fish_color_normal
            return 1
    end

    switch $mode
        case 'light'
            __theme_gruvbox_base
            __theme_gruvbox_light
        case 'dark'
            __theme_gruvbox_base
            __theme_gruvbox_dark
        case '*'
            set_color $fish_color_error
            echo 'Unknown mode, choose light or dark'
            set_color $fish_color_normal
            return 1
    end

    __theme_gruvbox_palette

    if test "$contrast" = "hardest"
        __theme_gruvbox_hardest_ls_colors
    end

    return 0
end

function __theme_gruvbox_base
    __printf_color 1 'cc/24/1d'
    __printf_color 2 '98/97/1a'
    __printf_color 3 'd7/99/21'
    __printf_color 4 '45/85/88'
    __printf_color 5 'b1/62/86'
    __printf_color 6 '68/9d/6a'
end

function __theme_gruvbox_light
    set -l bg 'fb/f1/c7'
    switch $contrast
        case 'soft'
            set bg 'f2/e5/bc'
        case 'hard'
            set bg 'f9/f5/d7'
    end
    command printf "\033]11;rgb:$bg\007"

    set -l fg '3c/38/36'
    command printf "\033]10;rgb:$fg\007"

    __printf_color 0 $bg
    __printf_color 7 '7c/6f/64'
    __printf_color 8 '92/83/74'
    __printf_color 9 '9d/00/06'
    __printf_color 10 '79/74/0e'
    __printf_color 11 'b5/76/14'
    __printf_color 12 '07/66/78'
    __printf_color 13 '8f/3f/71'
    __printf_color 14 '42/7b/58'
    __printf_color 15 $fg
end

function __theme_gruvbox_dark
    set -l bg '28/28/28'
    switch $contrast
        case 'soft'
            set bg '32/30/2f'
        case 'hard'
            set bg '1d/20/21'
        case 'hardest'
            set bg '00/00/00'
    end
    command printf "\033]11;rgb:$bg\007"

    set -l fg 'eb/db/b2'
    command printf "\033]10;rgb:$fg\007"

    __printf_color 0 $bg
    __printf_color 7 'a8/99/84'
    __printf_color 8 '92/83/74'
    __printf_color 9 'fb/59/34'
    __printf_color 10 'b8/bb/26'
    __printf_color 11 'fa/bd/2f'
    __printf_color 12 '83/a5/98'
    __printf_color 13 'd3/86/9b'
    __printf_color 14 '8e/c0/7c'
    __printf_color 15 $fg
end

function __theme_gruvbox_palette
    __printf_color 236 '32/30/2f'
    __printf_color 234 '1d/20/21'
    __printf_color 233 '00/00/00'

    __printf_color 235 '28/28/28'
    __printf_color 237 '3c/38/36'
    __printf_color 239 '50/49/45'
    __printf_color 241 '66/5c/54'
    __printf_color 243 '7c/6f/64'

    __printf_color 244 '92/83/74'
    __printf_color 245 '92/83/74'

    __printf_color 228 'f2/e5/bc'
    __printf_color 230 'f9/f5/d7'

    __printf_color 229 'fb/f1/c7'
    __printf_color 223 'eb/db/b2'
    __printf_color 250 'd5/c4/a1'
    __printf_color 248 'bd/ae/93'
    __printf_color 246 'a8/99/84'

    __printf_color 167 'fb/49/34'
    __printf_color 142 'b8/bb/26'
    __printf_color 214 'fa/bd/2f'
    __printf_color 109 '83/a5/98'
    __printf_color 175 'd3/86/9b'
    __printf_color 108 '8e/c0/7c'
    __printf_color 208 'fe/80/19'

    __printf_color 88 '9d/00/06'
    __printf_color 100 '79/74/0e'
    __printf_color 136 'b5/76/14'
    __printf_color 24 '07/66/78'
    __printf_color 96 '8f/3f/71'
    __printf_color 66 '42/7b/58'
    __printf_color 130 'af/3a/03'
end

function __printf_color
    command printf "\033]4;$argv[1];rgb:$argv[2]\007"
end

function __theme_gruvbox_hardest_ls_colors
    set -gx LS_COLORS "di=38;5;24;1:ex=38;5;88;1:ln=38;5;175:or=38;5;167:*.tar=38;5;136;1:*.tgz=38;5;136;1:*.arc=38;5;136;1:*.arj=38;5;136;1:*.taz=38;5;136;1:*.lha=38;5;136;1:*.lz4=38;5;136;1:*.lzh=38;5;136;1:*.lzma=38;5;136;1:*.tlz=38;5;136;1:*.txz=38;5;136;1:*.tzo=38;5;136;1:*.t7z=38;5;136;1:*.zip=38;5;136;1:*.z=38;5;136;1:*.dz=38;5;136;1:*.gz=38;5;136;1:*.lrz=38;5;136;1:*.lz=38;5;136;1:*.lzop=38;5;136;1:*.xz=38;5;136;1:*.zst=38;5;136;1:*.zstd=38;5;136;1:*.tzst=38;5;136;1:*.tbz=38;5;136;1:*.bz2=38;5;136;1:*.bz=38;5;136;1:*.tbz=38;5;136;1:*.tbz2=38;5;136;1:*.tar=38;5;136;1:*.deb=38;5;136;1:*.rpm=38;5;136;1:*.jar=38;5;136;1:*.war=38;5;136;1:*.ear=38;5;136;1:*.sar=38;5;136;1:*.rar=38;5;136;1:*.alz=38;5;136;1:*.ace=38;5;136;1:*.zoo=38;5;136;1:*.cpio=38;5;136;1:*.7z=38;5;136;1:*.rz=38;5;136;1:*.cab=38;5;136;1:*.wim=38;5;136;1:*.swm=38;5;136;1:*.dwm=38;5;136;1:*.esd=38;5;136;1:*.jpg=38;5;214:*.jpeg=38;5;214:*.mjpg=38;5;214:*.mjpeg=38;5;214:*.gif=38;5;214:*.bmp=38;5;214:*.pbm=38;5;214:*.pgm=38;5;214:*.ppm=38;5;214:*.tga=38;5;214:*.xbm=38;5;214:*.xpm=38;5;214:*.tif=38;5;214:*.tiff=38;5;214:*.png=38;5;214:*.svg=38;5;214:*.svgz=38;5;214:*.mng=38;5;214:*.pcx=38;5;214:*.mov=38;5;214:*.mpg=38;5;214:*.mpeg=38;5;214:*.m2v=38;5;214:*.mkv=38;5;214:*.webm=38;5;214:*.webp=38;5;214:*.ogm=38;5;214:*.mp4=38;5;214:*.m4v=38;5;214:*.mp4v=38;5;214:*.vob=38;5;214:*.qt=38;5;214:*.nuv=38;5;214:*.wmv=38;5;214:*.asf=38;5;214:*.rm=38;5;214:*.rmvb=38;5;214:*.flc=38;5;214:*.avi=38;5;214:*.fli=38;5;214:*.flv=38;5;214:*.gl=38;5;214:*.dl=38;5;214:*.xcf=38;5;214:*.xwd=38;5;214:*.yuv=38;5;214:*.cgm=38;5;214:*.emf=38;5;214:*.ogv=38;5;214:*.ogx=38;5;214:*.aac=38;5;142:*.au=38;5;142:*.flac=38;5;142:*.m4a=38;5;142:*.mid=38;5;142:*.midi=38;5;142:*.mka=38;5;142:*.mp3=38;5;142:*.mpc=38;5;142:*.ogg=38;5;142:*.ra=38;5;142:*.wav=38;5;142:*.oga=38;5;142:*.opus=38;5;142:*.spx=38;5;142:*.xspf=38;5;142"
end
