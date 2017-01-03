Exploratory testing
===
> AngryQA | 2014-11-17 월요일 오후 5:10 | QA/QA 용어 | [원본](http://bcyunkim.tistory.com/54)

네이버 테스팅 카페에서 그냥 복붙 한거 입니다.

이해하기 쉽게 적어놔서 한번 올려놔봐요

====================================================================================================

탐색적 테스팅에 대해서 얼마나 생각해 보셨나요..

흔히 별다른 문서 없이 생각이 흘러가는데로.. 가지고 있는 지식을 바탕으로.. 가지를 칠수 있는 방향대로..

진행해 나가는 것이라고 생각하실 수도 있는데..

잘 정의된 방법론에서는 이것을 Tour에 비유하여 설명하고 있습니다.

이 말은 우리가 여행을 다닐때.. 어떤 목적과 방법으로 여행을 하는가에 따라 그 여행은 완전히 틀려 지는것과 같습니다.

예를들어.. 갑순이는 파리에 가서 모든 주요 여행지를 다 둘러 보기를 원하고.. 갑돌이는 루브르 박물관을 꼼꼼히 살펴보길를 원할때 두명의 경로와 내용이 달라지는 것 처럼..

여기 이런 컨셉을 잘 정리해 놓은 내용이 있어서 가지고 왔습니다.

여러분들도.. 업무에서 탐색적 테스팅을 하실때 그때 그때의 시간, 목적, 내용 등을 고려하셔서 알맞은 여행을 골라 떠나 보심이..

@간단히 해석이 아닌 주석을 붙여 보려고 노력했는데..되는데 까지 해보다 저장 할 생각입니다. ^^;

시간 되시는 분께서 덧붙여 주시면 감사~! ㅎㅎ.

_**1) Landmark Tour**_



**Idea:** Pick the most important features of your application and execute them in different orders. The landmark tour is not meant to be just testing the main functionality. This can and should be done by automated test. What an automated test cannot do is to put many features into all possible sequence orders. The goal of the landmark tour is thereby to test that the main features of an application work together in different orders.

가장 중요한 기능만을 골라서 다른 순서로 실행해 보는 방법입니다. 일반적으로 이런 주요 기능은 대부분 자동화 되어있기 마련인데..이렇게 자동화를 시켜 놓으면 항상 같은 순서로만 실행되어서 다른 순서로 주요 기능을 수행했을때 발생될수 있는 문제를 놓칠수도 있다. 뭐 그런것을 도시의 주요 관광지 돌듯 매번 다드게 돌아 다니면서 확인해 보자는 것입니다.

 



_**2) Intellectual Tour**_

**Idea:** The intellectual tour is used to ask the software really hard questions. James Whittaker gives some questions as guidance for the intellectual tour: "How do we make the software work as hard as possible? Which features will stretch it to its limits? What inputs and data will cause it to perform the most processing? Which inputs might fool its error-checking routines? Which inputs and internal data will stress its capability to produce any specific output?"

 

이건 똑똑하게 여행하자..다시 말해서 특정 도시를 아주 상세히 아는 사람이 여행하는 방법입니다. 어딜가면 물건이 싸고 어딜가면 예쁜 여자가 많고, 어디 골목길로 가면 빠르고 등등을 잘 아는 사람이 스마트 하게 여행할수 있죠. 테스터도 해당 제품을 구석 구석 주요 내용을 문제가 생길만한..있을만한..가봐야할만한 곳을 잘알고 있는 사람이 자신의 지식에 바탕에서 테스트하는 것입니다.

_**3) Back-alley Tour**_

**Idea:** The back alley tour is run for features which users hardly use during their daily work. This does not mean that these features are not important, quite the contrary, for example hopefully users never have to use features like data recovery. However, if they need them they have to work properly. Other examples for rarely used features are preference dialogs or features which only appear when the user starts the application for the first time.

 

