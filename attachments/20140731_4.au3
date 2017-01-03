#cs ----------------------------------------------------------------------------

    AutoIt Version 3.3.0
	Copyright(C)
    Author:±èÁø¼ö

#ce ----------------------------------------------------------------------------


;~ With ... EndWith

$oExcel = ObjCreate("Excel.Application")
$oExcel.visible =1
$oExcel.workbooks.add

With $oExcel.activesheet
	.cells(2,2).value = 1
	Sleep(3000)
	.range("A1:B2").clear
EndWith

$oExcel.quit