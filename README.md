# 🧠 spice-vdagent Installer for Linux Guest VMs

Enable clipboard sharing and dynamic display resizing in Linux guest VMs running under QEMU/virt-manager.

---

## 🚀 What is `spice-vdagent`?

`spice-vdagent` is a background service that enables:

- 📋 Clipboard sync between host and guest
- 🖥️ Dynamic resolution resizing
- 🖱️ Seamless mouse integration

Most distros **do not install it by default**, so you need to install and enable it manually.

---

## 🐧 Manual Installation by Distro

### 🔹 Debian, Ubuntu, LMDE, Linux Mint, Pop!\_OS

```bash
sudo apt update
sudo apt install -y spice-vdagent
sudo systemctl enable --now spice-vdagent
```

---

### 🔸 Fedora, RHEL, CentOS Stream, Rocky, AlmaLinux

```bash
sudo dnf install -y spice-vdagent
sudo systemctl enable --now spice-vdagent
```

---

### 🔸 Legacy CentOS (YUM-based)

```bash
sudo yum install -y spice-vdagent
sudo systemctl enable --now spice-vdagent
```

---

### 🔹 Arch Linux, Manjaro, EndeavourOS

```bash
sudo pacman -Sy --noconfirm spice-vdagent
sudo systemctl enable --now spice-vdagent
```

---

### 🔹 Void Linux

```bash
sudo xbps-install -Sy spice-vdagent
sudo ln -s /etc/sv/spice-vdagent /var/service/
```

---

### 🔹 openSUSE (Tumbleweed or Leap)

```bash
sudo zypper install -y spice-vdagent
sudo systemctl enable --now spice-vdagent
```

---

### 🔹 Gentoo (experimental)

```bash
sudo emerge app-emulation/spice-vdagent
sudo rc-update add spice-vdagent default
sudo rc-service spice-vdagent start
```

---

## 🔧 How to Check if It’s Running

```bash
ps aux | grep spice-vdagent
```

Or for systemd:

```bash
systemctl status spice-vdagent
```

---

## 💡 Tips

- Restart your guest VM after installation to activate clipboard sync.
- Make sure you're using the **SPICE display** in virt-manager (not VNC).
- If using Wayland, clipboard sync may be limited — X11 works best.

---

<!-- ## 🧪 Tested On

- ✅ Ubuntu 22.04
- ✅ Fedora 39
- ✅ LMDE7
- ✅ Arch Linux
- ✅ Void Linux
- ✅ openSUSE Tumbleweed

--- -->

## 🛠️ Want One-Command Install?

Use the auto-installer script:

```bash
curl -sSL https://raw.githubusercontent.com/ashik-maybe/spice-vdagent-installer/main/install.sh | bash
```

---