빈민가 투어입니다. 이건 평소 잘 보이지 않거나, 잘 가지 않는 빈민가를 가보자는 겁니다. 제품에서도 중요도의 문제가 아니라 빈도상을 잘 쓰여지지 않거나 특정 상황에서만 보이는 기능, 시작할때 한번만 보이는 기능등을 테스트 해보는것이죠..

_**4) Money Tour**_

**Idea:** The money tour tests the features which were the main reasons that the customer bought the software in the first place. Usually these are the features which salespersons show when they try to sell the product. Let a salesperson do a product demo for you in order to find out what "money" features your application has.

 

이건 여행사 입장에서..관광객을 모으기 위해서 돈이 될만한 관광지를 보여주듯, 제품을 파는 세일즈맨이 고객에게 제품 데모를 위해서 필수적으로 사용할 기능을 테스트 하는것입니다. 뭐 데모 시나리오가 있다면 그것을 해보는것 정도 되겠네요..

_**5) All-Nighter Tour**_

**Idea:** A lot of bugs only happen if the software has been running for a long time, for example such bugs could be memory leaks. The task of the All-nighter tour is to simulate this scenario. In order to simulate long running applications, etc it is often necessary to build some sort of test infrastructure and get computers which are not turned off overnight.

 

뭐 제목에서 보시다시피, 밤샘해서 놀고나면 피곤하고 아프듯이.. 긴 시간 돌아가야 하거나, 돌릴수 있는 시나리오를 찾아서 해보는것입니다. 당근 기반 환경이 되어 있어야 하구요 밤샘 테스트를 할수있는 머신등..


_**6) Garbage Collector Tour**_

**Idea:** Garbagemen go street by street, house by house. They stay only a few moments but they crisscross the neighborhood in a methodical manner. For software testing this means to spotcheck each and every capability/feature/module/... within a defined scope.

 

청소부가 집집마다 골목마다 깨끗이 돌아다시면서 청소를 하시듯이.. 이때 모든 청소부들께서 한 골목에서 오래 머물러서 꼼꼼히 하시진 않으시는것 처럼.. 미리 경로와 기본 데이터를 정해두고 가능한 모든 기능, 옵션에 대해서 첵 첵 첵 하면서 넘어가는 것입니다.


_**7) Collector's Tour**_



**Idea:** Similar to a tourist traveling across the country collecting post cards from each state/large city, the idea behind the collectors tour is that a tester tests a specific feature by collecting all outputs possible. The focus of this tour is completeness.

 

이건 저도 이해가 안되어서 그냥 해석..

나라를 돌아니며 각각의 주와 주요도시의 우표를 수집하는 관광객과 비슷한 방법, 이 수집가 투어 방법의 배경에는 테스터가 모든 가능한 결과물에 의한 특정 기능을 테스트 하는것입니다. 완전히 해내는것이 주요 목표입니다.



_**8) Saboteur Tour**_

**Idea:** Test the software in the most destructive way possible: undermine the application when/how ever possible while focusing on the resources which the application needs, remove/restrict resources (block file access, restrict available memory/disk space), change environmental conditions (disconnect network connections,...). Focus only on needed resources.

 

가능한 마구 파괴하는 방법입니다. 생각나시는 모든 방법을 동원하셔서(머신을 파괴하는것을 제외하고 ㅎㅎ) 디스크 사이즈를 꽉차게 한다거나 메모리를 Full로 사용하게 한다거나 network 케이블을 뽑으시거나 주요 파일이나 DB 테이블을 막아 보시거나. 등등..  이러한 상황에서 에러 핸들링을 어떻게 하고 있는지 확인하시면 될듯 합니다.

_**9) Guidebook Tour**_

**Idea:** Use the product documentation as a guide through the application. Re-use HowTo's and tutorials. Try use cases/details described in educational documents (BC400/401, ...). After the tests the documentation should not contain any mistakes and all features should work exactly as documented.

 

이건 간단히 여행 책자를 가지고 따라 가시듯이, 사용자 메뉴얼을 가지고 수행해 보시는 겁니다.  여기서 주요 사항은 테스터는 문서의 정확성도 같이 확인해야 한다는 거죠..

