45FFFF (Red=45 Green=FF Blue=FF)

#NoEnv
#MaxHotkeysPerInterval 99000000
#HotkeyInterval 99000000
SetBatchLines, -1
ListLines Off
Process, Priority, , High
SendMode Input
CoordMode, Pixel, Client

; --- АНТИ-СПАМ ОПТИМИЗАЦИЯ ОС ---
SetKeyDelay, -1, -1
SetControlDelay, -1
SetWinDelay, -1

; --- ВСЕ ЦВЕТА СТРОГО ЦИАН/БИРЮЗОВЫЙ (45FFFF) ---
ColorD := 0x45FFFF  
ColorF := 0x45FFFF  
ColorJ := 0x45FFFF  
ColorK := 0x45FFFF  

; --- ЦВЕТ СЕРОЙ ПОЛОСКИ ШЛЕЙФА ---
ColorTail := 0x7F7F7F  

F1::
ToolTip, BOT REVOLUTION - ANTI-SPAM MODE ACTIVE
SetTimer, RemoveToolTip, -1000

; Состояние клавиш: 0 - смотрим только вверх, 1 - смотрим только вниз на хвост
PD := 0, PF := 0, PJ := 0, PK := 0

Loop
{
    ; Включаем критический режим, чтобы Windows не смела тормозить цикл в момент спама
    Critical, On
    
    ; --- ЛЕВЫЙ (D) ---
    if (PD == 0) {
        PixelSearch, , , 1230, 147, 1285, 153, %ColorD%, 25, Fast RGB
        if (!ErrorLevel) {
            SendInput, {d down}
            PD := 1
        }
    } else {
        PixelSearch, , , 1250, 232, 1270, 242, %ColorD%, 30, Fast RGB
        if (ErrorLevel) { 
            PixelSearch, , , 1250, 232, 1270, 242, %ColorTail%, 50, Fast RGB
            if (ErrorLevel) {
                SendInput, {d up}
                PD := 0
            }
        }
    }

    ; --- ВНИЗ (F) ---
    if (PF == 0) {
        PixelSearch, , , 1415, 147, 1425, 153, %ColorF%, 25, Fast RGB
        if (!ErrorLevel) {
            SendInput, {f down}
            PF := 1
        }
    } else {
        PixelSearch, , , 1405, 232, 1430, 242, %ColorF%, 30, Fast RGB
        if (ErrorLevel) {
            PixelSearch, , , 1405, 232, 1430, 242, %ColorTail%, 55, Fast RGB
            if (ErrorLevel) {
                SendInput, {f up}
                PF := 0
            }
        }
    }

    ; --- ВВЕРХ (J) ---
    if (PJ == 0) {
        PixelSearch, , , 1577, 147, 1587, 153, %ColorJ%, 25, Fast RGB
        if (!ErrorLevel) {
            SendInput, {j down}
            PJ := 1
        }
    } else {
        PixelSearch, , , 1575, 232, 1595, 242, %ColorJ%, 30, Fast RGB
        if (ErrorLevel) {
            PixelSearch, , , 1575, 232, 1595, 242, %ColorTail%, 50, Fast RGB
            if (ErrorLevel) {
                SendInput, {j up}
                PJ := 0
            }
        }
    }

    ; --- ПРАВЫЙ (K) ---
    if (PK == 0) {
        PixelSearch, , , 1719, 147, 1759, 153, %ColorK%, 25, Fast RGB
        if (!ErrorLevel) {
            SendInput, {k down}
            PK := 1
        }
    } else {
        PixelSearch, , , 1735, 232, 1755, 242, %ColorK%, 30, Fast RGB
        if (ErrorLevel) {
            PixelSearch, , , 1735, 232, 1755, 242, %ColorTail%, 50, Fast RGB
            if (ErrorLevel) {
                SendInput, {k up}
                PK := 0
            }
        }
    }
    
    ; Возвращаем стандартный режим на микросекунду для стабильности потоков
    Critical, Off
    Sleep, -1
}
return

F2:: 
SendInput, {d up}{f up}{j up}{k up}
Reload  

F3:: 
SendInput, {d up}{f up}{j up}{k up}
ExitApp 

RemoveToolTip:
ToolTip
return