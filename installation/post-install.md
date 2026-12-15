## 0. Network configuration

**Point DNS at dnscrypt-proxy**

`/etc/resolv.conf`

```conf
nameserver 127.0.0.1
options edns0
```

**Make `resolv.conf` immutable**

```sh
sudo chattr +i /etc/resolv.conf
```

**Use iwd as the Wi-Fi backend**

`/etc/NetworkManager/conf.d/wifi_backend.conf`

```conf
[device]
wifi.backend=iwd
```

**Use Cloudflare in dnscrypt-proxy**

`/etc/dnscrypt-proxy/dnscrypt-proxy.toml`

```toml
server_names = ['cloudflare']
```

**Mask wpa_supplicant**

```sh
systemctl mask wpa_supplicant
```

**Enable the services**

```sh
systemctl enable NetworkManager dnscrypt-proxy
```

---

## 1. ZSWAP setup

**Create the swap file**

```sh
sudo mkswap -U clear --size 4G --file /swapfile
```

**Create the swap unit**

`/etc/systemd/system/swapfile.swap`

```ini
[Swap]
What=/swapfile

[Install]
WantedBy=swap.target
```

**Reload systemd and start it**

```sh
systemctl daemon-reload
systemctl enable --now swapfile.swap
```

---

## 2. pacman

**Uncomment and add in pacman config**

`/etc/pacman.conf`

```conf
Color
VerbosePkgLists
ILoveCandy
```

---

## 3. keyd

**Install and enable**

```sh
sudo pacman -Syu keyd
systemctl enable --now keyd
```

**Configuration**

`/etc/keyd/default.conf`

```conf

[ids]

*

[main]

capslock = overload(control, esc)

esc = capslock
```

**Apply**

```sh
sudo keyd reload
```

---

## 4. Git and yay

**Install git and clone the dotfiles**

```sh
sudo pacman -Syu git

git clone --recurse-submodules https://github.com/morlipty/ywdsem.git
```

**Install yay**

```sh
git clone https://aur.archlinux.org/yay-bin.git
cd yay-bin
makepkg -si
```