_**10) Obsessive Compulsive Tour**_

**Idea:** Repeat every step of a scenario twice or as often as you want. Especially steps which manipulate data usually contain bugs which appear after lots of repetition. Same for error messages. Error handling code usually does not get as much attention from developers than other code. If you provoked an error message try to replicate the same error again and again.

 

강박증 환자처럼 수행했던 테스트라도 반복해서 원하는 만큼 계속 해보는겁니다. 또 또  또 또... 세밀한 데이터를 다루는 계산등에서는 문제가 자주 나올수 있습니다.. 흠.. 예를들어 나누기/곱하기 연산등으로 소숫점 아래로 확확 내려가게 되는 기능에서는 부동소숫점 계산 문제가 발생될수도 있죠

_**11) Supermodel Tour**_

**Idea:** The supermodel tour tests only the UI and not the logic behind it. The tester picks a feature and makes sure it follows the UI guidelines, all icons are correct, no texts contain spelling mistakes, etc. In order to make it easier to check whether features follow the UI guidelines, it is a good idea to create short checklists together with the responsible UX person.

 

이건 미스코리아 선발대회처럼..(주관적임) 얼마나 이쁜가를 살펴 보기만 하는겁니다. 이때 이사람의 학력,재력, 성격등은 보지 않고 오로지 눈, 코, 입 이 제대로 이쁘게 붙었는지 얼마나 조화로운지..김태희처럼. ㅎㅎ 보는것이죠..

 

헉헉 일단 오늘은 그만 해야겠습니다.  .. .. 출장와서 일안하고 논다고 눈치가 보여서..

 

시간나면 다시 시작하도록 하겠습니다.. 물론 댓글로 붙여주셔도 대 환영. ~~!

_**12) Supporting Actor Tour**_

**Idea:** DO NOT exactly exercise the features which are in scope of the test case. Instead test the nearest neighbour. For example if the test case tells you to use the log in language German use English instead. If you should create a user with a German Address create one with an English address. This variation makes sure that test cases which have successfully been executed for a long time suddenly might find bugs again. It is a cheap way to introduce variations into old test cases.

 

다시 시작 합니다 ㅎㅎ 몇일전 아이폰을 잃어 버려서 충격으로 잠시.. 헉헉 거리다..

이건 테스트 스크립트에 있는 내용을을 똑같이 하지 말고 살짝 변화를 주면서 해보자는 겁니다. 흔히 말하는 살충제 패러독스를 피하기 위해서.. 예를 들어 독일어 기반으로 로그인 테스트를 해야한다면 뭐 중간 중간 영어와 독일어를 혼합해서 사용하는정도..

아시아권에서는 2byte를 사용하니..뭐 2byte와 1byte char를 혼합해 본다거나..(이런 내용이 TC에 언급되어 있지 않았으면)

일본어의 전각, 반각을 혼합해 본다거나.. 등등 다양한 변종이 있을수 있겠죠..

 

_**13) Rained-Out Tour**_

**Idea:** In this tour you use the cancel button A LOT! Execute every kind of long running job, process and make sure that it is possible to cancel it. Examples for such scenarios are file transfers, batch jobs, complicated searches, etc. Start such features and use the cancel button or hit the Escape key.

 

이건 비와서 여행 못가는 상황입니다. 테스트 도중에 취소, 대화상자의 종료, esc 버튼 등을 자주 눌러 봐서..프로세싱 도중에 취소가 얼마나 잘되는지..확인하는정도..

_**14) Fedex Tour**_

**Idea:** The FedEx tour is used to identify and follow specific pieces of data through the various part of the software which you are testing. The testers check that all parts properly interact with the data.

 

이건 택배를 부치듯 테스트 하자는건데..내용과 택배를 어떻게 연관해서 이해 해야 할지 저도. 잘 연관이 안되네요..

여하튼 모든 property의 가능한 데이터 조합을 이러저리 엮어서 테스트 해보자는 겁니다. ㅎㅎ

 

_**15) Test one get one free Tour**_

