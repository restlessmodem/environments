#!/bin/bash
sudo virsh shutdown azure
sudo virsh destroy azure
sudo virsh undefine azure --remove-all-storage --snapshots-metadata
sudo virsh net-update default delete ip-dhcp-host \
  "<host mac='52:54:00:aa:bb:01' name='azadmin' ip='192.168.122.55'/>" \
  --live --config
