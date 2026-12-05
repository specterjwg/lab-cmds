#!/bin/bash
# REMnux lab setup: static IP 10.10.10.1 + INetSim config. Run while still online, then reboot on vmbr9.
set -e
printf 'network:\n  version: 2\n  ethernets:\n    ens18:\n      dhcp4: false\n      dhcp6: false\n      addresses: [10.10.10.1/24]\n' | sudo tee /etc/netplan/99-lab.yaml >/dev/null
sudo chmod 600 /etc/netplan/99-lab.yaml
[ -f /etc/inetsim/inetsim.conf.bak ] || sudo cp /etc/inetsim/inetsim.conf /etc/inetsim/inetsim.conf.bak
sudo sed -i -E 's/^#?[[:space:]]*service_bind_address[[:space:]]+[0-9.]+.*/service_bind_address 10.10.10.1/' /etc/inetsim/inetsim.conf
sudo sed -i -E 's/^#?[[:space:]]*dns_default_ip[[:space:]]+[0-9.]+.*/dns_default_ip 10.10.10.1/' /etc/inetsim/inetsim.conf
echo "== netplan file =="; sudo cat /etc/netplan/99-lab.yaml
echo "== inetsim =="; grep -nE '^(service_bind_address|dns_default_ip)' /etc/inetsim/inetsim.conf
echo "DONE. Next: sudo poweroff -> Proxmox Bridge vmbr9 -> start -> ip -br a (expect 10.10.10.1/24)"
