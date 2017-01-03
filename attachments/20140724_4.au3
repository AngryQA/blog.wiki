#cs ----------------------------------------------------------------------------

    AutoIt Version 3.3.0
	Copyright(C)
    Author:김진수

변수 b가 1이면 451-8456 동작이
변수 b 가 2이면 8456-451이 동작하도록 작성해 주세요
#ce ----------------------------------------------------------------------------

Dim $b
$b = InputBox("Report", "변수 B에 넣을 값 설정", "")

If $b = 1 Then
run("c:\windows\system32\calc.exe")
	Sleep(500)
	MsgBox(1, "계산", "시작!!")
		ControlClick("계산기", "", "[CLASS:Button; INSTANCE:4]", "Left", 1)
;~ 			Sleep(500)
		ControlClick("계산기", "", "[CLASS:Button; INSTANCE:10]", "Left", 1)
;~ 			Sleep(500)
		ControlClick("계산기", "", "[CLASS:Button; INSTANCE:5]", "Left", 1)
;~ 			Sleep(500)
		ControlClick("계산기", "", "[CLASS:Button; INSTANCE:22]", "Left", 1)
;~ 			Sleep(500)
		ControlClick("계산기", "", "[CLASS:Button; INSTANCE:9]", "Left", 1)
;~ 			Sleep(500)
		ControlClick("계산기", "", "[CLASS:Button; INSTANCE:4]", "Left", 1)
;~ 			Sleep(500)
		ControlClick("계산기", "", "[CLASS:Button; INSTANCE:10]", "Left", 1)
;~ 			Sleep(500)
		ControlClick("계산기", "", "[CLASS:Button; INSTANCE:15]", "Left", 1)
;~ 			Sleep(500)
		ControlClick("계산기", "", "[CLASS:Button; INSTANCE:28]", "Left", 1)
		dim $a
		$a = WinGetText("[ACTIVE]")
	MsgBox(1, "My number", "451-8456="&+$a)

Else
	run("c:\windows\system32\calc.exe")
	Sleep(500)
	MsgBox(1, "계산", "시작!!")
		ControlClick("계산기", "", "[CLASS:Button; INSTANCE:9]", "Left", 1)
;~ 			Sleep(500)
		ControlClick("계산기", "", "[CLASS:Button; INSTANCE:4]", "Left", 1)
;~ 			Sleep(500)
		ControlClick("계산기", "", "[CLASS:Button; INSTANCE:10]", "Left", 1)
;~ 			Sleep(500)
		ControlClick("계산기", "", "[CLASS:Button; INSTANCE:15]", "Left", 1)
;~ 			Sleep(500)
		ControlClick("계산기", "", "[CLASS:Button; INSTANCE:22]", "Left", 1)
;~ 			Sleep(500)
		ControlClick("계산기", "", "[CLASS:Button; INSTANCE:4]", "Left", 1)
;~ 			Sleep(500)
		ControlClick("계산기", "", "[CLASS:Button; INSTANCE:10]", "Left", 1)
;~ 			Sleep(500)
		ControlClick("계산기", "", "[CLASS:Button; INSTANCE:5]", "Left", 1)
;~ 			Sleep(500)
		ControlClick("계산기", "", "[CLASS:Button; INSTANCE:28]", "Left", 1)
		dim $a
		$a = WinGetText("[ACTIVE]")
	MsgBox(1, "My number", "8456-451="&+$a)
EndIf

Switch Int($a)
	Case -10000 To -1
		MsgBox(0, "calculations", "Case -10000 To -1")
	Case 0 To 60
		MsgBox(0,"calculations","Case 0 To 60")
	Case 61 To 70
		MsgBox(0,"calculations","Case 61 To 70")
	Case 71 To 80
		MsgBox(0,"calculations","Case 71 To 80")
	Case 81 To 90
		MsgBox(0,"calculations","Case 81 To 90")
	Case Else
		MsgBox(0,"calculations","Else")
EndSwitch