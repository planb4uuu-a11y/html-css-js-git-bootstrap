# round(반올림), ceil(올림), floor(내림) 
select round(0.5), ceil(0.5), floor(0.5);
select name, ceil(LifeExpectancy)
from country;

select name, 
    continent,
	LifeExpectancy as 기대수명, 
	round(LifeExpectancy) as 반올림, 
    ceil(LifeExpectancy) as 올림,
    floor(LifeExpectancy) as 내림
from country
where Continent='North America'; 

# 절대값
select abs(1), abs(-1), abs(3-10);


select name, gnp, abs(gnp-300000) as diff
from country
order by diff;

select name, LifeExpectancy, abs(LifeExpectancy-75) as diff
from country
where lifeExpectancy is not null
order by abs(LifeExpectancy-75);

-- 가장큰값 greatest(),  가장 작은값 least()

select greatest(1,2,3,4,5) as 큰값, least(1,2,3,4,5);

select name, gnp, LifeExpectancy, greatest(gnp, LifeExpectancy) as '큰값', least(gnp,LifeExpectancy) as'작은값'
from country
where LifeExpectancy is not null
order by name
limit 10;

# 그룹함수: max, min, count, sum, avg
# City테이블에서 시별로 population의 가장 큰값, 가장 장은값, 개수, 총합, 평균값을 구하시오. 
select 
	name,
    max(Population) as 최고값,
    count(Population) as 개수,
    sum(Population) as 총합,
    avg(Population) as 평균
from city
group by name
order by 개수 desc;

select 
	countryCode, 
    max(Population) as 최고값,
    count(Population) as 개수,
    sum(Population) as 총합,
    avg(Population) as 평균
from city
where countryCode='kor'
group by countryCode
order by 개수 desc;

select *
from city
where CountryCode='kor';

# POW(A,B), POWER(A,B) A를 B만큼 제곱, SQRT 제곱근
select pow(2,3), power(2,3), sqrt(16);


#truncate(N,n) N을 소숫점 n자리까지 선택
select 
	truncate(1234.5678,1),
    truncate(1234.5678,0),
    truncate(1234.5678,-1);
    
# 문자열 관련 함수들 _ UCASE, UPPER, LCASE, LOWER
select 
	upper('abcDEF'),
    lower('abcDEF');

select
 name, upper(name) as 대문자, lower(name) as 소문자
from city;

# 문자열 관련 함수들 - 연결
# concatCONCAT(...)	괄호 안의 내용 이어붙임
# CONCAT_WS(S, ...)	괄호 안의 내용 S로 이어붙임

select concat('hello', 'this is',2026, 'hi');

# 구분자맨앞
select concat_ws('hello', 'this is',2026 , 'hi');
select concat_ws('_', 2026, 1.12,'am');

desc country;

select
	name, 
    Continent,
    Region,
    concat(name, Continent, Region) as 나라정보,
    concat_ws('_',name, Continent, Region) as 나라정보
from country;

# 문자열 SUBSTR(문자열, 시작위치, [,길이])
# 시작위치; 자르기 시작할 위치 (1부터 시작)
# 길이:몇 글자를 가져올지(생략하면 끝까지) 
# 세번째 문자부터 끝까지 자르시오
select substr('ABCDEFG',3);
#세번째 문자부터 두즐자 가져오시오
select substr('ABCDEFG',3,2);
select substr('ABCDEFG',-4);
select substr('ABCDEFG',-4,2);
select 
	left('ABCDEFG',3);

#####################################

 desc country;
 
 # 형변환
 # CASE(A as T)데이터의 형식을 바꾸는 (형변환) 함수
 # A를 T자료형으로 변환
 select
	cast(123 as char),
    cast('123' as signed),
    cast('2025.10.01' as date);
    
 

