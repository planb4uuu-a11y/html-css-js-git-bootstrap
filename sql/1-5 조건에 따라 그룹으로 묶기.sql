# 1-5강. 조건에 따라 그룹으로 묶기
-- **count()**: 행의 개수를 셉니다. NULL 값을 제외하고 계산합니다.
-- **sum(컬럼명)**: 특정 열의 값을 모두 더합니다.
-- **avg(컬럼명)**: 특정 열의 평균 값을 계산합니다.
-- **min(컬럼명)**: 특정 열의 최소 값을 반환합니다.
-- **max(컬럼명)**: 특정 열의 최대 값을 반환합니다.

-- 기본구조
select 컬럼1, 컬럼2
from 테이블명
group by 컬럼1, 컬럼2

use world


-- 나라별 대표도시 최초 1개만 보고 싶다면alter
select 
	CountryCode,
    avg(name) as 대표도시
from city
group by CountryCode;

-- 우리나라 대표도시
select 
	CountryCode,
    count(name) as 대표도시
from city
where CountryCode= 'Kor'
group by CountryCode;

-- 나라별 도시 개수 보기

select 
    CountryCode,
    count(*)as 도시수
from city
group by CountryCode
order by count(*) desc;

-- count(*) :NULL여부 상관없이 모든 행 수를 셈
-- count(컬럼명) : 지정한 커럼의 NULL이 아닌 값만 셈
-- count(district 컬럼): 중복 제거 후 컬럼 값 개수 

select 
	CountryCode,
    min(name) as 대표도시,
    count(*) as 도시수	
from city
where CountryCode= 'Kor'
group by CountryCode;

-- 여러컬럼을 기준으로 그룹화하기
-- 나라별 지역별 도시 수 구하기 (우리나라)

select 
	CountryCode,
    District,
    count(*) as 도시수	
from city
where CountryCode= 'Kor'
group by CountryCode, District
order by CountryCode, count(*) desc;

-- countrylanguage 테이블에서 나라별 , 공용어 여부별 언어개수
select 
   CountryCode,
   count(*) as 언어개수, 
   IsOfficial
from countrylanguage
where CountryCode= 'Kor'
group by CountryCode, IsOfficial
order by CountryCode;


## 대륙별+정부형태별 평균기대수명
select 
	Continent,
    GovernmentForm,
    round(avg(LifeExpectancy),2) as 평균기대수명
   from country
group by Continent, GovernmentForm
order by Continent, round(avg(LifeExpectancy),2) desc;
    
# With Rollup-전체의 집계값
# continent, region 대륙과 지역별로 인구 합계를 계산하시오
# 또한 각 대륙의 소계와 전체 총합도 함께 표시되도록 sql을 작서하시오. 
select
	Continent,
    region,
    format(sum(population),0) as 총인구
from country
group by Continent, region with rollup;

select
	ifnull(continent, '촣합')as continent,
	ifnull(region, '소계/총계') as region,
    format(sum(population),0) as 총인구
from country
group by Continent, region with rollup;

### **HAVING - 그룹화된 데이터 걸러내기**
-- `HAVING` 절은 `GROUP BY` 결과에 대한 조건을 설정할 때 사용됩니다.
select 
	continent,
    format(sum(population),0) as 총인구
from country
group by continent
having sum(population) >= 500000000;

select
	CountryCode, 
    count(*) as '도시수'
    from city
group by countrycode
having count(*)>=10;

select *
from country;

select
	Region,
     round(avg(LifeExpectancy),2) as 평균기대수명
from country
group by region
having avg(LifeExpectancy) >=75
order by round(avg(LifeExpectancy),2) desc;

select
	Continent,
     round(avg(LifeExpectancy),2) as 평균기대수명
from country
where population>=1000000
group by continent
having avg(LifeExpectancy) >=70;

#대륙별로 총인구가 3억명이상, 평균기대수명이 72이상인 대륙만 조회
select
	Continent,
    sum(population) as '총인구',
    round(avg(LifeExpectancy),2) as 평균기대수명
from country
group by Continent
having avg(LifeExpectancy) >=72 and  sum(population)>=300000000;

#평균기대수명이 60이상인지 확인하는 퀴리
select
	round(avg(LifeExpectancy),2) as 평균기대수명
from country
having round(avg(LifeExpectancy),2)>=60;

select
	CountryCode,
    count(*) as '도시수'
from city
group by CountryCode
having count(*)>=20
order by count(*)
limit 5;

    
select *
 from city
 where 

    




