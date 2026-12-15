#!/bin/bash
# Week 3 - re-run Zeek with the custom detection and show notice.log.  Usage: bash ~/d3.sh capture.pcap
export PATH=/opt/zeek/bin:$PATH
P="$(realpath "$1")"; [ -f "$P" ] || { echo "pcap not found: $1"; exit 1; }
mkdir -p ~/w3/det && cd ~/w3/det && rm -f *.log
cp ~/det.zeek . 
zeek -C -r "$P" local ./det.zeek
echo "=== notice.log (custom detection) ==="
zeek-cut ts note msg id.orig_h id.resp_h id.resp_p < notice.log | grep -E "NetSupport|$" | grep NetSupport
echo; echo "Total NetSupport notices: $(grep -c NetSupport notice.log)"
