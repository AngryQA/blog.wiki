#cs ----------------------------------------------------------------------------

    AutoIt Version 3.3.0
	Copyright(C)
    Author:±èÁø¼ö

#ce ----------------------------------------------------------------------------

;~ Select ... Case

Dim $score

	$score = 97

    Select

		Case $score <= 60

        	MsgBox(0,"Your grade","Bad! Your grade is F")

    	Case $score > 60 AND $score <= 70

        	MsgBox(0,"Your grade","Sorry! Your grade is D")

    	Case $score > 70 AND $score <= 80

        	MsgBox(0,"Your grade","Cheer up! Your grade is C")

    	Case $score > 80 AND $score <= 90

        	MsgBox(0,"Your grade","Try some more! Your grade is B")

    	Case $score > 90

        	MsgBox(0,"Your grade","Excellent! Your grade is A")

	EndSelect