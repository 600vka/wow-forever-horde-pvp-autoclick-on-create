WoW Forever Auto-Enter

A tiny AutoHotkey v2 script that keeps retrying character creation in World of Warcraft: Forever while your faction is locked on a PvP ruleset because of population imbalance.

Instead of sitting at the character creation screen pressing Create for hours, start the script, walk away, and come back to a created character.

Why

On the Forever PvP rulesets, Blizzard temporarily blocks character creation for the more populated faction. When you try, you go through the whole creator and get:

This faction is currently unavailable on this ruleset due to population imbalance.

Slots open for short windows now and then. You only need to get one character through: once your account has a character of that faction on the ruleset, you can create more freely. This script just keeps knocking until a window opens.

What it does

Every cycle:

Presses Enter → clicks Create
Waits ~2 s (random 1.7–2.4 s) → presses Enter again to close the imbalance popup
Waits a random 9–11 s (never the same pause twice in a row)
Repeats

The randomized timing keeps the retries steady and human-paced instead of spamming the server. Pressing Create too often gets you a "Creation of that type of character is currently throttled" error.

Requirements
Windows 10 / 11
AutoHotkey v2 (v1.x will not run this script)
World of Warcraft: Forever client
Installation
Install AutoHotkey v2 from autohotkey.com.
Download auto-enter.ahk from this repo (or clone the repo).
Double-click auto-enter.ahk. A green "H" icon appears in the system tray (check the hidden icons under ^ if you don't see it).
Usage
Launch WoW and go to the character creation screen on the PvP ruleset.
Pick race, class, appearance, and type a name. Tip: use a quick throwaway character. Once it's created, you can make your real one.
Press F8. A tooltip shows Auto-Enter: ON.
Leave it running.
When the character is created, press F8 again to stop.
Hotkey	Action
F8	Start / stop
F9	Exit the script

⚠️ Stop the script as soon as the character is created. Otherwise Enter will keep firing at the character select screen and in game (opening chat or entering the world).

Configuration

All settings are at the top of auto-enter.ahk. Values are in milliseconds.

Setting	Default	Meaning
target	"World of Warcraft"	Window title the Enter key is sent to
popupMin / popupMax	1700 / 2400	Delay after Create before closing the popup
waitMin / waitMax	9000 / 10999	Pause before the next Create attempt
minDiff	150	Minimum difference between two consecutive pauses

After editing, save the file, then right-click the tray icon → Reload Script.

Troubleshooting

Nothing happens when I press F8. The script isn't running. Double-click auto-enter.ahk (or right-click → Run script) and look for the green "H" tray icon. AutoHotkey Dash is only a launcher. It doesn't run the script by itself.

The tooltip appears but WoW doesn't react. Some setups ignore input sent to background windows. Keep WoW in the foreground and, in PressEnter(), replace the ControlSend line with:

autohotkey
if WinActive(target) Send("{Enter}")

I get a "throttled" error. You're retrying too fast. Increase waitMin / waitMax, e.g. to 15000 / 20000.

It says I can't have both a Horde and an Alliance character. On the PvP ruleset an account can only hold characters of one faction. Delete the other-faction character on that ruleset first.

Error on launch mentioning #Requires. You have AutoHotkey v1 installed. Install v2.

Tips
Use a throwaway character with the default look so each attempt is instant.
Off-peak hours (early morning, late night) tend to have less competition for open slots.
Fan trackers such as hordeopen.com show the current lock status and can ping you on Discord when Horde opens.
Disclaimer

Blizzard's Terms of Service prohibit automating game input. This script only presses Enter on the character creation screen and is meant for that screen alone. Use at your own risk. Don't run it in game. The author is not responsible for any action taken against your account.

This project is not affiliated with or endorsed by Blizzard Entertainment. World of Warcraft is a trademark of Blizzard Entertainment, Inc.

License

MIT
