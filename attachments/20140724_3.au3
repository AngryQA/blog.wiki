#cs ----------------------------------------------------------------------------

    AutoIt Version 3.3.0
	Copyright(C)
    Author:±èÁø¼ö

#ce ----------------------------------------------------------------------------


;~ Switch ... Case

Dim $score
	$score = 97

Switch Int($score)

	Case 0 To 60

		MsgBox(0,"Your grade","Bad! Your grade is F")

	Case 61 To 70

		MsgBox(0,"Your grade","Sorry! Your grade is D")

	Case 71 To 80

		MsgBox(0,"Your grade","Cheer up! Your grade is C")

	Case 81 To 90

		MsgBox(0,"Your grade","Try some more! Your grade is B")

	Case Else

		MsgBox(0,"Your grade","Excellent! Your grade is A")

EndSwitch