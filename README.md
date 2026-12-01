# grave-lang-switch

AutoHotkey v2 script that switches the input language between English (0409) and Thai (041E) with the grave key (`` ` `` / ตัวหนอน).

Windows' built-in grave-key switch can miss a press while other keys are still held, so it sometimes fails when typing fast. This script switches as soon as the key goes down and switches only once per press, even when the key is held.

## Behaviour

- Plain grave key: toggles English <-> Thai.
- Shift / Ctrl / Alt / Win + grave: normal behaviour (for example `~`).
- Console windows do not report their layout, so the script falls back to `Win+Space` there.
- Windows running as Administrator may ignore the script unless the script is also run as Administrator.

## Requirements

- Windows 10 / 11
- [AutoHotkey v2](https://www.autohotkey.com/)
- Both the English (US) and Thai keyboard layouts installed

## Use

Double-click `grave-lang-switch.ahk`, or run:

```powershell
winget install --id AutoHotkey.AutoHotkey -e
```

then open the script. To stop it, right-click the green **H** tray icon and choose **Exit**.

To start it with Windows, put a shortcut to the script in the folder opened by `Win+R` -> `shell:startup`.
