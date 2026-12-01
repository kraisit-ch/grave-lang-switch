#Requires AutoHotkey v2.0
#SingleInstance Force

; Switch English <-> Thai as soon as the grave key goes DOWN,
; even while other letter keys are still held (fast typing).
; Shift+grave (~), Ctrl+grave, Alt+grave and Win+grave keep their normal behaviour.

SC029::
{
    ToggleLanguage()
    KeyWait "SC029"    ; holding the key switches only once
}

ToggleLanguage()
{
    static WM_INPUTLANGCHANGEREQUEST := 0x50
    static EN := 0x04090409, TH := 0x041E041E

    try {
        win := WinExist("A")
        target := 0
        try target := ControlGetFocus(win)
        if !target
            target := win

        thread := DllCall("GetWindowThreadProcessId", "Ptr", target, "Ptr", 0, "UInt")
        layout := DllCall("GetKeyboardLayout", "UInt", thread, "Ptr")

        ; Console windows do not report a layout: let Windows do the switch
        if (!layout || WinGetClass(win) = "ConsoleWindowClass") {
            Send "#{Space}"
            return
        }

        next := ((layout & 0xFFFF) = 0x041E) ? EN : TH
        PostMessage WM_INPUTLANGCHANGEREQUEST, 0, next, target
    } catch {
        Send "#{Space}"
    }
}