**Idea:** The TOGOF tour focuces on testing what happens if two or more instances of the same application are running simultaneously. Start multiple instances, put them through the paces by causing each application to manipluate the memory and the disk. Come up with scenarios were two or more instances try to manipulate the same resource or let them all do the same thing at once.

 

이건 하나를 테스트 해서 하나는 날로 먹자는 건데.. 프로그램에서 여러개의 인스턴스가 동시에 실행 되는것이 있다면, 여러개를 실행시켜서 어떻게 되는지 살펴보는겁니다.  동시에 사용하는 리소스를 조작함으로 각 인스턴스가 제대로 동작하는지 확인해 봄으로 한번의 리소스 조작으로 여러 인스턴스의 동작 정확성을 알아 볼수 있죠..

 

_**16) After-Hours Tour**_

**Idea:** Most applications perform tasks even when the user is not interacting with them. Backup jobs are running, data gets archived, clients might poll a backend server. The idea of the after-hours tour is to check the application for such tasks and make sure that these pieces of code which might not be directly connected to a feature are also getting tested.

 

흠 이건..업무시간 이후에 돌아다니자는 건데.. 프로그램에서는 바로 실행되는것이 아니라 특정 시간이나 조건이 맞았을때 배치로 실행되는 동작들이 제대로 되는지 확인해 보는 정도..

_**17) Museum Tour**_

**Idea:** Large long running projects usually have tons of legacy code. The idea behind the museum tour is to have a look at these pieces of code. First find out which code has not been changed for a long time by running the necessary reports then use those information to test the features which execute this code. Even if your project only contains brand new code, make sure to check whether it interacts with older code via APIs etc. and make sure the interaction does not lead to bugs.

 

여기서는 박물관을 가서 확인해 보자는겁니다.  오래된 역사를 살펴보기 위해서는 박물관을 가보는것이 가장 효과적이니까요..

프로젝트도 오래 되면 될수록 역사의 뒤안길로 사라지는 .. 잘 쓰여지지 않거나 필요없어진 코드들이 남아있기 마련입니다.

그런 코드들이 어떻게 관리되고 있는지, 문제는없는지 확인해 보자는 것입니다.

_**18) Prior Version Tour**_

**Idea:** Before a new product version gets released make sure that the all test cases for the old version also are getting run for the new version. Verify that no functionality got lost in the new version.

 

새 버전이 출시될때, 이전 버전과의 호환성을 위해서 이전버전의 테스트 케이스로 리그레션 테스트를 해보자는 겁니다.

_**19) Bad Neighbourhood Tour**_

**Idea:** All software products have parts which contain a lot of bugs. Of course, you do not know which parts this will be in advance. However, after testing for some time you should be able to compile a list with locations were these "bad neighbourhoods" are located. Now, you can specifically focus on those areas and run tours such as the garbage collector tour to make it bug free, again.

 

이건 주위에 나쁜 친구들이(버그가 많은지)  있나 없나 살펴봐서 나쁜 친구들이 많이 사는 동네를 집중적으로 좀더 꼼곰히 살펴 보자는 겁니다.

테스트를 처음 시작할때는 그 친구가 나쁜지 착한지 모르지만 좀 시간이 지나면 자연적으로 문제가 많이 발생하는곳이 있기 마련입니다. 그때 그 주변 기능들도 다시 한번 확인해서 나쁜 물이 들었는지 아닌지 보자는 거죠..

_**20) Lonely Businessman Tour**_

**Idea:** Businessman travel a lot. The focus of this tour is to "travel" as far through the application as possible. Choose long paths over short paths. Which paths through the application need the most clicks, require the most screens?

 

이건 혼자 외롭게 긴 여행을 다니는 사업가 투어입니다. 어떤 코스가 가장 긴 시나리오를 가지고 가장 많은 기능/화면을 사용할수 있는지 봐서 쑥~~ 지나가도록 해보는 거죠..

_**21) Scottish Pub Tour**_

