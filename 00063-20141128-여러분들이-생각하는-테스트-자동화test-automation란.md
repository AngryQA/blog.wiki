여러분들이 생각하는 테스트 자동화(test automation)란?
===
> AngryQA | 2014-11-28 금요일 오후 11:35 | QA/테스트 방법론 | [원본](http://bcyunkim.tistory.com/63)

http://cafe.naver.com/swtester/4256

카페에 자동화에 대한 토론 유도글이 올라왔네요 

참고하면 좋을 것 같습니다.

* * *

**아래는 본문**

여러분이 생각하시는 테스트 자동화란 어떤 부분일까요?

12월 12일의 세미나를 보셔도 SK플래닛의 주제를 봐도 점점 자동화의 주제로 흘러 가고 있습니다.

여러분들이 보시는 채용 공고를 봐도 가령

1\. 테스트에 자체에 대한 자동화를 보면 아래와 같습니다.

ex) CI(Continuous Integration)에 SoapUI를 활용한 API테스트 자동화 유경험자

ex) 웹서비스 셀레늄을 통한 테스트 자동화 가능한자 

ex3) 게임 서비스 중 Jmeter를 활용한 성능 테스트 가능한 사람

ex4) 파이선이나 루비 가능한 사람

ex5) CI도구를 설치 하고, 자바 언어에서 Junit의 단위 테스트 자동화가 가능한 사람

2\. ALM 흔히 개발 프로세스에서도 자동화는 이루어 지고 있습니다.

1\. 요구 사항이나 이슈 관리를 위한 Remine 설치

2\. 테스트 관리 도구인 테스트 링크 설치

요구 사항, 테스트 관리, 개발과 빌드까지 모두 자동화 되는 ALM

점점 QA나 테스트 엔지니어에게도 개발을 

이렇게 나와 있습니다.

여러분들께 묻고 싶습니다.

테스트 자동화를 하기 위해서는,

1) QA가 가져야 하는 지식과 경험은 무엇 일까요?

ex) 요구 공학, 프로젝트 관리, SW공학, 형상 관리등

2) 그렇다면 프로젝트 또는 개발 프로세스에서 어느 부분까지 테스트 자동화가 이루어 져야 할까요?

ex) 빌드 자동화, 단위 테스트 자동화까지

3) 여러분이 경험하시는 분야에서 혹은 일하시는 분야에서 어떤 테스트 자동화를 하시고 계신지요?

그리고 어떤 테스트 도구들을 사용하시는 지요?

ex) 자바의 Junit을 Jenkins과 연동하여 빌드 자동화 후에 각종 PMD같은 플러그인을 붙임.

숨은 고수님들의 답변 기다립니다 ㅎㅎ

**아래는 현재까지의 댓글...**



