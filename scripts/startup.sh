#!/bin/bash

/home/richard/.dotfiles/update_check.sh &

bspc rule -a KeePassXC desktop=Passwords follow=off
bspc rule -a thunderbird desktop=Email follow=off

keepassxc &
thunderbird &

#This sleep is important for ensuring brave is on the 'IUnternet' desktop
sleep 1

bspc desktop 'Internet' -f
brave &



bspc rule -a 'teams-for-linux' desktop=Teams follow=off

bspc rule -a steam desktop=Steam follow=off
#bspc rule -a steam_app_2141910 desktop=Game state=fullscreen follow=no

steamlib=$HOME/.local/share/Steam    # path to your steamlibrary
mygames=$(ls $steamlib/steamapps/appmanifest_*.acf | sed 's/[^0-9]*//g')    # this sed command removes everything but the digits

for game in $mygames; do
    bspc rule -a steam_app_$game desktop=Game state=fullscreen
done

echo "All Done"

#bspc rule -a Gimp desktop='^8' state=floating follow=on
#bspc rule -a Chromium desktop='^2'
#bspc rule -a mplayer2 state=floating
#bspc rule -a Kupfer.py focus=on
#bspc rule -a Screenkey manage=off
