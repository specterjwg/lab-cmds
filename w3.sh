#!/bin/bash
# Week 3 ALL-IN-ONE: install Zeek, get scripts, extract the pcap zip, run Zeek + custom detection.
# Before running: download the Lucky Turkey pcap zip into ~/Downloads with Firefox.
set -e
B=https://raw.githubusercontent.com/specterjwg/lab-cmds/main
for f in z.sh r3.sh det.zeek d3.sh; do curl -fsLo ~/$f "$B/$f"; done
echo "=== [1/4] Installing Zeek (skips if already installed) ==="
bash ~/z.sh
export PATH=/opt/zeek/bin:$PATH
mkdir -p ~/w3
if ! ls ~/w3/*.pcap >/dev/null 2>&1; then
  Z=$(ls -t ~/Downloads/*.zip 2>/dev/null | head -1)
  [ -n "$Z" ] || { echo "No zip in ~/Downloads. Download the pcap zip first, then run: bash ~/w3.sh"; exit 1; }
  echo "=== [2/4] Extracting $Z ==="
  read -rp "Zip password (from the site's about page): " PW
  7z x -p"$PW" -o"$HOME/w3" "$Z" >/dev/null
fi
PCAP=$(ls ~/w3/*.pcap | head -1)
echo "PCAP: $PCAP"
echo "=== [3/4] Zeek logs + first pivots (saved to ~/w3/summary.txt) ==="
bash ~/r3.sh "$PCAP" | tee ~/w3/summary.txt
echo
echo "=== [4/4] Custom detection (det.zeek) ==="
bash ~/d3.sh "$PCAP" | tee ~/w3/detection.txt
echo
echo "DONE. Screenshot: zeek --version, summary output, detection output."
