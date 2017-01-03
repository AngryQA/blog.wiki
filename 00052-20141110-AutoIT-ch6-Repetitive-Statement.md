[AutoIT] ch6. Repetitive Statement
===
> AngryQA | 2014-11-10 월요일 오전 10:54 | 테스트 도구/AutoIT / 테스트 자동화 | [원본](http://bcyunkim.tistory.com/52)

출처 : [http://usboffice.kr](http://usboffice.kr/zbxe/auto_lecture/281/page/4)

수정 : 김진수

반복문이란?

반복문이란 '특정한 작업을 원하는 만큼 여러번 수행할 수 있도록 해주는 것' 입니다.

조건문과 함께 프로그래밍을 할때 가장 많이 쓰이는 문법입니다.

AutoIt 에서의 반복문에는 아래와 같은 종류들이 있습니다, 

다른 프로그래밍 문법에서도 대부분 이와 같은 형태를 지니고 있습니다..







| 

1

2

3

4

5

 | 

 For...To...Step ... Next

 While...WEnd

 Do...Until

 With...Endwith

 For...In...Next

 |







For ... Next

가장 대표적인 반복문의 문법입니다. 

간단한 예제를 한번 볼까요?







| 

1

2

3

 | 

For $a=0 To 10

     MsgBox(0, "Loop Statements", $a)

Next

 |







1 번 줄에서 변수 a 값을 0 으로 초기화 해 놓고 

이것이 10 이 될때까지 1씩 증가시키는 반복문을 시작합니다.

만일 '증가'의 반복문이 아닌 '감소'의 반복문일 경우에는 





| 1 | 

For $a=10 To 0 Step -1

 |





  

과 같이 표현합니다.

  

Step 은 증감 및 증감의 단위를 나타내구요..

**For 문에서의 초기화 변수($a)는 Dim 을 이용해서 선언하지 않아도 자동으로 선언됩니다.**



2 번 줄은 이제껏 질리도록 봐온 메세지 상자를 띄우는 함수입니다.

3 번 줄에서 다시 1 번으로 돌아가라는 키워드 Next 가 나왔습니다.

해당 코드를 실행해보면 메세지 상자가 0 부터 10 까지의 메세지를 띄우는 것을 확인할 수 있습니다.

  

For 문에서의 초기화 변수는 본 코드에서 처럼 반복문 내부에서 실제적으로 사용되는 경우도 있고 단순히 반복을 위해서 사용되기도 합니다.



While ... WEnd

While ... WEnd 문은 조건이 만족되는 동안 반복을 수행하도록 하는 문법입니다. 역시나 예제를 보겠습니다.







| 

1

2

3

4

5

6

 | 

Dim $a

       $a = 0

       While $a 
##### Attachments(8)
- [20140731_3.au3](http://bcyunkim.tistory.com/attachment/cfile6.uf.24371A3E54601B1C310E51.au3)
- [20140731_2.au3](http://bcyunkim.tistory.com/attachment/cfile7.uf.2638DB3E54601B1A2DDC87.au3)
- [20140731_4.au3](http://bcyunkim.tistory.com/attachment/cfile22.uf.233FDA3E54601B1F1E23B0.au3)
- [20140731_5.au3](http://bcyunkim.tistory.com/attachment/cfile23.uf.2133833E54601B2234D3C6.au3)
- [20140731_1.au3](http://bcyunkim.tistory.com/attachment/cfile27.uf.233BAE3E54601B1129E2AD.au3)
- [20140731_6.au3](http://bcyunkim.tistory.com/attachment/cfile28.uf.234E273E54601B24049227.au3)
- [20140731_7.au3](http://bcyunkim.tistory.com/attachment/cfile28.uf.2433FD3E54601B2637C397.au3)
- [20140731_수업.pptx](http://bcyunkim.tistory.com/attachment/cfile25.uf.2149433E54601B0B0B3BE5.pptx)


#### Comments

뭔가 교육하실때와 다르게 좀 더 정리가 된 느낌이 드는군요

 [Beenbyoon](http://bcyunkim.tistory.com) | 2014-11-10 월요일 오후 10:24

--

그때는 짧은 시간에 요약하느라 내용이 좀 짤렸죠 ㅠㅡㅠ

 [일원동 너구리](http://bcyunkim.tistory.com) | 2014-11-10 월요일 오후 10:47

--
