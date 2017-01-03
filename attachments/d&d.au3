#cs ----------------------------------------------------------------------------

    AutoIt Version: v3.3.8.1
	파일 경로 출력기 V 1.0
    Author:김진수

#ce ----------------------------------------------------------------------------

#include <GUIConstantsEx.au3>
#include <WindowsConstants.au3>

Func Example()

	; Image Path
	$ImgLoad = "C:\mobile_top_logo.gif"
    ; Form Create
    Local $hGUI = GUICreate("이미지 파일 경로 출력기", 420, 100, -1, -1, -1, $WS_EX_ACCEPTFILES)
	;BKColor SET
	GUISetBkColor(0xE0FFFF)
	; Image Load
	$idPic = GUICtrlCreatePic($ImgLoad, 120, 120, 100, 100)

    ; Label Create
	Local $idMyedit = GUICtrlCreateEdit("이미지 파일 D&D", 10, 10, 400, 40, $WS_BORDER)




	; Always Top
	WinSetOnTop("이미지 파일 경로 출력기", "", 1)

    ; Drop Accepted
    GUICtrlSetState($idMyedit, $GUI_DROPACCEPTED)

    ; GUI SET
    GUISetState(@SW_SHOW, $hGUI)

	; Image POS SET
	GUICtrlSetPos($idPic, 300, 55, 97, 40)

    ; Event
    While 1
        Switch GUIGetMsg()
            ; GUI 창에서 드롭 이벤트가 발생
			Case $GUI_EVENT_DROPPED

                ; 끌어다 놓은 곳이 $idMyedit
                If @GUI_DropId = $idMyedit Then

                    ; $idMyedit == @GUI_DragFile
                    GUICtrlSetData($idMyedit, @GUI_DragFile)

                EndIf
            Case $GUI_EVENT_CLOSE
                ExitLoop
        EndSwitch
    WEnd

EndFunc

Example()