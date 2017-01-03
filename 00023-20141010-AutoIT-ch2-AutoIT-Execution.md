[AutoIT] ch2. AutoIT Execution
===
> AngryQA | 2014-10-10 금요일 오후 4:22 | 테스트 도구/AutoIT / 테스트 자동화 | [원본](http://bcyunkim.tistory.com/23)

출처 : [http://usboffice.kr](http://usboffice.kr/zbxe/auto_lecture/274/page/4)

수정 : 김진수

AutoIt 을 실행해보자!

AutoIt 스크립트를 실행하는 방법은 여러가지가 있습니다. 

일단 컴퓨팅 환경에 [SciTE](http://www.autoitscript.com/autoit3/scite/main.php)가 설치되었다는 가정하에 저는 에디터를 이용한 실행방법에 대해 말씀드리고자 합니다.

일반적으로 프로그램의 세계에서 코딩이라는 작업이 끝나면 [**Compile(컴파일)**](http://kin.naver.com/db/detail.php?d1id=1&dir_id=10104&eid=Am2qIRNppsXnJxtmNAtUFtkPDGuPoG2T&qb=Y29tcGlsZSBidWlsZA==) 이라는 작업을 하여 코더가 작성한 코드를 컴퓨터가 인식할 수 있는 형태로 가공합니다.

  

AutoIt 스크립트 또한 예외가 아니구요.

  

이 컴파일 이라는 걸 하는 방법은 다음과 같습니다

   * 스크립트가 au3 파일로 저장되어 있어야 합니다.

Tools > Compile      혹은      Ctrl + F7               **이왕이면 단축키를 익혀두는것이 좋습니다.**

컴파일 작업을 수행해보면 스크립트가 저장돼있는 경로에 같은 파일명으로 .exe 파일이 생성된것을 볼 수 있습니다.

실행했을때 메세지 상자가 보인다면 제대로 하신거구요

그런데 매번 이런 컴파일 - 실행 을 통해서 확인하기가 번거로우므로 스크립트 코드를 완성한 뒤 릴리즈 전까지 우리는

Tools > Go      혹은      F5

를 사용하도록 하겠습니다. 

  

Go/F5 는 exe 파일을 만드는 과정없이 바로 결과를 보여주기만 하는 메뉴입니다.

실행/Go/F5 를 누르다 보면 보게 될 장면이 있습니다. 

  

바로 출력창 입니다. 

  

출력창은 컴파일 결과 / 실행 결과를 보여주기도 하며 때에 따라서 문법적 오류가 일어난 부분을 보여주기도 합니다.

개별적으로 문법적 오류만을 체크하고 싶다면 Tools > Go 밑의 SyntaxCheck Prod 메뉴를 이용하면 됩니다.

  

  

무작정 따라하기 - 윈도우를 띄워보자!





[Colored By **Color Scripter**™](http://prev.kr/app/ColorScripter)





| 

1

2

3

4

5

6

7

8

9

 | 

1    #include 

2    GUICreate ("Hello, World!")

4    GUISetState (@SW_SHOW)

5

6    While 1

7        $msg = GUIGetMsg()

8        If $msg = $GUI_EVENT_CLOSE Then ExitLoop

9    Wend

 |







한줄씩 설명하도록 하겠습니다.

in·clude

〔![](https://lh3.googleusercontent.com/FCNfL-g51qlio37wkW6luYaeKjPlJfo98wIV0qeKU21tBWfjMslxwUimOQ65qZo7m0yHAcrXeetPrZKj7iKlSJGpnlFZWqO5OF5ZhRu3Du79DU9TjlebPCkqdLvinicFEw)![](https://lh6.googleusercontent.com/7U2e0WkM7Ku4q4BigK2hRyc_PkDWTUuWfrHF0VtmBHyAROYH86wXWI41Daew8UugTxOwNx8h8p9ZVw4BpEUJLQ_zj7_OkkJLQ40NeaEerH4i1kBDzVKkSbJdzWAxRpp2nA)![](https://lh3.googleusercontent.com/K0g7YtVekP53A2NDjfJ9YeGnQd6AxbMKAwUen01VMpWmdIhcEDXuCjVuhnBxalZ5RoWTOglMwe96XqvPk1KlyMDZgi7p23iaRtNBef9ThwbxfTa-vJ5L9oabUVTU7PfCVQ)![](https://lh3.googleusercontent.com/AmUOanFVqnccrkDdgO9v5tsXGrL7QC5zxZAUVHYLQKv7m4zQW-sqgwNuCtAVa81GdsEgFSTZbJQxbVRyH8-0hjaPMo6vPrGsLoCX3yLE9Pmrl-gIlt7A86f1TyK7Zb6jXw)![](https://lh6.googleusercontent.com/ewVpN9lAibhJIOCVDPoRyKaIoOo1Wq6gJFfdfz2Aj2H43ikzLV5wKxqUTTqGj4h9ChrIw9FWoFGrEJr0aYy1vozmb8VAwisoAi7jLw1re56921ZdplyqCsBqR7swlzWOTw)![](https://lh5.googleusercontent.com/jkFutIoWu2j6mhaqSDivr0HG1i-W8yhSKoXnqCtmGe6oCJJfGi_xfBq19tiWBFsmI1yKbtOXfDXtwCZwkPBCHdAIfx1Sg0cmgcj1HS8N12ZwtxuEQQBt_212xZ6CsRhqGg)![](https://lh6.googleusercontent.com/_WZQ4cY49s-ZwWv2fPN-qSc3wN7PJQqUqMQPQLQsH-4vfmwFhTOw2dvqJmxKHxaqktrRRkDTqPcNSzK751b0ye4JD5zy65BooQADBOILKzDjkH24tLj4H-1HsgB-uIqFcQ)〕〔L 「안에 가두다」의  뜻에서〕 vt. (opp. exclude)

; 넣다, (전체의 일부로서) 포함시키다, 끼우다;계산하다



[GUI](http://rd.naver.com/i:1000000229/c:55582?http://100.naver.com/100.nhn?docid=717584) 는 Graphical User Interface 의 약자이구요.

우리가 보는 윈도우, 버튼, 마우스 등등의 것들을 통칭 GUI 라고 부른답니다.

1번 라인은  안의 GUIConstants.au3 를 포함시키겠다는 의미죠.

  

AutoIt 에서 GUI 를 이용한 프로그래밍을 하기 위해선 맨 윗줄을 무조건 1번 라인과 같이 채워줘야 합니다.

왜 이런짓을 해야하는지는 '공통적으로 필요한 부분을 만들어두고 필요할때마다 포함시켜 쓰기위해서' 라고 가볍게만 알고 넘어가도록 하겠습니다.

3~4번 라인에는 GUI 요소를 만들고 그 상태를 지정하는 함수들이 보이네요. 

이전 강좌에서도 말씀드렸다시피 함수들이 이름이 매우 직관적입니다

GUICreate 함수는 대충 이렇게 생겼습니다.







| 1 | 

    GUICreate ( "title" [, width [, height [, left [, top [, style [, exStyle [, parent]]]]]]] )

 |





Parameters




| 

title

 | 

윈도우 창 제목

 |
| 

width

 | 

[옵션] 윈도우의 넓이

 |
| 

height

 | 

[옵션] 윈도우의 높이

 |
| 

left

 | 

[옵션] 윈도우 창의 화면상에서의 왼쪽 위치, 기본값은 -1 이며 화면 중앙에 표시

 |
| 

top

 | 

[옵션] 윈도우 창의 화면상에서의 상단 위치, 기본값은 -1 이며 화면 중앙에 표시

 |
| 

style

 | 

[옵션] 윈도우의 스타일을 정의, [GUI Control Styles Appendix](http://www.autoitscript.com/autoit3/docs/appendix/GUIStyles.htm) 참조

기본값은 -1 ($WS_MINIMIZEBOX + $WS_CAPTION + $WS_POPUP + $WS_SYSMENU)

몇가지 스타일은 항상 포함 ($WS_MAXIMIZEBOX 나 $WS_SIZEBOX 의 스타일이 포함될 경우$WS_CLIPSIBLINGS + $WS_SYSMENU도 포함됨)

 |
| 

exStyle

 | 

[옵션] 윈도우의 기본 스타일 외 확장 스타일 정의, [Extended Style Table](http://www.autoitscript.com/autoit3/docs/functions/GUICreate.htm#Extended%20Style%20Table) 참조

기본값은 -1

 |
| 

parent

 | 

[옵션] 이미 존재하고 있는 윈도우의 핸들값

-> 해당 윈도우의 자식 윈도우로 윈도우를 생성한다

 |







| 1 | 

    GUISetState ( [flag [, winhandle]] )

 |





Parameters




| 

flag

 | 

[옵션]

@SW_SHOW = 기본값, 윈도우를 화면에 표시합니다

@SW_HIDE = 윈도우를 숨깁니다

@SW_MINIMIZE = 윈도우를 최소화

@SW_MAXIMIZE = 윈도우를 최대화

@SW_RESTORE = 윈도우 최소화를 되돌립니다

@SW_DISABLE = 윈도우를 비활성화

@SW_ENABLE = 윈도루을 활성화

@SW_LOCK = 윈도우가 다시 그려지지 않도록 잠금

@SW_UNLOCK = 윈도우가 다시 그려지도록 허용

 |
| 

winhandle

 | 

[옵션] GUICreate 함수에서 반환된 윈도우 핸들값 (기본값은 바로 이전에 사용된 윈도우 핸들값)

 |



6~9 번 라인은 윈도우가 만들어지고 나서 그것이 계속해서 동작하도록 유지해주는 부분입니다.

만일 6~9번 라인을 삭제하고 실행한다면 윈도우를 화면에 그리고 나서 프로그램이 종료가 되고 윈도우가 사라지니까 화면엔 뭐가 휙 하는 잔상만 보여질껍니다.

그 래서 while 이라는 반복문을 통해서 GUIGetMsg() 함수를 실행(6번 라인)되어 윈도우에서 일어나는 이벤트 (최소화, 최대화, 종료 등등) 들을 감시(7번 라인)하다가 종료이벤트가 발생하면 반복문을 종료(8번라인) 하도록 하는 부분이 필요한거죠

코드 부분에 표시된 링크를 눌러보시면 각각 함수들의 flag 와 Parameter, style 등등을 알 수 있을 겁니다.

  

복잡하고 장황하게 설명했지만 이번 장에서는 컴파일만 성공하셨다면 성공입니다 :)

  

감사합니다.

 