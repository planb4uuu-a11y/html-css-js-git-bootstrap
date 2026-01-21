# 1-4강 시간날짜 관련 함수들
# CURRENT_DATE, CURDATE 현재날짜
# CURRENT_TIME, CURTIME 현재 시간
# CURRENT_TIMESTAMP, NOW 현재 날짜와 시간

select curdate(), curtime(), now();

select current_date(), current_time(), current_timestamp();

#################
#DATE : 문자열에 따라 날짜 생성
#TIME : 문자열에 따라 시간 생성

select 
	'2026-01-15' = '2026-1-15' as '문자열비교(날짜)',  #false, 0
    date('2026-01-15') = date('2026-1-15') as '날짜형 비교'; #true
#DATE() 함수로 날짜형 변환 후 비교 (날짜 값은 같음)

select
	'8:5:2' = '08:05:02' as '문자열비교(시간)',
    time('8:5:2') = time('08:05:02') as '시간형비교';
    
select
	'100' = '0100' as '문자열비교(숫자)',
    cast('100' as unsigned) = cast('0100' as unsigned) as '숫자형 비교',
    cast('2025-05-05 08:05:02' as datetime) = cast('2025-5-5 8:5:2' as datetime) as '날자+시간형비교';
    
###########
#YEAR, MONTHNAME, MONTH, WEEKDAY, DAYNAME, DAYOFMONTH(DAY)

select
	'2026-01-15 09:53:50' AS '기준DATETIME',
    year('2026-01-15 09:53:50') as '년도',
    month('2026-01-15 09:53:50') as '월(숫자)',
    monthname('2026-01-15 09:53:50') as '월(영문)',
    
    day('2026-01-15 09:53:50') as '일(숫자)',
    dayofmonth('2026-01-15 09:53:50') as '일',
    
    weekday('2026-01-15 09:53:50') as '요일값(월요일=0)',
	dayname('2026-01-15 09:53:50') as '요일명(영문)';

#Now()를 사용하여(현재날짜) 년,월, 일, 요일 구하기
select
	now() AS '현재시간',
    YEAR(NOW()) AS '현재년도',
    MONTHNAME(NOW()) AS '현재월(영문)',
    DAYNAME(NOW()) AS '현재요일(영문)';
    
# 요일명 한글로
SELECT
    NOW() AS '현재시간',
    DAYNAME(NOW()) AS '요일(영문)',
    
    CASE DAYNAME(NOW())
        WHEN 'Monday' THEN '월요일'
        WHEN 'Tuesday' THEN '화요일'
        WHEN 'Wednesday' THEN '수요일'
        WHEN 'Thursday' THEN '목요일'
        WHEN 'Friday' THEN '금요일'
        WHEN 'Saturday' THEN '토요일'
        WHEN 'Sunday' THEN '일요일'
    END AS '요일(한글)';

#WEEKDAY()를 이용한 숫자 기반 한글 요일 변환 버전
SELECT
    NOW() AS '현재시간',
    WEEKDAY(NOW()) AS '요일값(월=0)',
    
    CASE WEEKDAY(NOW())
        WHEN 0 THEN '월요일'
        WHEN 1 THEN '화요일'
        WHEN 2 THEN '수요일'
        WHEN 3 THEN '목요일'
        WHEN 4 THEN '금요일'
        WHEN 5 THEN '토요일'
        WHEN 6 THEN '일요일'
    END AS '요일(한글)';
    
############## 시, 분, 초
select
    hour(now()) as '시', 
    minute(now()) as '분', 
    second(now()) as '초';

#MySQL의 HOUR() 함수는 기본적으로 24시간제(0~23) 로 시간을 반환
#12시간제로 표시하려면 시간 값을 직접 변환하거나, DATE_FORMAT() 함수를 사용

SELECT
    NOW() AS '현재시간',
    DATE_FORMAT(NOW(), '%r') AS '12시간제(AM/PM 포함)',
    DATE_FORMAT(NOW(), '%h:%i:%s %p') AS '12시간제(직접형식지정)';
    
# % 포맷 코드 정리
-- %r 12시간제 + AM/PM 전체 (hh:mm:ss AM)
-- %H 24시간제(00-23), %h 12시간제(01-12), %i 분 (00–59), %s 초 (00–59), %p AM / PM

# 시간/날짜 더하기, 빼기
#ADDDATE() / DATE_ADD() 와 SUBDATE() / DATE_SUB() 는 MySQL에서 날짜나 시간에 간격(interval)을 더하거나 빼는 함수입니다.

select
	now() as 현재시간,
    
    -- 날짜더하기(3일 후)
    adddate(now(), interval 3 day),
    date_add(now(), interval 3 day),
	
    -- 날짜 빼기(3일 전)
    subdate(now(), interval 3 day),
    date_sub(now(), interval 3 day);
    
# 다양한 단위(Interval) 예제
SELECT
    curdate() AS '오늘날짜',

    DATE_ADD(CURDATE(), INTERVAL 1 MONTH) AS '1개월후',
    DATE_ADD(CURDATE(), INTERVAL 2 WEEK) AS '2주후',
    date_format(date_add(now(), INTERVAL 10 HOUR), '%r') AS '10시간후',
    DATE_ADD(now(), INTERVAL 30 MINUTE) AS '30분후',
    DATE_SUB(CURDATE(), INTERVAL 1 YEAR) AS '1년전';

