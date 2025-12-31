#!/usr/bin/env bash

# vm="/Users/luca.trazzi/Virtual Machines.localized/archlinux.vmwarevm/archlinux.vmx"

# ips=("172.16.91.66")
ip="172.16.91.128"
ports=(
  # nvim headless
  6666
  # grafana
  3000
  3110
  3100
  # ssh
  22
  # wdsk
  5000 5301 5302 5303 5202 5201 6001
  # sdweb
  55001 55002
  # slides
  3030
)

# Delete existing port forwarding rules for all IPs
for port in "${ports[@]}"; do
  echo "  Deleting port forwarding: IP=$ip, Port=$port"
  sudo vmrun deletePortForwarding vmnet3 tcp "$port" "${ip}" "$port" wdsk
done

# # Set new port forwarding rules for all IPs
# for port in "${ports[@]}"; do
#   echo "  Setting port forwarding: IP=$ip, Port=$port"
#   sudo vmrun setPortForwarding vmnet3 tcp "$port" "${ip}" "$port" wdsk
# done

# ssh-copy-id -i ~/.ssh/id_ed25519.pub lucatrazzi@$ip

#Add this line to the .vmx file when shutdown
## suspend.disabled = "TRUE"

# Update /etc/hosts file
# echo "Updating /etc/hosts file..."
# sudo sed -i.bak "/[[:space:]]archlinux/d" /etc/hosts
# echo "$ip archlinux" | sudo tee -a /etc/hosts
# echo "Hosts file updated"
