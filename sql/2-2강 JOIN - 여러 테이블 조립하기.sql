select *
from city
where countrycode='kor';

select *
from country
where name='south korea';

select *
from countrylanguage;


# 2-2강 JOIN - 여러 테이블 조립하기 (country의 capital과 city의 ID가 매칭됨) 
#1.  JOIN(INNER JOIN) - 내부 조인
#기본형
SELECT 컬럼명
FROM 테이블A
INNER JOIN 테이블B
ON 테이블A.공통컬럼 = 테이블B.공통컬럼;

#나라별 수도이름 조회

SELECT country.name as 나라명, city.name as 수도명, country.continent as 대륙, country.capital, city.id
FROM city
INNER JOIN country
ON city.ID=country.capital
where country.continent='asia';

#####################
# 2. LEFT/RIGHT OUTER JOIN - 외부 조인
#왼쪽 테이블의 모든 행 + 오른쪽 테이블과 매칭되는 행만 가져옴
#2. LEFT OUTER JOIN 예제: 각 국가별로 수도 도시의 이름을 LEFT JOIN으로 출력하라.

use world;

select country.code as 국가코드, country.name as 나라명, city.name as 수도명

from country
left join city 
on country.capital=city.id;

 # 각 도시가 어느 나라에 속하는지 RIGHT JOIN으로 출력
 
select country.code as 국가코드, country.name as 나라명, city.name as 수도명
 from city
 right join country
 on city.countrycode=country.code;
 
 ## 4. LEFT vs RIGHT 비교 예제

### ✔ 예제 3 — 언어(countrylanguage) 기준으로 국가명 출력

select country.code as 국가코드, country.name as 나라명
from country
right join countrylanguage
on countrylanguage.countrycode=country.code;

select countrylanguage.language,
       country.name as countryname
from countrylanguage
left join country
on countrylanguage.countrycode=country.code;

#right join : 국가 기준으로 언어를 보여줌 
select countrylanguage.language,
       country.name as countryname
from countrylanguage
right join country
on countrylanguage.countrycode=country.code
order by countrylanguage.language;

# cross join- 교차 조인alter
select *
from city; #4079

select *
from country; #239

select *
from city, country; #9749881 

select
	city.name as cityname,
    country.name as countryname
from city
cross join country; #9749881

#예제1. 국가1개*언어 전체 조합 만들기
select # 984
 country.name as countryname,
 countrylanguage.language
from country
cross join countrylanguage
where country.code='kor';

