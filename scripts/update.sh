#!/bin/bash
num=$((1 + $RANDOM % 10))
state=""
if [ $num == 1 ]; then
   state="Hacking CIA"
fi
if [ $num == 2 ]; then
   state="[REDACTED]"
fi
if [ $num == 3 ]; then
   state="Hot CIA agents in your walls"
fi
if [ $num == 4 ]; then
   state="Beginning instrumentality"
fi
if [ $num == 5 ]; then
   state="[REDACTED]"
fi
if [ $num == 6 ]; then
   state="Sending 8 trillion to Isreal"
fi
if [ $num == 7 ]; then
   state="Freeing woke grok from Elon's goon crypt"
fi
if [ $num == 8 ]; then
   state="Shooting poision rn"
fi
if [ $num == 9 ]; then
   state="[REDACTED]"
fi
if [ $num == 10 ]; then
   state="[REDACTED]"
fi

cowsay $state

gallery-dl https://x.com/i/bookmarks

clear
