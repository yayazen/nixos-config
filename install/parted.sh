#!/bin/env bash

DISK=/dev/nvme0n1 # change before running

parted "$DISK" -- mklabel gpt
parted "$DISK" -- mkpart ESP fat32 1MiB 1GiB
parted "$DISK" -- set 1 boot on # assumes UEFI
mkfs.vfat -n BOOT /dev/disk/by-partlabel/ESP

parted "$DISK" -- mkpart SWAP linux-swap 1GiB 9GiB
mkswap -L SWAP /dev/disk/by-partlabel/SWAP
swapon /dev/disk/by-partlabel/SWAP

parted "$DISK" -- mkpart primary 9GiB 100%
# interactive prompt
cryptsetup --verify-passphrase -v luksFormat /dev/disk/by-partlabel/primary
cryptsetup open /dev/disk/by-partlabel/primary enc

mkfs.btrfs -L NIXOS /dev/mapper/enc

mount -t btrfs /dev/mapper/enc /mnt
btrfs subvolume create /mnt/root
btrfs subvolume create /mnt/home
btrfs subvolume create /mnt/nix
btrfs subvolume create /mnt/persist
btrfs subvolume create /mnt/log
btrfs subvolume snapshot -r /mnt/root /mnt/root-blank

umount /mnt 

mount -o subvol=root,compress=zstd,noatime /dev/mapper/enc /mnt
mkdir /mnt/home
mount -o subvol=home,compress=zstd,noatime /dev/mapper/enc /mnt/home
mkdir /mnt/nix
mount -o subvol=nix,compress=zstd,noatime /dev/mapper/enc /mnt/nix
mkdir /mnt/persist
mount -o subvol=persist,compress=zstd,noatime /dev/mapper/enc /mnt/persist
mkdir -p /mnt/var/log
mount -o subvol=log,compress=zstd,noatime /dev/mapper/enc /mnt/var/log
mkdir /mnt/boot
mount /dev/disk/by-partlabel/ESP /mnt/boot
