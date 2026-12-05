#!/bin/bash
# YARA step for the report. Run inside ~/case on REMnux (s.exe must be there).
cd ~/case || exit 1
echo "=== 1. Community rules (signature-base + Yara-Rules/malware) ==="
: > yara.txt
for f in ~/rules/signature-base/yara/*.yar; do yara -w "$f" s.exe; done 2>/dev/null | tee -a yara.txt
for f in ~/rules/yara-rules/malware/*.yar; do yara -w "$f" s.exe; done 2>/dev/null | tee -a yara.txt
echo "Community hits: $(wc -l < yara.txt)"

echo "=== 2. Custom rule ==="
cat > my.yar <<'RULE'
import "pe"

rule ValleyRAT_PatchedTencentMeeting_Loader
{
  meta:
    description = "ValleyRAT loader inside padded, re-signed Tencent Meeting binary"
    hash = "0efeead96ee176fdd046da220d2a3a794cbe3b6fa19be80d0f951e5901d64057"
    date = "2026-12-05"
  strings:
    $rtti = "NeighborhoodService@Services@ClientApp@Sims4@EA@@" ascii
    $pdb  = "qci_workspace\\root-workspaces\\__qci-pipeline" ascii
    $ver  = "3.37.1.426" wide
  condition:
    uint16(0) == 0x5A4D and filesize > 20MB and
    ( pe.imphash() == "20abbe0f6ab059ea4a375bcb6b8a717b" or ($rtti and ($pdb or $ver)) )
}
RULE
echo "--- must match s.exe:"
yara -s my.yar s.exe
echo "--- false-positive check on clean files (must be empty):"
yara -r my.yar /usr/bin 2>/dev/null | head
yara -r my.yar /usr/lib/x86_64-linux-gnu 2>/dev/null | head
echo "=== done: results in ~/case/yara.txt and ~/case/my.yar ==="
