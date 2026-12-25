#  Sakibin Termux Theme

A GitHub CLI style theme for [Termux](https://termux.dev) — full black
background, GitHub Dark colours, Nerd Font icons everywhere, a startup
animation with **your name**, and a phone-friendly device info card.

![License: MIT](https://img.shields.io/badge/license-MIT-green)
![Platform: Termux](https://img.shields.io/badge/platform-Termux-blue)

## Preview

```text
╭────────────────────────────────────╮
│   SAKIBIN SYSTEM                  │
╰────────────────────────────────────╯

 Starting system..... ✓
 Loading server..... ✓
 Loading dashboard..... ✓
 Connecting network..... ✓

✓ System ready — welcome back, sakibin

╔═╗ ╔═╗ ╦╔═ ╦ ╔╗  ╦ ╔╗╔
╚═╗ ╠═╣ ╠╩╗ ║ ╠╩╗ ║ ║║║
╚═╝ ╩ ╩ ╩ ╩ ╩ ╚═╝ ╩ ╝╚╝
 sakibin@termux

╭────────────────────────────────────╮
 Device    Your Phone
 Android   17  kernel 6.6.118
 Uptime    8d 14h
 CPU       Octa-core
 RAM       ██████░░░░ 64%  7290/11233 MB
 Storage   █████████░ 93%  215G/232G
 Battery   ███░░░░░░░ 34%
 IP        192.168.1.10
 Node      v26.15.1
╰────────────────────────────────────╯

╭─ sakibin  ~   my-project  main ✓
╰─❯ ls
 src    public    index.js    package.json
```

> The name in the prompt, the startup box and the banner is **yours** —
> you pass it to the installer and everything is generated from it.

## Features

- **Full dark theme** — pure black background (`#000000`) with the GitHub
  Dark colour palette
- **JetBrains Mono + Nerd Font icons** — file/folder/branch icons render
  properly, no tofu boxes, no emoji
- **GitHub CLI style prompt** — `╭─ yourname  ~   folder  branch ✓`
  with a folder icon per path segment and git clean/dirty status
- **Icons in `ls`** — via [eza](https://github.com/eza-community/eza):
  `ls`, `ll`, `la`, `lt` (tree) all show file-type icons
- **Startup animation** — `Starting system..... ✓` boot lines, your name
  as a block-letter banner, then a device info card (device, Android,
  uptime, CPU, RAM/storage/battery progress bars, IP, Node version)
- **Safe install** — your old `.bashrc`, colours and font are backed up
  first; uninstall restores them

## Requirements

- Android phone with **Termux from [F-Droid](https://f-droid.org/packages/com.termux/)**
  (the Play Store version is outdated and will break packages)
- Internet connection for the first install (packages + ~2.3 MB font)
- ~50 MB free space

## Installation

### One-line install (recommended)

Open Termux and run this, with **your name** instead of `YourName`:

```bash
curl -fsSL https://raw.githubusercontent.com/Sakibin/sakibin-termux-theme/main/install.sh | bash -s -- "YourName"
```

Then open a **new Termux session**, or run:

```bash
source ~/.bashrc
```

That's it — the animation, banner and prompt will show your name.

### Manual install (clone)

```bash
pkg install -y git
git clone https://github.com/Sakibin/sakibin-termux-theme.git
cd sakibin-termux-theme
bash install.sh "YourName"
source ~/.bashrc
```

### What the installer does

1. Backs up your existing `~/.bashrc`, `~/.termux/colors.properties`,
   `~/.termux/font.ttf` and `~/.sakibin-startup.sh` into a timestamped
   `~/.termux-theme-backup-YYYYMMDD-HHMMSS/` folder
2. Installs packages: `eza`, `fastfetch`, `gh` (GitHub CLI), `git`,
   `python`, `curl`
3. Downloads the JetBrains Mono Nerd Font (~2.3 MB) into
   `~/.termux/font.ttf`
4. Writes the theme files with your name substituted in, generates your
   banner, and reloads Termux settings

Options:

```bash
SKIP_PACKAGES=1 bash install.sh "YourName"   # skip pkg installs
SKIP_FONT=1     bash install.sh "YourName"   # keep your current font
```

## Change your name later

Just run the installer again with the new name — it backs up and rewrites
everything:

```bash
curl -fsSL https://raw.githubusercontent.com/Sakibin/sakibin-termux-theme/main/install.sh | bash -s -- "NewName"
```

Names can use letters, numbers, spaces, `-`, `_` and `.` (max 16
characters, so the banner fits a phone screen).

## Uninstall

From a cloned repo:

```bash
bash uninstall.sh
```

This restores your most recent backup (old prompt, colours and font).
No clone? Download just the uninstaller:

```bash
curl -fsSL https://raw.githubusercontent.com/Sakibin/sakibin-termux-theme/main/uninstall.sh | bash
```

## Customization

| What | Where |
|---|---|
| Colours | `~/.termux/colors.properties` (background, palette) |
| Prompt + aliases | `~/.bashrc` |
| Startup animation + info card | `~/.sakibin-startup.sh` |
| Banner letters | `~/.termux-theme/banner.py` — try `python3 ~/.termux-theme/banner.py "HELLO"` |
| Font | replace `~/.termux/font.ttf` with any Nerd Font |

After editing colours or font, run `termux-reload-settings`.
The startup animation only runs in local Termux sessions (not over SSH),
once per session.

## Troubleshooting

- **Icons show as boxes** — the font didn't install. Re-run the installer
  without `SKIP_FONT=1`, or check that `~/.termux/font.ttf` exists, then
  `termux-reload-settings`.
- **`sshd: library "libcrypto.so.4" not found` / package errors** — your
  Termux packages are half-updated. Run `pkg update -y && pkg upgrade -y`
  and try again. Also make sure Termux came from F-Droid, not Play Store.
- **Animation doesn't show** — it runs once per new local session. Open a
  new session (swipe from the left edge → New session).
- **`ls` has no icons** — `eza` didn't install; run `pkg install -y eza`.

## Credits

- Font: [JetBrains Mono](https://www.jetbrains.com/lp/mono/) with
  [Nerd Fonts](https://www.nerdfonts.com/) icons, single-TTF build from
  [Zhaopudark/JetBrainsMonoNerdFonts](https://github.com/Zhaopudark/JetBrainsMonoNerdFonts)
- Colours: GitHub Dark palette
- Tools: [eza](https://github.com/eza-community/eza),
  [fastfetch](https://github.com/fastfetch-cli/fastfetch),
  [GitHub CLI](https://cli.github.com/)

## License

[MIT](LICENSE) © Sakibin

---

## বাংলায় সংক্ষেপে

Termux-এর জন্য GitHub CLI স্টাইলের থিম — পুরো কালো background, সব
জায়গায় icon, Termux খুললেই animation আর **তোমার নিজের নামের** banner,
সাথে device info card (RAM, storage, battery bar সহ)।

ইনস্টল করতে Termux-এ এই এক লাইন চালাও, `YourName`-এর জায়গায় তোমার
নাম দাও:

```bash
curl -fsSL https://raw.githubusercontent.com/Sakibin/sakibin-termux-theme/main/install.sh | bash -s -- "YourName"
```

তারপর নতুন session খোলো, বা `source ~/.bashrc` দাও। নাম বদলাতে চাইলে
আবার নতুন নাম দিয়ে install চালালেই হবে। আগের theme ফেরত পেতে
`bash uninstall.sh` — install-এর সময় পুরোনো ফাইল backup হয়ে থাকে।

মনে রেখো: Termux অবশ্যই **F-Droid** থেকে নিতে হবে, Play Store-এরটা
পুরোনো আর package ভাঙে।
