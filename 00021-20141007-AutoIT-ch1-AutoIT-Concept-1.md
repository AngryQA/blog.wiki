[AutoIT] ch1. AutoIT Concept 1
===
> AngryQA | 2014-10-07 화요일 오후 1:52 | 테스트 도구/AutoIT / 테스트 자동화 | [원본](http://bcyunkim.tistory.com/21)

출처 : [http://usboffice.kr](http://usboffice.kr/zbxe/auto_lecture/254/page/4)

수정 : 김진수

  

-. 인터넷에 있는 오토잇 강좌를 내 방식대로 이해하기 쉽게 수정하여 설명하도록 하겠습니다.

총 6회 분량으로 연재할듯 하며 필요한 샘플코드는 첨부하여 이해를 돕도록 하겠습니다 :)

AutoIt 이란?

제가 처음 접했을 때의 느낌은 상당히 '[비주얼베이직](http://rd.naver.com/i:1000000229/c:48413?http://100.naver.com/100.nhn?docid=719524) 스럽다' 라는 것 이었습니다. 비베를 접해보신 분이라면 AutoIt 은 비베의 사촌 쯤 된다고 생각하시면 될껍니다.

그렇다면 과연 AutoIt 으로는 무엇을 할 수 있을까요?



*   윈도우/도스 실행 파일을 실행합니다.

*   키 입력을 제어합니다 (대부분의 키보드 레이아웃을 지원)

*   마우스 움직임/클릭을 제어합니다

*   윈도우 창의 이동, 크기 변화, 제어

*   윈도우 창 내의 컨트롤들과의 연동

*   클립보드 상의 텍스트 데이터를 이용한 작업

*   레지스트리를 이용한 작업

  

위의 기능들을 보시면 알겠지만 오토잇의 경우 뭔가 JAVA 나 C# 같이 프로그램 제작보다는 매크로 제작에 특화되어있다는걸 알 수 있다.

  

**오토잇은 테스트 전체를 자동화 한다기 보다는 반복작업의 편의성을 위하여 사용한다.**

**상당히 중요한 부분입니다. **

**오토잇으로 테스트 전반을 자동화 하겠다는 생각은 오토잇 교육 초반부에서 버리셔야합니다.**

AutoIt 을 설치해보자!

1\. 먼저 AutoIt 을 [다운](http://www.autoitscript.com/cgi-bin/getfile.pl?autoit3/autoit-v3.2.2.0-setup.exe) 받습니다 (AutoIt 의 [라이센스](http://www.autoitscript.com/autoit3/docs/license.htm)는 Free 입니다).

2\. 다운받은 설치 파일을 실행하면 일반적으로 AutoIt 은 다음과 같은 경로/레지스트리로 설치 될 것입니다.

- File![](https://lh4.googleusercontent.com/ljAhVEtUnWuCgTIoVm8b4eFs0qr8M_tKwxfvOYLH5PehsqeWyDYtxexCimRlxwAD6OOABYVA2FPvsCQAOQa3QI6PIwqwIw6vKsIqK-PHToeCB-mtbAfSZoDzvuOnGMeo0Q)



- Registry  ![](https://lh6.googleusercontent.com/BjHKSsw9DK9-pfFfKznBXK7BOr_bgSEYt6sT4i8rTpqv4_D8Rw1c5YbZMPWxnJiKHX6P3k7eeFQTJjm1RDlnJd71-t-1rYutBk6VPVobXp7g9-iExKPlU98VV8lsQG3YAg)

설치를 진행하고 나면 위의 테이블과 같은 파일들이 생겨났을 겁니다.

맨 먼저 ~AutoIt3SciTE 폴더안의 SciTE.exe 를 실행합니다. 

위에도 써있지만 요놈은 .au3 를 작성할 수 있도록 해주는 스크립트 에디터 입니다. 

AutoIt 에서 기본적으로 제공하고 있는거구요. 

홈페이지를 보니 다른 에디터들도 사용할 수 있다고 합니다. (Ex : [Textpad,](http://www.textpad.com/)[Crimson Editor,](http://www.crimsoneditor.com/)[PSPad](http://www.pspad.com/))

다른 에디터의 사용해보지 않았지만 추천하지 않습니다.

그 이유는 사실 작고 가벼우면서도 색깔을 이용한 문법 강조, 

키워드 자동완성 같은 기능들이 모두 제공되기 때문에 다른 에디터의 필요성을 느끼지 않습니다.

![](https://lh3.googleusercontent.com/1YhpgKfdwlMBvAvvr9dCfDHQ_CJ72q-XAEoL-RzzhN8KULMkv7rk95jyDz-Xtppu_MXV4cPd8014guT5FoR8_MF71LdtSTnzyjJF_3bYR4mRcoBF_KtgVPpBplqeEZB3UQ)

SciTE 의 모습

무작정 따라해보자 - Hello, World!

프로그래밍에 관심이 있어 관련 서적이나 강좌를 조금이라도 뒤져보신 분이라면, 'Hello, World!' 가 무엇을 의미하는지 아실껍니다.

'Hello, World!  =  이제 슬슬 시작합니다'

이런 공식이 있는거지요; SciTE 에서 아래의 코드를 타이핑 해 봅시다.

 **





[Colored By **Color Scripter**™](http://prev.kr/app/ColorScripter)





| 

1

2

 | 

    ; This is my first script

    MsgBox(0, "My First Script!", "Hello World!")

 |





** 

꼴랑 두 줄 인데다 사실 실제로 동작에 관여한 줄은 두번째 줄 뿐입니다. 

  

각 줄의 의미를 알아볼까요.

1 번 줄은 주석 줄 입니다. 

주석이란 해당 부분에 대한 설명입니다. 

';' 로 시작하면 그 다음 글자부터 그 줄이 끝날때까지의 문자는 프로그램의 동작에 아무런 영향을 끼치지 않습니다. 

단지 코드를 쉽게 이해하거나 기타의 정보를 기재하기 위해 존재하는 부분이죠.

2 번 줄에서 우리가 처음으로 사용한 함수가 나왔습니다.

'MsgBox()' 가 그것인데요, 이건 화면에 메세지 창을 보여주는 함수입니다.

기본형식은 다음과 같습니다.





[**Colored By Color Scripter™**](http://prev.kr/app/ColorScripter)





| 1 | 

    MsgBox ( flag, "title", "text" [, timeout] )

 |





함수는 일반적으로 '함수명(파라미터1, 파라미터2, ... , 파라미터x)' 와 같은 형식을 갖습니다.

MsgBox 의 파라미터들에 대해서 알아볼까요?

Parameters




| 

flag

 | 

메세지 상자의 타입을 결정합니다

 |
| 

title

 | 

메세지 상자의 타이틀

 |
| 

text

 | 

메세지 내용

 |
| 

timeout

 | 

[옵션] 메세지 상자를 해당 시간만큼 표시한 뒤 자동으로 닫습니다(단위 : 초)

 |



title, text, timeout 은 알겠는데 flag 에 대해서 좀 더 자세한 내용이 필요할 것 같죠?

이쯤에서 AutoIt 기본 함수들의 Reference 문서를 보면서 직접 알아보는 방법을 익혀야 겠습니다.

AutoIt 사이트의 [Online Documentation](http://www.autoitscript.com/autoit3/docs/) 에 보면 우리가 참고해야 할 많은 것들이 꼬부랑 글씨로 쓰여있습니다.

그중에서도 지금 보려 하는건 [Function Reference](http://www.autoitscript.com/autoit3/docs/functions.htm) 부분이구요. 클릭하셨다면 과감하게 '즐겨찾기' !!

Function Reference 는 AutoIt 제공 기본 함수들이 알파벳 순으로 정리되어 있는 페이지 입니다. Ctrl + F 로 MsgBox 를 검색하는 방법도 있지만 일단은 어떤 함수들이 있는지 스크롤을 내리면서 구경해 봅시다.

스크롤을 쭉쭉쭉 쭉쭉~ 내리다가 MsgBox 를 발견하셨다면 클릭해보세요 :D

좀 전에 위에서 제가 설명해 드렸던 코드와 내용들이 짠하고 나타날껍니다. 그리고 그 밑에 flag 에 대한 세부적인 내용들이 나와있습니다.

모든 함수들은 위와 같은 방법으로 찾아볼 수 있습니다. 또한 함수의 이름들이 굉장히 직관적이어서 스크롤 몇번 하다보면 금새 원하는 함수를 찾아낼수도 있습니다.

  

감사합니다 :)

#### Comments

오토잇 활용도가 높죠..

 [Beenbyoon](http://bcyunkim.tistory.com) | 2014-10-07 화요일 오후 11:35

--

확실히 반복작업에는 좋음 :)

 [일원동 너구리](http://bcyunkim.tistory.com) | 2014-10-08 수요일 오전 9:53

--
