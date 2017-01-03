[selenium] Wait for page load in Selenium
===
> AngryQA | 2015-11-05 목요일 오후 2:55 | 테스트 도구/Selenium / 웹 테스트 자동화 | [원본](http://bcyunkim.tistory.com/183)

페이지 로드 완료 후 다음을 행동해보자!

 



| 



1

2

3



 | 



        WebDriverWait wait = new WebDriverWait(driver, 40);

        WebElement element = wait.until(ExpectedConditions.elementToBeClickable(By.xpath("")));

        System.out.println("element : " + element);



[Colored by Color Scripter](http://colorscripter.com/info#e)

 | [cs](http://colorscripter.com/info#e) |



xpath 부분은 취향에 맞게 변경해서 사용하자![](http://static.se2.naver.com/static/img/emoticon/1_46.gif)

#### Comments

아항

 [빈스윤 Beenbyoon](http://bcyunkim.tistory.com) | 2015-11-05 목요일 오후 4:59

--

아항

 [빈스윤 Beenbyoon](http://bcyunkim.tistory.com) | 2015-11-05 목요일 오후 4:59

--
