#!/bin/sh
# Renders src/banner.html to profile/banner.jpg (2560x1280) with headless Firefox.
set -e
cd "$(dirname "$0")"
firefox --headless --window-size=2560,1280 --screenshot "$PWD/banner.png" "file://$PWD/banner.html"
python3 -c "from PIL import Image; Image.open('banner.png').convert('RGB').save('../profile/banner.jpg', quality=90, optimize=True, progressive=True)"
rm -f banner.png
