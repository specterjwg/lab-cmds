#!/bin/bash
# Week 3 - run Zeek on a pcap and print the first pivots.  Usage: bash ~/r3.sh capture.pcap
export PATH=/opt/zeek/bin:$PATH
P="$(realpath "$1")"; [ -f "$P" ] || { echo "pcap not found: $1"; exit 1; }
cd ~/w3 && rm -f *.log
zeek -C -r "$P" local
echo "=== Logs created ==="; ls -1 *.log
echo; echo "=== Top talkers (conn.log: src -> dst:port, count) ==="
zeek-cut id.orig_h id.resp_h id.resp_p < conn.log | sort | uniq -c | sort -rn | head -15
echo; echo "=== Longest connections (duration, src, dst, port, bytes out/in) ==="
zeek-cut duration id.orig_h id.resp_h id.resp_p orig_bytes resp_bytes < conn.log | sort -rn | head -10
echo; echo "=== DNS queries (count, name) ==="
[ -f dns.log ] && zeek-cut query < dns.log | sort | uniq -c | sort -rn | head -25
echo; echo "=== HTTP (method host uri user_agent) ==="
[ -f http.log ] && zeek-cut method host uri user_agent < http.log | sort | uniq -c | sort -rn | head -25
echo; echo "=== TLS (server_name, subject, issuer) ==="
[ -f ssl.log ] && zeek-cut server_name subject issuer < ssl.log | sort | uniq -c | sort -rn | head -20
echo; echo "=== Files (mime, filename, sha1/sha256 if present) ==="
[ -f files.log ] && head -8 files.log | grep '#fields'
[ -f files.log ] && zeek-cut mime_type filename md5 sha1 < files.log | sort | uniq -c | sort -rn | head -20
echo; echo "=== Notices / weird ==="
[ -f notice.log ] && zeek-cut note msg < notice.log | sort | uniq -c
[ -f weird.log ] && zeek-cut name < weird.log | sort | uniq -c | sort -rn | head -10
