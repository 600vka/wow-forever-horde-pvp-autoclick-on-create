#Requires AutoHotkey v2.0
#SingleInstance Force

; ============================================================================
;  WoW Forever Auto-Enter
;  Retries character creation while a faction is locked on a PvP ruleset.
;
;  Cycle:  Enter (Create) -> ~2 s -> Enter (close "population imbalance" popup)
;          -> random 9-11 s pause -> repeat
;
;  Hotkeys:  F8 = start / stop      F9 = exit script
; ============================================================================

; ---- Settings --------------------------------------------------------------
target       := "World of Warcraft"   ; window title to send Enter to
popupMin     := 1700                  ; ms after Create before closing popup (min)
popupMax     := 2400                  ; ms after Create before closing popup (max)
waitMin      := 9000                  ; ms pause before next Create (min)
waitMax      := 10999                 ; ms pause before next Create (max)
minDiff      := 150                   ; ms two consecutive pauses must differ by
; ----------------------------------------------------------------------------

running  := false
lastWait := 0

F8:: {
    global running
    running := !running
    if running {
        ToolTip("Auto-Enter: ON (F8 to stop)")
        DoCycle()
    } else {
        SetTimer(DoCycle, 0)
        SetTimer(CloseMsg, 0)
        ToolTip("Auto-Enter: OFF")
    }
    SetTimer(() => ToolTip(), -2000)
}

F9::ExitApp()

; Press Create, then schedule closing the imbalance popup.
DoCycle() {
    global running, popupMin, popupMax
    if !running
        return
    PressEnter()
    SetTimer(CloseMsg, -Random(popupMin, popupMax))
}

; Close the popup, then wait a random time (never the same twice) before retrying.
CloseMsg() {
    global running, lastWait, waitMin, waitMax, minDiff
    if !running
        return
    PressEnter()
    loop {
        wait := Random(waitMin, waitMax)
    } until Abs(wait - lastWait) >= minDiff
    lastWait := wait
    SetTimer(DoCycle, -wait)
}

; Send Enter straight to the WoW window, even if it is in the background.
; If WoW ignores background input, keep the WoW window in front and replace
; the ControlSend line with:   if WinActive(target) Send("{Enter}")
PressEnter() {
    global target, running
    if !running || !WinExist(target)
        return
    ControlSend("{Enter}", , target)
}
