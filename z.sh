#!/bin/bash
# Week 3 - install Zeek (+ jq) on REMnux / Ubuntu 24.04. Needs internet.
set -e
if ! command -v zeek >/dev/null && [ ! -x /opt/zeek/bin/zeek ]; then
  echo 'deb http://download.opensuse.org/repositories/security:/zeek/xUbuntu_24.04/ /' | sudo tee /etc/apt/sources.list.d/security:zeek.list
  curl -fsSL https://download.opensuse.org/repositories/security:zeek/xUbuntu_24.04/Release.key | gpg --dearmor | sudo tee /etc/apt/trusted.gpg.d/security_zeek.gpg >/dev/null
  sudo apt-get update
  sudo DEBIAN_FRONTEND=noninteractive apt-get install -y zeek jq
fi
grep -q /opt/zeek/bin ~/.bashrc || echo 'export PATH=/opt/zeek/bin:$PATH' >> ~/.bashrc
export PATH=/opt/zeek/bin:$PATH
mkdir -p ~/w3
echo "=== Zeek installed ==="
zeek --version
echo "Next: open a NEW terminal (so PATH updates), put the pcap in ~/w3, then: bash ~/r3.sh <file.pcap>"
