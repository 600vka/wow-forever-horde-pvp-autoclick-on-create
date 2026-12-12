<div align="center">
 
# ⚔️ WoW Forever Auto-Enter
 
### Get past the PvP faction lock without sitting at the character creation screen for hours
 
[![AutoHotkey v2](https://img.shields.io/badge/AutoHotkey-v2.0-334455?style=for-the-badge&logo=autohotkey&logoColor=white)](https://www.autohotkey.com/)
[![Windows](https://img.shields.io/badge/Windows-10%20%7C%2011-0078D6?style=for-the-badge&logo=windows&logoColor=white)](#-requirements)
[![WoW Forever](https://img.shields.io/badge/WoW-Forever-8B0000?style=for-the-badge&logo=battledotnet&logoColor=white)](#-why)
[![License: MIT](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)
 
**[Why](#-why)** · **[How it works](#%EF%B8%8F-how-it-works)** · **[Install](#-installation)** · **[Usage](#-usage)** · **[Config](#%EF%B8%8F-configuration)** · **[Troubleshooting](#-troubleshooting)**
 
</div>
 
<br>
 
> **Problem:** Faction locked on the PvP ruleset. **Fix:** start the script, walk away, and come back to a created character.
 
<br>
 
## ❓ Why
 
On the **World of Warcraft: Forever** PvP rulesets, Blizzard temporarily blocks character creation for the more populated faction. You go through the whole character creator and then get:
 
```text
This faction is currently unavailable on this ruleset due to population imbalance.
```
 
Slots open up in **short windows**, and you only need to get **one** character through. Once your account has a character of that faction on the ruleset, you can create more freely. This script keeps trying until a window opens.
 
<br>
 
## ⚙️ How it works
 
```mermaid
flowchart LR
    A([▶ F8 pressed]) --> B[⏎ Enter<br/><b>Create</b>]
    B -->|1.7 – 2.4 s| C[⏎ Enter<br/><b>Close popup</b>]
    C -->|random 9 – 11 s<br/>never the same twice| B
```
 
| Step | Action | Timing |
|:----:|--------|--------|
| **1** | <kbd>Enter</kbd> clicks **Create** | — |
| **2** | <kbd>Enter</kbd> closes the imbalance popup | random **1.7–2.4 s** later |
| **3** | Wait | random **9–11 s**, never the same pause twice in a row |
| **4** | Back to step 1 | 🔁 |
 
> [!TIP]
> The random timing keeps the retries steady and human-paced. Pressing Create too often gets you a *"Creation of that type of character is currently throttled"* error.
 
<br>
 
## 📋 Requirements
 
| | |
|---|---|
| 🖥️ **OS** | Windows 10 / 11 |
| 🔧 **Runtime** | [AutoHotkey **v2**](https://www.autohotkey.com/). v1.x will **not** run this script |
| 🎮 **Game** | World of Warcraft: Forever client |
 
<br>
 
## 📥 Installation
 
**1.** Install **AutoHotkey v2** from [autohotkey.com](https://www.autohotkey.com/).
 
**2.** Download [`auto-enter.ahk`](auto-enter.ahk), or clone the repo:
 
```bash
git clone https://github.com/<your-username>/wow-forever-auto-enter.git
```
 
**3.** Double-click `auto-enter.ahk`. A green **H** icon appears in the system tray. If you can't see it, look under the <kbd>^</kbd> hidden icons arrow.
 
<br>
 
## 🚀 Usage
 
1. Launch WoW and open **character creation** on the PvP ruleset.
2. Choose race, class and look, and type a name.
3. Press <kbd>F8</kbd>. A tooltip shows `Auto-Enter: ON`.
4. ☕ Walk away.
5. When the character is created, press <kbd>F8</kbd> again to stop.
 
### ⌨️ Hotkeys
 
| Key | Action |
|:---:|--------|
| <kbd>F8</kbd> | Start / stop |
| <kbd>F9</kbd> | Exit the script |
 
> [!WARNING]
> **Stop the script as soon as the character is created.** Otherwise Enter keeps firing at the character select screen and in game, opening chat or logging you into the world.
 
> [!TIP]
> Use a **throwaway character** with the default look so each attempt is instant. Once it's created, make your real character.
 
<br>
 
## 🛠️ Configuration
 
All settings are in a block at the top of `auto-enter.ahk`. Values are in **milliseconds**.
 
```autohotkey
target       := "World of Warcraft"   ; window title to send Enter to
popupMin     := 1700                  ; delay after Create before closing popup (min)
popupMax     := 2400                  ; delay after Create before closing popup (max)
waitMin      := 9000                  ; pause before next Create (min)
waitMax      := 10999                 ; pause before next Create (max)
minDiff      := 150                   ; two consecutive pauses must differ by at least this
```
 
After editing, save the file, then right-click the tray icon and choose **Reload Script**.
 
<br>
 
## 🩺 Troubleshooting
 
<details>
<summary><b>Nothing happens when I press F8</b></summary>
<br>
 
The script isn't running. Double-click `auto-enter.ahk` (or right-click it and choose **Run script**), then check for the green **H** tray icon.
AutoHotkey Dash is only a launcher. It doesn't run your script.
 
</details>
 
<details>
<summary><b>The tooltip appears but WoW doesn't react</b></summary>
<br>
 
Some setups ignore input sent to background windows. Keep WoW **in the foreground**, and in `PressEnter()` replace the `ControlSend` line with:
 
```autohotkey
if WinActive(target) Send("{Enter}")
```
 
</details>
 
<details>
<summary><b>I get a "throttled" error</b></summary>
<br>
 
You're retrying too fast. Increase the pause, for example:
 
```autohotkey
waitMin := 15000
waitMax := 20000
```
 
</details>
 
<details>
<summary><b>"You cannot have both a Horde and an Alliance character"</b></summary>
<br>
 
On the PvP ruleset, an account can hold characters of **only one faction**. Delete the other faction's character on that ruleset first.
 
</details>
 
<details>
<summary><b>Error on launch mentioning <code>#Requires</code></b></summary>
<br>
 
You have AutoHotkey **v1** installed. Install **v2** from [autohotkey.com](https://www.autohotkey.com/).
 
</details>
 
<br>
 
## 💡 Tips
 
- 🌙 **Off-peak hours** (early morning, late night) usually mean less competition for open slots.
- 📡 Fan trackers such as **[hordeopen.com](https://hordeopen.com/)** show the current lock status and can ping you on Discord when Horde opens.
- 👤 **One character is enough.** After the first one gets through, the lock no longer stops you creating more.
 
<br>
 
## ⚠️ Disclaimer
 
> [!CAUTION]
> Blizzard's Terms of Service prohibit automating game input. This script only presses <kbd>Enter</kbd> and is meant **only for the character creation screen**. **Use it at your own risk** and never run it in game. The author is not responsible for any action taken against your account.
 
This project is not affiliated with or endorsed by Blizzard Entertainment. *World of Warcraft* is a trademark of Blizzard Entertainment, Inc.
 
<br>
 
## 📄 License
 
Released under the [MIT License](LICENSE).
 
<div align="center">
<br>
 
**For the Horde!** 🩸 *...or the Alliance, whichever one is locked.*
 
</div>
 
