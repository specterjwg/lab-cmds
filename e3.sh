#!/bin/bash
# Week 3 extra pivots: bash ~/e3.sh   (run inside ~/w3 after w3.sh)
export PATH=/opt/zeek/bin:$PATH
cd ~/w3 || exit 1
H=10.11.10.147
echo "=== [A] Victim identity (dhcp / kerberos / ntlm) ==="
zeek-cut -d ts mac assigned_addr host_name client_fqdn < dhcp.log 2>/dev/null | sort -u | head
zeek-cut client service < kerberos.log 2>/dev/null | sort | uniq -c | sort -rn | head
[ -f ntlm.log ] && zeek-cut username hostname domainname < ntlm.log | sort -u
echo
echo "=== [B] First-stage / suspicious HTTP (full detail, UTC) ==="
grep -vE 'windowsupdate|msftconnecttest|edge.microsoft' http.log | zeek-cut -d ts id.resp_h id.resp_p method host uri user_agent status_code resp_mime_types resp_fuids | grep -v fakeurl
echo
echo "=== [C] DNS answers for suspicious names ==="
zeek-cut -d ts query answers < dns.log | grep -Ei 'vericheck|crownher|wuntred|bronkbuilder|python.org' | sort -u
echo
echo "=== [D] TLS to suspicious names (ts, dst, sni, ja3?, ja4?, validation) ==="
head -8 ssl.log | grep '#fields'
zeek-cut -d ts id.resp_h server_name version validation_status < ssl.log | grep -Ei 'crownher|wuntred|bronkbuilder|python.org'
echo
echo "=== [E] Files from suspicious hosts (fuid mime md5 sha1 sha256 size) ==="
for f in $(grep -vE 'windowsupdate|msftconnecttest|edge.microsoft|fakeurl' http.log | zeek-cut resp_fuids | tr ',' '\n' | grep -v '^-$'); do
  grep "$f" files.log | zeek-cut fuid mime_type md5 sha1 sha256 total_bytes seen_bytes
done
echo
echo "=== [F] C2 93.152.209.36 summary ==="
echo -n "Connections: "; zeek-cut id.resp_h < conn.log | grep -c '^93.152.209.36$'
echo -n "First/last : "; zeek-cut -d ts id.resp_h < conn.log | grep 93.152.209.36 | sed -n '1p;$p' | cut -f1 | tr '\n' ' '; echo
echo -n "HTTP POSTs : "; grep -c fakeurl http.log
echo -n "Bytes out/in: "; zeek-cut id.resp_h orig_bytes resp_bytes < conn.log | awk '$1=="93.152.209.36"{o+=$2;i+=$3}END{print o" / "i}'
echo -n "Service on 443: "; zeek-cut id.resp_h service < conn.log | awk '$1=="93.152.209.36"{print $2}' | sort | uniq -c
echo
echo "=== [G] Timeline of first contacts to external IPs (UTC) ==="
zeek-cut -d ts id.resp_h id.resp_p < conn.log | grep -vE '\s10\.11\.10\.|\s224\.|\s239\.|255\.255' | sort -k2,2 -u | sort | head -40
echo
echo "DONE. Screenshot every section (clock visible)."