*   

    

    

    | [![](http://itemimgs.naver.net/personacon/21/31/2703121.gif)](http://item.naver.com/personacon/PersonaconShop.jsp?Redirect=PersonaconSub.jsp?type=itemdetail%26itemseq=2703121) | [testit](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#) |

    

    2014/11/28 17:43[답글](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#)

    [신고](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#)

    

    PC/Mobile Web 
    page object pattern 으로 test module/method 구현 뒤 bdt 방식의 툴(cucumber) 을 사용해 테스트 시나리오 작성. 수행 및 결과 리포트는 Jenkins. browser driver 는 selenium-webdriver. 

    Mobile App(같은 회사의 여러 앱 대상) 
    robotium 으로 앱별 test project 생성하고 테스트 할 기능 단위로 class 만들어 별도 스크립트에서 adb 명령으로 테스트 시나리오 조합. 수행 및 결과 리포트는 Jenkins.

    

*   

    

    

    | ![](http://cafeimgs.naver.net/img/emot/emo11.gif) | [강남스타일](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#) |

    

    2014/11/28 17:41[답글](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#)

    [신고](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#)

    

    testit님은 개발자 이십니까? ㅎ

    

*   

    

    

    | [![](http://itemimgs.naver.net/personacon/21/31/2703121.gif)](http://item.naver.com/personacon/PersonaconShop.jsp?Redirect=PersonaconSub.jsp?type=itemdetail%26itemseq=2703121) | [testit](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#) |

    

    2014/11/28 17:42[답글](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#)

    [신고](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#)

    

    [강남스타일](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#) test engineer 입니다. 6년경력...;

    

*   

    

    

    | [![](http://itemimgs.naver.net/personacon/21/31/2703121.gif)](http://item.naver.com/personacon/PersonaconShop.jsp?Redirect=PersonaconSub.jsp?type=itemdetail%26itemseq=2703121) | [국화향기](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#) |

    

    2014/11/28 17:29[답글](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#)

    [신고](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#)

    

    무언가 많은 글을 쓰고 싶은 글이네요 ^^

    

*   

    

    

    | ![](http://cafeimgs.naver.net/img/emot/emo11.gif) | [강남스타일](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#) |

    

    2014/11/28 17:41[답글](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#)

    [신고](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#)

    

    카페를 위해 많은 글을 써주셔요 ㅎㅎ

    

*   

    

    

    | ![](http://cafeimgs.naver.net/img/emot/emo11.gif) | [미니](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#) |

    

    2014/11/28 18:18[답글](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#)

    [신고](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#)

    

    자동화를 하기 위한 QA의 가장 큰 스킬은 자동화 할 수 있는 시나리오는 작성할 수 있어야 하는 것 같습니다. 제가 항상 생각하는 것은 자동화하는 인원이 1명 따로 있어야 한다는 것입니다. 자동화의 보편적인 인식이 사람을 대신한다는 인식이 많습니다. 개인적으로 느낀것이기는 한데요. 자동화 프로세스는 QA팀에서 시나리오를 작성하면 자동화를 담당하는 TE분이 스크립트를 작성하고, 지표를 모니터링하는 정도의 자동화가 가장 바람직해 보입니다. 굉장이 주관적인 생각이구요. 검증된 것은 없지만 경험상 느끼기에는 그래요. 테스트 케이스를 자동으로 뽑아주는 식의 자동화도 있었지만 효율은 많이 떨어졌구요. 저도 간단한 CRUD 기능은 GUITAR 사용해서 가끔 사용하고 있기는 한데요. 참 어려운 부분인거 같습니다. 좀 더 많은 연구가 필요해 보입니다.

    

*   

    

    

    | ![](http://cafeimgs.naver.net/img/emot/emo11.gif) | [현우아빠](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#) |

    

    2014/11/28 18:49[답글](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#)

    [신고](http://cafe.naver.com/ArticleRead.nhn?articleid=4256&clubid=17446629#)

    

    테스트자동화라는 단어에서 풍기는 느낌은 실로 사람들에게 환상을 심어주기 십상입니다. 제가 생각하는 테스트자동화는 굉장히 어려운작업이고, 어설프게 접근했다가는 배보다 배꼽이 더 커질 수 있는 위험성이 있는 작업이라고 생각합니다. 따라서 테스트자동화를 잘 하기 위해서는 아주 주도면밀한 계획과 효과적인 설계가 필수적이라 생각합니다.
    단위테스트 자동화를 위한 테스트코드생성 방안과 지속적인 유지관리방안이 세워져야 할 것이고, 웹UI테스트 자동화라면 스크립트 레코딩 후, 적절한 테스트케이스에 따른 데이터값설정 방안, 그리고 지속 유지관리 방안 등에 대한 계획이 있어야 할 것입니다. 즉 툴만 설치한다고 쉽게 접근 가능하지는 않은 분야인거 같습니다. 또한가지 ROI에 대한 챌린지를 받을수 있기 때문에 성과측정을 해야 할 수도 있습니다

    

    **[출처]** [여러분들이 생각하는 테스트 자동화(test automation)란? (SW TestER들의 모임. 소프트웨어 테스트/팅 QA,ISTQB,CSTS,검증)](http://cafe.naver.com/swtester/4256) |**작성자** [강남스타일](http://cafe.naver.com/swtester.cafe?iframe_url=/CafeMemberNetworkView.nhn%3Fm=view%26memberid=mibbeuda)

    

    





| 



**[출처]** [여러분들이 생각하는 테스트 자동화(test automation)란? (SW TestER들의 모임. 소프트웨어 테스트/팅 QA,ISTQB,CSTS,검증)](http://cafe.naver.com/swtester/4256) |**작성자** [강남스타일](http://cafe.naver.com/swtester.cafe?iframe_url=/CafeMemberNetworkView.nhn%3Fm=view%26memberid=mibbeuda)



 |