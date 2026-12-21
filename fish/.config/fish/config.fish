if status is-interactive
# Commands to run in interactive sessions can go here
end

alias ls="eza -l --icons --group-directories-first"
alias ll="eza -al --icons --group-directories-first"
alias tree="eza -T --icons --group-directories-first"
alias grep="grep -i --color=always"
alias mv="mv -i"
alias vi="nvim"
 #alias vi="emacsclient -a '' -t"
alias ssh="kitty +kitten ssh"
alias icat="kitty +kitten icat"
alias flaccleanup='metaflac --remove-tag="ALBUM ARTIST" --remove-tag="ALBUM_ARTIST" --remove-tag="ALBUM_ARTISTS" --remove-tag="ALBUMARTISTS" --remove-tag="ARTISTS" --remove-tag="MUSICBRAINZ_ALBUMCOMMENT" --remove-tag="YEAR" --remove-tag="TRACK" --remove-tag="ORIGINALDATE" --remove-tag="DATE"'
alias aria2='aria2c -x 16 -s 1000 -j 1000'

set -U fish_greeting
set --global fish_key_bindings fish_default_key_bindings

#function fish_user_key_bindings
#  fzf_key_bindings
#end

set -gx EDITOR "nvim"
set -gx VISUAL "nvim"

fish_add_path ~/.local/bin
fish_add_path ~/.cargo/bin

#set -g fish_prompt
#function fish_prompt
#    echo (set_color 87d7af)(date +%H:%M:%S) (set_color 87d7ff)(prompt_pwd) (set_color ffafff)(fish_git_prompt) (set_color ffafff)'→ '
#end


function backward-kill-to-quote
    set -l cmd (commandline)
    set -l pos (commandline -C)
    set -l before (string sub -l $pos -- "$cmd")
    
    # Match everything up to the last single or double quote before the cursor
    if string match -qr '^(.*["\'])([^"\']*)$' -- "$before"
        set -l kept (string replace -r '^(.*["\'])([^"\']*)$' '$1' -- "$before")
        set -l after (string sub -s (math $pos + 1) -- "$cmd")
        commandline -r "$kept$after"
        commandline -C (string length -- "$kept")
    end
end

# Bind to Alt + q (or any shortcut you prefer)
bind alt-q backward-kill-to-quote
