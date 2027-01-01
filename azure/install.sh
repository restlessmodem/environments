#!/bin/bash

# fill password hash from env-file
source ./.env
tmpfile=$(mktemp --suffix=.yaml)
envsubst '$ADMIN_PASSWD_HASH' < user-data.yaml > "$tmpfile"

# set fixed ip for vm
sudo virsh net-update default add ip-dhcp-host \
  "<host mac='52:54:00:aa:bb:01' name='azadmin' ip='192.168.122.55'/>" \
  --live --config

# create vm
sudo virt-install --name azure --memory 4096 --vcpus 2 \
  --disk size=10,backing_store=/var/lib/libvirt/images/noble-server-cloudimg-amd64.img \
  --cloud-init user-data="$tmpfile" \
  --os-variant ubuntu24.04 --network network=default,mac=52:54:00:aa:bb:01 \
  --graphics none --import --noautoconsole

# observe start
sudo virsh console azure
