#!/bin/sh
printf '\033c\033]0;%s\a' fps cs
base_path="$(dirname "$(realpath "$0")")"
"$base_path/fps cs lan test.x86_64" "$@"
