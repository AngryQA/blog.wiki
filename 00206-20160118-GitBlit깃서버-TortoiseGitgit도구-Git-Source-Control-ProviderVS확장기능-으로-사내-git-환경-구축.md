GitBlit(깃서버) + TortoiseGit(git도구) + Git Source Control Provider(VS확장기능) 으로 사내 git 환경 구축
===
> AngryQA | 2016-01-18 월요일 오후 4:12 | 테스트 도구/JUint 등 / 단위테스트 | [원본](http://bcyunkim.tistory.com/206)

먼저 깃서버 구축

ㅁ GitBlit는 서비스로 등록해서 쓸수도 있다. (인스톨서비스.cmd 참고)

깃서버구축방법은... 

[#M_자세히..|접기|

### Gitblit go 로 설치





gitblit 는 Jetty container를 내장하고 있는 Single Stack 패키지(gitblit Go)를 제공하고 있으므로 이 패키지를 사용하는 것을 권장합니다.





1.  gitblit go 다운로드([1.6.2 다운 받기](http://dl.bintray.com/gitblit/releases/gitblit-1.6.2.zip))

2.  다운받은 파일을 압축 해제(Ex:  **d:\devel\gitblit-1.6.2**)
3.  cmd.exe 를 열고 압축 해제한 폴더로 이동

    

    

    

    

    | 

    

    `cd /d d:\devel\gitblit-1.6.2`

    

     |

    

    

    

    

4.  사용하는 포트 정보를 변경하려면 _data/gitblit.properties_ 를 열어서 다음 항목을 편집합니다. 

    

    

    

    

    | 

    

    `## git 데몬이 사용하는 포트`

    `git.daemonPort = 9418`

    `## ssh 포트`

    `git.sshPort = 29418`

    

     |

    

    

    

    

5.  사용자 계정을 만들기 위해 _authority.cmd_ 를 실행합니다.

    

    

    

    

    | 

    

    `authority.cmd`

    

     |

    

    

    

    

6.  인증서 생성을 위한 사이트 정보를 입력합니다.
    ![](https://www.lesstif.com/download/thumbnails/26084460/image2015-7-1%2011%3A26%3A33.png?version=1&modificationDate=1435716731000&api=v2) 
7.  생성할 키스토어 암호를 입력합니다.
    ![](https://www.lesstif.com/download/thumbnails/26084460/image2015-7-1%2011%3A27%3A11.png?version=1&modificationDate=1435716769000&api=v2) 

8.  인증서를 생성합니다.
    ![](https://www.lesstif.com/download/thumbnails/26084460/image2015-7-1%2011%3A28%3A14.png?version=1&modificationDate=1435716833000&api=v2) 

9.  종료한 후에 _data/gitblit.properties _에 7번에서 입력한 키스토어 암호를 설정합니다.

    

    

    

    

    | 

    

    `server.storePassword = myKeyStorePwd`

    

     |

    

    

    

    

    

    

    암호가 잘못 설정되면 다음과 같은 에러가 발생하고 gitblit 가 구동되지 않습니다.

    ![](https://www.lesstif.com/download/thumbnails/26084460/image2015-7-1%2011%3A32%3A27.png?version=1&modificationDate=1435717086000&api=v2)

    

    

10.  gitblit 를 시작합니다.

    

    

    

    

    | 

    

    `gitblit.cmd`

    

     |

    

    

    

    

    ![](https://www.lesstif.com/download/thumbnails/26084460/image2015-7-1%2011%3A8%3A3.png?version=1&modificationDate=1435715622000&api=v2)

    ![](https://www.lesstif.com/download/attachments/26084460/image2015-7-1%2011%3A8%3A40.png?version=1&modificationDate=1435715659000&api=v2)

11.  종료할 경우 _gitblit-stop.cmd_ 를 실행합니다.

_M#]

서비스 구축방법은...

[#M_자세히|접기|

1\. Gitblit의 윈도우 서비스 등록

Gitblit Root 디렉토리에서 installService.cmd를 편집기로 오픈한다.

@rem arch = x86, amd64, or ia32

수정전 : SET ARCH=amd64

수정후 : SET ARCH=x86

default keystore password를 변경한 경우에는 아래의 파라미터를 변경한다.

--StartParams-“—storePassword;gitblit;--baseFolder;%CD%\data”

위의 비밀번호를 다음과 같이 변경한 비밀번호로 변경한다.

--StartParams-“—storePassword;password;--baseFolder;%CD%\data”

윈도우 서비스로 등록하기 위해 명령행창을 관리자 권한으로 실행한다.

installService.cmd를 실행한다.

![](https://img.readitlater.com/i/cfile5.uf.tistory.com/image/227404385369E4D2148CAC/RS/w704.jpg?&ne=1)

서비스가 정상적으로 등록되면 아래와 같이 보여진다.

![](https://img.readitlater.com/i/cfile1.uf.tistory.com/image/27152F3B5369E5BB0C3FBC/RS/w704.jpg?&ne=1)

서비스 등록후에는 gitblit Root 폴더의 gitblitw를 실행하면 설정변경 및 서비스 시작 및 종료를 할 수 있다. (관리자권한으로 실행해야 함)

![](https://img.readitlater.com/i/cfile2.uf.tistory.com/image/27224C3A5369E601109C39/RS/w704.jpg?&ne=1)

_M#]

GitBlit(깃서버) + TortoiseGit(git도구) + Git Source Control Provider(VS확장기능) 으로 사내 git 환경 구축

참고

Visual Studio 2010 with GIT

; http://i-ruru.com/entry/Visual-Studio-2010-with-GIT

1. Git for Windows 

Welcome to the home page of Git for Windows

; http://msysgit.github.io/

2. tortoisegit

; http://code.google.com/p/tortoisegit/wiki/Download?tm=2

for 64-bit OS 

; http://tortoisegit.googlecode.com/files/TortoiseGit-1.8.5.0-64bit.msi

3. Git Source Control Provider 확장을 Visual Studio에 설치합니다.

Visual Studio Extensions - Git Source Control Provider (VS2010, VS2012) 

; http://visualstudiogallery.msdn.microsoft.com/63a7e40d-4d71-4fbb-a23b-d262124b8f4c 

4. Puttygen 공개키 개인키 인증키 생성 + GitBlit 계정 생성해 공개키 등록, 개인키는 로컬에 보관

  

[#M_더보기|접기|그 다음 SSH 키를 생성할텐데요. 사실 로컬 git 저장소만 사용한다면 이 작업은 필요없습니다. 단지 github 등의 원격 저장소를 사용한다면 SSH 키 설정을 지금 미리 해두는 것이 좋겠지요. ^^ 

"시작" 메뉴로부터 "TortoiseGit" 범주의 "Puttygen"을 실행시킨 후, "Generate" 버튼을 누릅니다. 그럼, 키 생성을 위한 랜덤 요소를 부여하기 위해 마우스를 폼 위에서 무작위로 움직여 줍니다.

![vs_git_5.png](http://res.sysnet.pe.kr/sysnetimages/vs_git_5.png)

마우스 움직임이 완료되면, 다음과 같이 키가 생성됩니다.

![vs_git_6.png](http://res.sysnet.pe.kr/sysnetimages/vs_git_6.png)

키 영역에서 마우스 우측 버튼을 눌러 "Select All" 메뉴로 전체 텍스트를 선택한 다음 마찬가지로 "Copy" 메뉴로 클립보드에 공개키 내용을 복사합니다. (조금있다 재사용할 것입니다.)

이제 위의 화면에서 "Key passphrase"와 "Confirm passphrase"에 여러분들만이 기억할 수 있는 암호 문구를 입력하고 "Save private key" 버튼을 눌러 SSH 키를 저장합니다.

![vs_git_7.png](http://res.sysnet.pe.kr/sysnetimages/vs_git_7.png)  

_M#]

  

5\. VS 2012에서 저장소 방식 설정하고 "Tools" 메뉴의 "Options"에서 "Source Control" 선택을 Git으로 하고,

![vs_git_1.png](http://res.sysnet.pe.kr/sysnetimages/vs_git_1.png)

"Git Source Control Provider Options" 영역도 다음과 같이 설정해 줍니다.

![vs_git_2.png](http://res.sysnet.pe.kr/sysnetimages/vs_git_2.png)

  

6.  TortoiseGit 에 아이디 설정

  

탐색기에 플러그-인 된 TortoiseGit 메뉴를 이용해 "Settings" 항목을 선택하고,

![vs_git_3.png](http://res.sysnet.pe.kr/sysnetimages/vs_git_3.png)

"Git" 범주에서 "Name", "Email" 항목을 각각 채웁니다.

![vs_git_4.png](http://res.sysnet.pe.kr/sysnetimages/vs_git_4.png)

  

7\. 이제 git 저장소를 사용할수 있다.

#### Comments

굿잡 :)

 [일원동 너구리](http://bcyunkim.tistory.com) | 2016-01-18 월요일 오후 4:13

--
