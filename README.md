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
