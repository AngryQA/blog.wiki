[AutoIT] ch3. Data Type
===
> AngryQA | 2014-10-20 월요일 오전 10:45 | 테스트 도구/AutoIT / 테스트 자동화 | [원본](http://bcyunkim.tistory.com/29)

출처 : [http://usboffice.kr](http://usboffice.kr/zbxe/auto_lecture/277/page/4)

수정 :  김진수

AutoIt 의 Data Type

AutoIt 의 Data Type 에 앞서 Data Type 이 무엇인지 먼저 알아보겠습니다.

Data Type 이란 한마디로 데이터의 구조를 정의하는 것입니다. 

대부분의 프로그래밍 언어에서는 숫자형(Integer), 논리형(Boolean), 문자형(String) 등이 있습니다.

그렇다면 AutoIt 에서는 어떨까요? 

Online Document 를 보니 'only one datatype called a Variant' 라고 나와있습니다.

**그렇습니다, AutoIt 에서는 'Variant' 라는 하나의 데이터 타입만 존재합니다.** 

  

물론 세부적으로는 위에서 열거한 것과 같은 String, Integer 등이 존재 합니다만~

굳이 코더가 이걸갖고 신경을 써야 하는 일이 없다는 거죠.

Data Type 을 이야기 하다보면 '변수' 에 대한 이야기를 빼놓을 수 없습니다.

  

프로그램 상에서는 수많은 데이터(값)들이 움직이고 변화되고 생성되는데 이러한 것들이 변화되기 위해서는 변수라는 그릇에 담겨 있어야 합니다. 

  

이러한 변수를 구조적으로 정의한 것이 위에서 알아본 Data Type 이지요

자세한 사항들은 Online Document 의 Language Reference 의 [Datatypes](http://www.autoitscript.com/autoit3/docs/intro/lang_datatypes.htm) 부분을 참고하시기 바랍니다.

AutoIt 의 변수 선언

굳이 변수를 선언해 주지 않아도 잘 돌아가지 않냐고 생각하는 분들이 있을것이며 변수선언이 무얼 하는건지 갸우뚱 하시는 분들도 있을껍니다. 

  

**변수선언이란 앞으로 내가 이러이러한 이름의 그릇을 갖고 다니겠다고 선언하는 것 입니다.**



위 에도 살짝 써놨지만 굳이 하지 않아도 별 문제 없을 법한 변수선언은 효율적으로 코딩/자원 관리를 하기 위해 필요한 요소중 하나 입니다. 

좋은 코딩은 Standard 에 가장 가까운 코딩이라고 저는 많이 생각하는 편입니다.

다음은 여러가지 변수선언의 예 입니다.





| 

1

2

3

4

 | 

    Dim $A

    Dim $B,$C

    Dim $D = 10

    Dim $E = "TEST"

 |





보시는 바와 같이 AutoIt 에서의 변수선언은 비베와 모양새가 닮아 있습니다. 

앞에 선언지시자 Dim 이 붙는 것이 같고 변수명 뒤에 Data Type 이 나오는 대신 변수라는 것을 알리기 위해 변수명 앞에 $가 붙었네요. 

이 이후에 이렇게 선언한 변수는 $A 와 같이 기재하여 사용할 수 있습니다.

무작정 따라해보자 - 초간단 연산기!

'계산기' 로 하려다가 연산기로 한 이유는 

문자열 값을 테스트 하는데 있어 계산기라는 말이 부적절하다는 판단하에서 입니다.

오늘도 어김없이 코드먼저 쏩니다 :D





| 

1

2

3

4

5

6

 | 

Dim $a, $b, $c

$a = InputBox("Variant 1", "Input the Number or String")

$b = InputBox("Variant 2", "Input the Number or String")

MsgBox (0, "Result - Number", $a * $b)

MsgBox (0, "Result - String", $a & $b)   

 |





1번 라인에서 우리가 사용할 변수를 a,b,c 로 선언합니다.

2~3 번 라인에서 a, b 변수에 사용자로부터 입력받은 값을 저장합니다.

InputBox 함수는 다음과 같은 형태를 갖습니다.





| 1 | 

InputBox ( "title", "Prompt" [, "Default" [, "password char" [, Width, Height [, Left, Top [, TimeOut]]]]] )

 |







Parameters




| 

title

 | 

입력박스의 타이틀

 |
| 

prompt

 | 

입력박스에 표시될 문자열

 |
| 

default

 | 

입력박스에 표시될 기본값

 |
| 

password char

 | 

[옵션] 입력되는 값이 그대로 표시되도 상관없다면 "" 나 " " 로(기본값), 이곳에 값을 지정하면 입력시 지정된 값으로 변환되어 보여짐(지정된 값음 문자 하나로 해야함, 보통 *)

 |
| 

width

 | 

[옵션] 입력박스의 넓이

 |
| 

height

 | 

[옵션] 입력박스의 높이

 |
| 

left

 | 

[옵션] 입력박스의 왼쪽 위치

 |
| 

top

 | 

[옵션] 입력박스의 상단 위치

 |
| 

timeout

 | 

[옵션] 해당 초 만큼 보여진 뒤 자동으로 닫힘

 |



좀 더 자세한 것들은 [레퍼런스](http://www.autoitscript.com/autoit3/docs/functions/InputBox.htm) 를 참고하세요

5 번 라인에서 $a 와 $b 의 곱셈 연산을 통해 숫자로 계산된 값을 MsgBox 로 보여줍니다.

6 번 라인에서 $a 와 $b 를 문자형으로 연산한 값을 MsgBox 로 보여줍니다.

  

감사합니다 :)