**Idea:** Large cities have a large amount of pubs. Some are busy all the time some or not. In order to find the busy, popular ones you usually need a guide to tell you where to look. Transfer this idea to software products. Large and complex products have a lot of features. However, testers usually have a hard time finding the ones which are used a lot. The idea behind the tour is that the testers actively try to find these features by talking with single user, user groups in order to find features which might have already not been tested.

 

이건 큰 도시에 가면 유명한 술집들이 있기 마련인데.. 여행자는 어디가 유명한지 안한지를 모릅니다. 그걸 알기 위해서는 사람들에게 여기 저기 물어봐서 확인을 해야하죠.. 테스트에서도 큰 프로젝트를 하면 어디가 자주 사용하고 사람들이 많이 사용하는지, 어디가 잘 안쓰는 곳인지를 파악하기 힘듭니다. 그때 사용자, 테스터들과 얘기를 통해서 그러한 기능이 어딘지 확인하고 잘 사용되지 않았고 취약해 보이는 부분을 찾아서 테스트 하자는 겁니다.

_**22) Coach Potato Tour**_

**Idea:** Persons who are sitting on the coach, watching TV, eating potato chips are usually called coach potatos. The idea behind this tour is to pick a feature and try to test it with as little work as possible. Some examples: test a user form and only enter the data which is absolutely necessary, navigate the application by only using the mouse. One idea of this tour is to ensure that the default cases are getting tested.

 

이건.. 쇼파에 누워서 감자칩이나 먹으며.. TV나 보는 사람처럼 ..하자는 겁니다..게으른 사람이죠.. 테스트에서는 꼭 필요한 필수, 기본 데이터만 입력해 보거나, 마우스 만으로 기능을 옮겨다니면서 테스트를 하자는 겁니다. 목적은 최소한의 기본 케이스는 잘 동작한다 정도 확인하는거죠..귀찮으니까. ㅎㅎ

_**23) Antisocial Tour**_

**Idea:** Always do the opposite of what the others are doing. Use invalid inputs instead of valid ones. Execute features in the wrong order. Always think about the opposites e.g. if valid input is a number enter a character, if valid input is a picture file use a word file and so on. Testers should expect to see the a lot of error messages when they perform this tour.

 

이건 파괴자와 살짝 비슷할수 있는데.. 반 사회적인 사람이 되어서 돌아다니는 겁니다. 뭘 하라고 하면 반대 되거나, 틀린 데이터/방향으로 테스트를 진행하면서 네거티브한 사람이 되는거죠.. 숫자 넣으라면 문자 넣고..그림 넣으라면 텍스트 파일 넣고.. 등등..

이것 역시 에러 핸들링을 확인하는것이 목적입니다.

 

후후 대충 생각나는데로 주석을 다 달았습니다.

언제든 수정/태클/교정/답글/ ..환영합니다...

 

감쏴..



**[출처]** [탐색적 테스팅에 대해서..(Exploratory testing) (SW TestER들의 모임. 소프트웨어 테스트/팅 QA,ISTQB,CSTS,검증)](http://cafe.naver.com/swtester/1617) |**작성자** [쎈치](http://cafe.naver.com/swtester.cafe?iframe_url=/CafeMemberNetworkView.nhn%3Fm=view%26memberid=kimdeukmin)

 

#### Comments

이런글 보다보면 
테스트라는게 갑자기 생긴 개념이 아니라는 생각이 듭니다

그냥 하던걸 정리하고 문서화하고 수행한다!! 하면 또 새로운 테스트이론? 방법이 되는 것 같음

 [Beenbyoon](http://beenbyoon.tistory.com) | 2014-11-17 월요일 오후 5:26

--

여행하고 테스트하는것도 이렇게나 비슷한걸 보면 ㅋㅋㅋ
뭐든지 테스트 할 수 있을듯

그리고 글 정말 잘 이해되네요 ㅋㅋㅋ 되게 추상적이었는데 탐색적테스팅이라는 개념이

 [Beenbyoon](http://beenbyoon.tistory.com) | 2014-11-17 월요일 오후 5:27

--
