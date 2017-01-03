유닉스 쉘 While 반복문 (HPUX - posix쉘)
===
> AngryQA | 2015-04-09 목요일 오전 11:59 | 테스트 도구/BAT & 쉘 / | [원본](http://bcyunkim.tistory.com/123)

이번 회사에서 삽집하며 만든 While문입니다.

다시 삽질하지 않기 위해 기록!!



@echo off

echo  ==============================

echo While Example

echo  ==============================

echo.

echo $0 $1

i=0

max=11

while  [ $max  -gt $i ]

	 do

 	echo  "$i"

 	let i=i+1

done



#### Comments

HPUX 의 기본쉘은 posix 쉘입니다. (/sbin/sh )

위에 쉘 코드는 posix 쉘에서 작성하였습니다.


 [빈스윤 Beenbyoon](http://bcyunkim.tistory.com) | 2015-04-16 목요일 오후 1:19

--
