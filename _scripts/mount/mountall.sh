#!/bin/sh

sudo mkdir -p /mnt/backup_luke/
sudo mkdir -p /mnt/footage/
sudo mkdir -p /mnt/hasi_austausch/
sudo mkdir -p /mnt/media/
sudo mkdir -p /mnt/networkscan/
sudo mkdir -p /mnt/immichexternal_luke/
sudo mkdir -p /mnt/immichexternal_luma/

sudo chown luke:luke /mnt/backup_luke/
sudo chown luke:luke /mnt/footage/
sudo chown luke:luke /mnt/hasi_austausch/
sudo chown luke:luke /mnt/media/
sudo chown luke:luke /mnt/networkscan/
sudo chown luke:luke /mnt/immichexternal_luke/
sudo chown luke:luke /mnt/immichexternal_luma/

sudo cp mnt-backup_luke.mount /etc/systemd/system/mnt-backup_luke.mount
sudo cp mnt-backup_luke.automount /etc/systemd/system/mnt-backup_luke.automount

sudo cp mnt-footage.mount /etc/systemd/system/mnt-footage.mount
sudo cp mnt-footage.automount /etc/systemd/system/mnt-footage.automount

sudo cp mnt-hasi_austausch.mount /etc/systemd/system/mnt-hasi_austausch.mount
sudo cp mnt-hasi_austausch.automount /etc/systemd/system/mnt-hasi_austausch.automount

sudo cp mnt-media.mount /etc/systemd/system/mnt-media.mount
sudo cp mnt-media.automount /etc/systemd/system/mnt-media.automount

sudo cp mnt-networkscan.mount /etc/systemd/system/mnt-networkscan.mount
sudo cp mnt-networkscan.automount /etc/systemd/system/mnt-networkscan.automount

sudo cp mnt-immichexternal_luke.mount /etc/systemd/system/mnt-immichexternal_luke.mount
sudo cp mnt-immichexternal_luke.automount /etc/systemd/system/mnt-immichexternal_luke.automount

sudo cp mnt-immichexternal_luma.mount /etc/systemd/system/mnt-immichexternal_luma.mount
sudo cp mnt-immichexternal_luma.automount /etc/systemd/system/mnt-immichexternal_luma.automount

sudo systemctl daemon-reload

sudo systemctl enable --now mnt-backup_luke.automount
sudo systemctl enable --now mnt-footage.automount
sudo systemctl enable --now mnt-hasi_austausch.automount
sudo systemctl enable --now mnt-media.automount
sudo systemctl enable --now mnt-networkscan.automount
sudo systemctl enable --now mnt-immichexternal_luke.automount
sudo systemctl enable --now mnt-immichexternal_luma.automount
