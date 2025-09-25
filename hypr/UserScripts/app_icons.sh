#!/usr/bin/env bash

# Iconlar
file_icon=""
text_icon=""
browser_icon="🦊 "
terminal_icon=""

# JSON çıktısı, tırnakları düzgün escape ettik
echo "{\"text\": \"${file_icon} ${text_icon} ${browser_icon} ${terminal_icon}\", \"tooltip\": \"Files, Text Editor, Browser, Terminal\", \"class\": \"apps\"}"

