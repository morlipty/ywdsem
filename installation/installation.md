## 0. Network & disk

**Connect to Wi-Fi**

```sh
iwctl station wlan0 scan
iwctl station wlan0 connect 'SSID'
```

**Securely erase the disk**

```sh
nvme format -s 1 -n 1 /dev/nvme0
```

**Partition the disk**

```sh
fdisk /dev/nvme0n1
```

| Key | Action                                         |
| --- | ---------------------------------------------- |
| `g` | New GPT table                                  |
| `n` | Partition 1: EFI, +1G, then `t` → _EFI System_ |
| `n` | Partition 2: ROOT, rest of the disk            |
| `w` | Write and exit                                 |

---

## 1. LUKS

```sh
cryptsetup luksFormat /dev/nvme0n1p2
cryptsetup --allow-discards --persistent open /dev/nvme0n1p2 root
```

**Verify**

```sh
cryptsetup luksDump /dev/nvme0n1p2
```

---

## 2. Filesystems & mounts

**Create and mount filesystems**

```sh
mkfs.fat -F 32 /dev/nvme0n1p1
mkfs.ext4 /dev/mapper/root

mount --mkdir /dev/mapper/root /mnt
mount -o umask=0077 --mkdir /dev/nvme0n1p1 /mnt/efi
```

**Verify**

```sh
lsblk
```

---

## 3. Base system

**Basic installation**

```sh
pacstrap -K /mnt \
  base base-devel plymouth \
  linux linux-firmware sof-firmware intel-ucode \
  networkmanager iwd dnscrypt-proxy wireless-regdb \
  neovim yazi
```

**Generate fstab**

```sh
genfstab -U /mnt >> /mnt/etc/fstab
```

**Chroot into system**

```sh
arch-chroot /mnt
```

---

## 4. Basic configuration (inside chroot)

**Time**

```sh
ln -sf /usr/share/zoneinfo/Asia/Yerevan /etc/localtime
hwclock --systohc
```

**Locale**: uncomment the locales you need in `/etc/locale.gen`, then:

```sh
locale-gen
```

**Hostname**

```sh
echo archlinux > /etc/hostname
```

**Wireless regulatory domain**

`/etc/conf.d/wireless-regdom`

```conf
WIRELESS_REGDOM="AM"
```

**Disable hardware watchdog**

`/etc/modprobe.d/watchdog.conf`

```conf
blacklist iTCO_wdt
blacklist intel_oc_wdt
```

---

## 5. Users

**Set root password**

```sh
passwd
```

**Create user and add it to the wheel group**

```sh
useradd -m -G wheel USERNAME
passwd USERNAME
```

**Enable sudo for wheel**

```sh
EDITOR=nvim visudo /etc/sudoers.d/10-wheel
```

`/etc/sudoers.d/10-wheel`

```conf
%wheel ALL=(ALL:ALL) ALL
```

---

## 6. mkinitcpio and UKI

**Create directories**

```sh
mkdir -p /etc/cmdline.d/
mkdir -p /efi/EFI/BOOT
```

**Kernel command line**

```sh
blkid -s UUID -o value /dev/nvme0n1p2 > /etc/cmdline.d/root.conf
```

`/etc/cmdline.d/root.conf`

```conf
rd.luks.name=device-UUID=root root=/dev/mapper/root \
    rw quiet splash sysrq_always_enabled=1 nowatchdog
```

**UKI**

Uncomment `default_uki` and set:

`/etc/mkinitcpio.d/linux.preset`

```conf
default_uki="/efi/EFI/BOOT/BOOTX64.EFI"
```

Comment out `default_image` if it's still active.

**Add hooks to mkinitcpio, before filesystems**

`/etc/mkinitcpio.conf`

```conf
"plymouth sd-encrypt"
```

**Build**

```sh
mkinitcpio -P
```

---

## 7. Finish

```sh
exit
umount -R /mnt
cryptsetup close root
reboot
```
