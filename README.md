# lab-cmds

Command notes for my analysis lab. Click a link, then copy from the page.

## Sample download (no Auth-Key needed)

1. Click: [Open the ValleyRAT sample page on MalwareBazaar](https://bazaar.abuse.ch/sample/0efeead96ee176fdd046da220d2a3a794cbe3b6fa19be80d0f951e5901d64057/)
2. On that page click **download sample**.
3. Then run in the REMnux terminal (do NOT unzip):

```bash
mkdir -p ~/case
mv ~/Downloads/*.zip ~/case/sample.zip
rm -f ~/sample.zip ~/expected_sha256.txt
cd ~/case && ls -lh sample.zip && file sample.zip
```

Good result: tens of MB, `Zip archive data`. Then `sudo poweroff` and switch REMnux to `vmbr9`.

## Command files

- [01-flare.txt](https://raw.githubusercontent.com/specterjwg/lab-cmds/main/01-flare.txt) - FLARE-VM setup (Windows)
- [02-isolation.txt](https://raw.githubusercontent.com/specterjwg/lab-cmds/main/02-isolation.txt) - isolate lab + INetSim
- [03-sample.txt](https://raw.githubusercontent.com/specterjwg/lab-cmds/main/03-sample.txt) - getting the sample in
- [04-download.txt](https://raw.githubusercontent.com/specterjwg/lab-cmds/main/04-download.txt) - API download (needs your own Auth-Key)

## One-shot setup scripts (download while ONLINE, run later)

REMnux (on vmbr0, in terminal):
```bash
curl -sLo ~/r.sh https://raw.githubusercontent.com/specterjwg/lab-cmds/main/r.sh && bash ~/r.sh
```

Windows (on vmbr0, PowerShell Admin) - download now, run after switching to vmbr9:
```powershell
iwr https://raw.githubusercontent.com/specterjwg/lab-cmds/main/w.ps1 -OutFile C:\w.ps1
```
Later (isolated): `powershell -ep bypass C:\w.ps1`

## YARA step (download while online, run after switching back to vmbr9)
```bash
curl -sLo ~/y.sh https://raw.githubusercontent.com/specterjwg/lab-cmds/main/y.sh
```
Then (isolated): `bash ~/y.sh`

## Week 3 - Zeek (ONE COMMAND)

First download the Lucky Turkey pcap zip into ~/Downloads with Firefox
(malware-traffic-analysis.net/2026/11/10/index.html). Then run:

```bash
curl -fLo ~/w3.sh https://raw.githubusercontent.com/specterjwg/lab-cmds/main/w3.sh && bash ~/w3.sh
```
It asks for the zip password once.

### Week 3 - separate steps (only if needed)
1. REMnux online (bridge vmbr0, DHCP). Download + install:
```bash
curl -fLo ~/z.sh https://raw.githubusercontent.com/specterjwg/lab-cmds/main/z.sh && curl -fLo ~/r3.sh https://raw.githubusercontent.com/specterjwg/lab-cmds/main/r3.sh && bash ~/z.sh
```
2. Put the pcap in `~/w3`, open a new terminal, then:
```bash
bash ~/r3.sh ~/w3/<file>.pcap | tee ~/w3/summary.txt
```

3. Custom detection (download while online):
```bash
curl -fLo ~/det.zeek https://raw.githubusercontent.com/specterjwg/lab-cmds/main/det.zeek && curl -fLo ~/d3.sh https://raw.githubusercontent.com/specterjwg/lab-cmds/main/d3.sh
bash ~/d3.sh ~/w3/<file>.pcap
```

### Week 3 - extra pivots
```
curl -fLo ~/e3.sh https://raw.githubusercontent.com/specterjwg/lab-cmds/main/e3.sh && bash ~/e3.sh 2>&1 | tee ~/w3/extra.txt
```
