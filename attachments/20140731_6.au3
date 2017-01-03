#cs ----------------------------------------------------------------------------

    AutoIt Version 3.3.0
	Copyright(C)
    Author:김진수

#ce ----------------------------------------------------------------------------

Dim $a
Dim $b
Dim $calculations


$a = 0
$b = 0
$calculations = run("c:\windows\system32\calc.exe")
Sleep(500)

$b = InputBox("Report", "변수 B에 넣을 값 설정", "")

If $b = 1 Then

	MsgBox(1, "계산", "시작!!")

	$b =10
	ControlSend("계산기", "", "[CLASS:#32770; INSTANCE:1]", ""&+$b)
	While $b >= 1
		ControlClick("계산기", "", "[CLASS:Button; INSTANCE:23]", "Left", 1)
		Sleep(100)
		ControlSend("계산기", "", "[CLASS:#32770; INSTANCE:1]", ""&+$b-1)
		$b = $b - 1
	WEnd

	ControlClick("계산기", "", "[CLASS:Button; INSTANCE:28]", "Left", 1)

	$a = WinGetText("[ACTIVE]")
	MsgBox(1, "calculations", "10+9+8+7+6+5+4+3+2+1="&+$a)
	ProcessClose($calculations)

Else

	MsgBox(1, "계산", "시작!!")

	$b = 10
	ControlSend("계산기", "", "[CLASS:#32770; INSTANCE:1]", ""&+$b)
	While $b >= 1
		ControlClick("계산기", "", "[CLASS:Button; INSTANCE:22]", "Left", 1)
		Sleep(100)
		ControlSend("계산기", "", "[CLASS:#32770; INSTANCE:1]", ""&+$b-1)
		$b = $b - 1
	WEnd

	ControlClick("계산기", "", "[CLASS:Button; INSTANCE:28]", "Left", 1)

	$a = WinGetText("[ACTIVE]")
	MsgBox(1, "calculations", "10-9-8-7-6-5-4-3-2-1="&+$a)
	ProcessClose($calculations)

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

