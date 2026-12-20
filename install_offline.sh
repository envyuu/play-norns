#!/bin/bash
# Copy this mod to a norns without internet (computer in the norns hotspot or the same Wi-Fi).
#   bash install_offline.sh            (finds 172.24.1.1 or norns.local)
#   bash install_offline.sh we@<IP>    (IP under SYSTEM > WIFI; default password: sleep)
set -e
cd "$(dirname "$0")"
NAME=$(basename "$PWD")             # the folder name is the mod name on the norns
HOST="$1"
if [ -z "$HOST" ]; then
  for h in 172.24.1.1 norns.local; do
    if ping -c 1 -W 2 "$h" >/dev/null 2>&1 || ping -c 1 -t 2 "$h" >/dev/null 2>&1; then HOST="we@$h"; break; fi
  done
fi
[ -n "$HOST" ] || { echo "norns not found. Read its IP under SYSTEM > WIFI, then: bash install_offline.sh we@<IP>"; exit 1; }
sum() { if command -v md5sum >/dev/null; then md5sum "$@" | cut -d' ' -f1; else md5 -q "$@"; fi; }
WANT=$(sum lib/core.lua lib/mod.lua | tr '\n' ' ')
echo "Copying mod $NAME to $HOST:~/dust/code/$NAME (default password: sleep) ..."
# no macOS metadata; 'sync' on the norns so the files are really on the card before anyone pulls the power
GOT=$(cd .. && COPYFILE_DISABLE=1 tar --exclude=.git -czf - "$NAME/lib" | ssh -o StrictHostKeyChecking=accept-new "$HOST" \
  "mkdir -p ~/dust/code && rm -rf ~/dust/code/$NAME && tar xzf - -C ~/dust/code 2>/dev/null; sync; sync; cd ~/dust/code/$NAME && md5sum lib/core.lua lib/mod.lua | cut -d' ' -f1 | tr '\n' ' '")
echo "local : $WANT"; echo "norns : $GOT"
[ "$WANT" = "$GOT" ] || { echo "ERROR: files on the norns differ. Run the script again."; exit 1; }
echo "OK. On the norns: SYSTEM > MODS > $NAME: turn E3 to +, set midigrid to - if it is on, then SYSTEM > RESTART."