#문자열 날짜에도 적용가능
-- 문자열날짜_10일후
SELECT
    DATE_ADD('2026-01-15', INTERVAL 10 DAY) AS '문자열날짜_10일후',
    DATE_SUB('2026-01-15 11:44:00', INTERVAL 2 HOUR) AS '문자열시간_2시간전';
    
# QUARTER "분기(Quarter)", 즉 3개월 단위로 날짜를 더하거나 뺄 때 사용
# QUARTER(날짜) 해당 날짜가 속한 분기 번호(1~4) 반환

select
	quarter(curdate()) as 분기,
    DATE_ADD(CURDATE(), INTERVAL 1 QUARTER) AS '3개월후';

## DATEDIFF(두 날짜 간 일수 차이), TIMEDIFF
select
	datediff('2025-10-16', '2025-10-1') as '일수차이';
select
	timediff('15:30:00','09:00:00') as '시간차이';

#LAST_DAY : 해당 달의 마지막 날짜
select 
    last_day('2026-01-15') AS '1월 마지막날',
    last_day(curdate()) as '이달의 마지막날';
    
# 혼자해보기 : 다음달의 마지막날 구하기   
select
	last_day(date_add(curdate(), interval 1 month)) as '다음달 마지막날';

# 혼자해보기 : 월말까지 남은 일수 계산
select
	datediff(last_day(curdate()), curdate()) as '월말까지 남은 일수';

SELECT WEEK(NOW(), 3), YEARWEEK(now(),3) as '2026년 3주차';
#WEEK(NOW(), 0), 기본 mode = 0, 일요일 시작
# ISO 기준 => mode=3
# ISO란? 국제 표준 규격
# ISO-8601

SELECT
  DATE_FORMAT(NOW(), '%M %D, %Y %T') as '현재시간',
  DATE_FORMAT(NOW(), '%y-%m-%d %h:%i:%s %p') as '12시각제',
  DATE_FORMAT(NOW(), '%Y년 %m월 %d일 %p %h시 %i분 %s초') as '0년 0월 0일 형식';

-- 혼자해 보기 : 이번 달 말일 날짜 & 요일(영문)
SELECT 
  LAST_DAY(CURDATE()) AS month_end,
  DATE_FORMAT(LAST_DAY(CURDATE()), '%W')  AS weekday_en,
  weekday(LAST_DAY(CURDATE()));  #5
-- %W 영문명, %w 숫자로 알려준다.
-- %w → 요일 번호 (일=0)
-- ISO 기준(월요일=0), weekday(LAST_DAY(CURDATE()))

##### 현재 날짜와 시간을 “한글 형식의 문장”으로 표현
select replace(
	replace(
	DATE_FORMAT(NOW(), '%Y년 %m월 %d일 %p %h시 %i분 %s초'), 'PM', '오후'), 'AM', '오전'
	) as '한글 형식으로';

################ 2. 기타 함수들
# IF(조건식, 참일 때 반환값, 거짓일 때 반환값)
select
	90 as 점수,
    if(90 >= 60, '합격', '불합격') as 결과;

select *
from country;

#country 테이블에서 국가명(Name), 인구수(Population), 인구상태(인구상태)를 조회하시오.
#단, 인구가 1억 명 이상인 경우에는 '인구많음', 그렇지 않으면 '인구적음'으로 표시하고, 인구를 기준으로 내림차순 정렬하여 상위 5개 국가만 조회하시오.

select
	name as 국가명,
    format(Population,0) as 인구수,
    if(Population >= 100000000, '인구많음', '인구적음') as 인구상태
from country
order by Population desc
limit 5;

#날짜 비교
select
	if(curdate() > '2026-08-15', '생일이후', '생일이전') as 판단기준;

# 앞의 if문 예제를 case문으로 수정

SELECT
    CASE WHEN 1=1 THEN '참' ELSE '거짓' END;

select
	name as 국가명,
    format(Population,0) as 인구수,
    CASE WHEN Population >= 100000000 then '인구많음' else '인구적음' end as 인구상태
from country
order by Population desc
limit 5;

##############
# MySQL에서 NULL 값을 처리할 때 가장 많이 쓰는 함수
# IFNULL(표현식A, 대체값B) "A가 NULL이면 B를 대신 사용해라" 라는 뜻

select ifnull(null, '값 없음') as 결과;
select ifnull('안녕하세요!', '값 없음') as 결과;

select 
	name as 국가명,
    ifnull(gnpold, 0) as 국민총생산
from country
order by GNP;

select *
from country;

select
	name as 국가명,
    ifnull(GNPOld,0) as 국민총생산
from country
order by 국민총생산;

SELECT
  CONCAT(Name, ' (', IFNULL(IndepYear, '정보없음'), ')') AS 국가정보
FROM country
LIMIT 5;


select
	IF(
        IndepYear IS NULL,
        Name,
        CONCAT(Name, ' (', IndepYear, ')')
    ) AS 국가명
FROM country
LIMIT 5;




