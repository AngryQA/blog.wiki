[AutoIT] ch5. Conditional Statement
===
> AngryQA | 2014-10-20 월요일 오전 11:43 | 테스트 도구/AutoIT / 테스트 자동화 | [원본](http://bcyunkim.tistory.com/31)

출처 : [http://usboffice.kr](http://usboffice.kr/zbxe/auto_lecture/281/page/4)

수정 : 김진수



이번시간에는 조건문(Conditional Statements)에 대해서 알아보고자 합니다.





조건문이 뭐에요?

간단하게 말하자면 **'조건을 걸어서 그 조건이 만족되었는지 아닌지의 여부에 따라 다른 행동을 하게 해주는 것' **

이라고 생각하시면 될것 같습니다. 



그렇다면 조건문은 어떻게 생겼을까요?

  

먼저 AutoIt 에서 사용되는 조건문의 종류에 대해서 알아봐야 겠네요. 

대부분 가장 대표적인 조건문 하나만 알면 많은 조건문제가 해결될수 있긴 하지만 각각의 상황에 따라서 효율적으로 조건문을 사용하기 위해서는 각각의 특징과 쓰임새를 알아두는게 좋습니다





| 

1

2

3

 | 

    If... Then ... Else

    Select ... Case

    Switch ... Case

 |







If... Then ... Else

위에서 말씀드린 조건문 중 가장 대표적인 놈이 바로 이 놈입니다. 어떻게 쓰는지 알아볼까요?





| 

1

2

3

4

5

6

7

 | 

    Dim $a

    $a = 1

    If $a = 1 Then

        MsgBox(0,"Conditional Statements","a is 1")

    else

        MsgBox(0,"Conditional Statements","a isn't 1")

    endIf

 |







*1~2 줄에서 변수 a 에 1 이라는 숫자를 집어넣습니다.

  

*3 줄에서 a 라는 변수가 1 인지 (만일 a 가 1 이면) 조건을 검사하구요. 

(이때 a 와 1 을 비교하는데에는 수많은 연산자들이 쓰일수 있습니다. 

사용되는 연산자들은 [온라인문서](http://www.autoitscript.com/autoit3/docs/intro/lang_operators.htm) 를 참고하시기 바랍니다)

  

*4 줄에서 조건이 참일 경우 수행할 액션이 나옵니다. 

여기서는 'a is 1' 이라는 메세지박스를 띄우구요.

만일 조건이 참일 경우만 생각한다면 코드는 5 줄에서 끝날수도 있습니다. 

  

*5 줄에 else 대신 7줄의 endIf 를 쓰면 되지요.

else 부분(5~6 줄)은 조건이 만족되지 못했을때 수행되는 액션으로 Optional 입니다. 

없더라도 If 문이 에러가 나거나 하진 않는 답니다 :D 

  

*5 줄에서 else (조건이 만족되지 않았으면) 로 인해 6 줄을 수행합니다.

조건의 참, 거짓 여부에 따라 다음과 같은 순서로 동작이 이루어지지요.

참 : 1-2-3-4-7                           

거짓 : 1-2-3-5-6-7



Select ... Case

학교에서 시험 성적에 따라 학점을 매긴다고 가정해봅시다. 

60 점이하는 F, 60~70 은 D, 70~80 은 C, 80~90 은 B, 90 이상은 A.

  

이러한 경우를 If~Then 문으로 작성한다면 학생의 점수를 변수 $score 로 봤을때 $score 하나를 엄청나게 비교해야 겠죠;

이런때를 위해서 Select ... Case 문이 존재하게 됩니다. 역시 어떻게 쓰는지 알아보겠습니다.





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

10

11

12

13

14

 | 

    Dim $score

    $score = 97

    Select 

        Case $score  60 AND $score  70 AND $score  80 AND $score  90

            MsgBox(0,"Your grade","Excellent! Your grade is A")

    EndSelect

 |







무언가 다닥다닥 쓰여있지만 알고보면 정말 간단한겁니다 :D



*1~2 줄에서 score 변수에 점수를 넣어두고요.

  

*3 줄에서 Select 문의 시작을 알립니다.

  

*4~5 줄은 점수가 60 이하 일 경우 F 라는 메세지를 띄우는 부분,

  

*6~7 줄은 점수가 60 초과, 70 이하 일 경우 D 라는 메세지를 띄우는 부분,

  

*8~9 줄은 점수가 70 초과, 80 이하 일 경우 C 라는 메세지를 띄우는 부분,

  

*10~11 줄은 점수가 80 초과, 90 이하 일 경우 B 라는 메세지를 띄우는 부분,

  

*12~13 줄은 점수가 90 이상 일 경우 A 라는 메세지를 띄우는 부분이지요.

만일 하나 이상의 조건에 참이 될 경우 제일 먼저 기재된 조건의 액션만 실행됩니다.



딱 보면 아시겠죠? 

그런데 여기보니 새로운게 보입니다. 

바로 'AND 연산자' 이죠.

AND 는 조건과 조건을 연결시켜줍니다. 

하나의 조건문에서 여러가지 조건을 걸어야 할경우 AND 나 OR 연산자가 쓰이죠.

A AND B 는 A 와 B 조건 모두를 만족시켜야 하는 것으로 

어느 하나라도 조건이 만족하지 못하면 결과는 거짓이 됩니다.

A OR B 는 A 와 B 조건 둘 중 하나만 만족시키면 결과가 참이 되는 거죠.

마찬가지로 연산자 부분의 온라인 문서를 보면 아주 잘 나와 있습니다

  

  



Switch ... Case

Switch ... Case 는 Select ... Case 문과 거의 동일하다고 보시면 됩니다. 

일단 코드를 본 뒤 차이점을 알아볼까요?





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

10

11

12

13

14

 | 

    Dim $score

    $score = 97

    Switch Int($score)

        Case 0 To 60

            MsgBox(0,"Your grade","Bad! Your grade is F")

        Case 61 To 70

            MsgBox(0,"Your grade","Sorry! Your grade is D")

        Case 71 To 80

            MsgBox(0,"Your grade","Cheer up! Your grade is C")

        Case 81 To 90

            MsgBox(0,"Your grade","Try some more! Your grade is B")

        Case Else

            MsgBox(0,"Your grade","Excellent! Your grade is A")

    EndSwitch

 |







새로운걸 찾아볼까요?

일단은 3번 줄에서 비교할 대상이 Switch 문 바로 옆에 한번 왔고,

각각의 Case 에서 점수의 범위를 AND 연산자를 이용한 다중 조건이 아닌 말 그대로 범위로 지정했군요,

마지막으로 12 줄의 Case Else 와 같이 위의 Case 중 어디에도 걸리지 않으면 이라는 If 성격의 조건이 있구요.

만약 아무 조건에도 만족되지 않았고 Case Else 문도 없다면 Switch 문 안의 어느 액션도 실행되지 않습니다.

  

감사합니다 :)

  

[20140718_수업.pptx](./attachments/20140718_수업.pptx)

  

[20140724_1.au3](./attachments/20140724_1.au3)

  

[20140724_2.au3](./attachments/20140724_2.au3)

  

[20140724_3.au3](./attachments/20140724_3.au3)

  

[20140724_4.au3](./attachments/20140724_4.au3)

 
##### Attachments(5)
- [20140724_1.au3](http://bcyunkim.tistory.com/attachment/cfile1.uf.2625E443544475C0229A04.au3)
- [20140724_3.au3](http://bcyunkim.tistory.com/attachment/cfile2.uf.2725D043544475C523A922.au3)
- [20140724_2.au3](http://bcyunkim.tistory.com/attachment/cfile23.uf.25319343544475C309B875.au3)
- [20140724_4.au3](http://bcyunkim.tistory.com/attachment/cfile25.uf.2622B343544475C62ACFBC.au3)
- [20140718_수업.pptx](http://bcyunkim.tistory.com/attachment/cfile5.uf.2425ED43544475BC2190B6.pptx)


#### Comments

글 잘봤습니다 세미나때도 좋았는데 정리하시니까 더 좋네요!

 [Beenbyoon](http://beenbyoon.tistory.com) | 2014-10-20 월요일 오후 5:32

--

이히히히히 감사!

 [일원동 너구리](http://bcyunkim.tistory.com) | 2014-10-20 월요일 오후 5:37

--
