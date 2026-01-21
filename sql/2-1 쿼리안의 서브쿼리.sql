# 2-1강 쿼리 안에 서브쿼리
# 비상관 서브쿼리(Uncorrelated Subquery)란 **메인 쿼리(main query)**와 **서브쿼리(subquery)**가 서로 독립적으로 실행되는 서브쿼리를 말합니다. 즉, 서브쿼리가 메인 쿼리의 값을 참조하지 않고 한 번만 실행되어 그 결과를 메인 쿼리에서 사용하는 형태입니다.
### 예시-2 where 절에서의 비상관 서브쿼리
SELECT name, population
FROM country
WHERE population > (
    SELECT AVG(population)
    FROM country
);

use world;

SELECT 
    name,
    population,
    AVG(population) OVER () AS 평균
FROM country
GROUP BY name, population
HAVING population >= AVG(population);

### 예시-2 select절에서의 비상관 서브쿼리
select
	name,
    population,
    (select avg(population) from country) as 평균인구
from country;

### 예시 3- from절에서 비상관 서브쿼리
select
	c.name,
    c.population,
    avg_tb1.평균인구
from country c,
	(select avg(population) as 평균인구 from country) avg_tb1
where c.population>avg_tb1.평균인구;

######################
# 서브쿼리의 결과값을 비교
# ALL = 모두 만족해야 함 (AND 느낌)
#`ANY` = 하나라도 만족하면 됨 (OR 느낌)
#`SOME` 은 `ANY` 와 동일하게 작동합니다.

-- 유럽 국가 중 인구가 가장 많은 나라보다 인구가 더 많은 나라
    
SELECT Name, format(Population,0), Continent
FROM country
WHERE Population > ALL (
    SELECT Population
    FROM country
    WHERE Continent = 'Europe'
)
ORDER BY Population DESC;


SELECT max(Population)
FROM country
WHERE Continent = 'Europe'
ORDER BY Population DESC;
### 146,934,000

-- > ANY 예제 — “하나라도 작은 나라보다 크다”
-- 유럽 국 중 인구가 가장 적은 나라보다 인구가 많은 나라
SELECT Name, format(Population,0), Continent
FROM country
WHERE Population > ANY (
    SELECT Population
    FROM country
    WHERE Continent = 'Europe'
)
ORDER BY Population;

SELECT min(Population)
FROM country
WHERE Continent = 'Europe'
ORDER BY Population DESC;
### 1,000

유럽의 국가 중 인구가 가장 적은 나라보다 인구가 적은 나라
SELECT Name, format(Population,0), Continent
FROM country
WHERE Population< all (
    SELECT Population
    FROM country
    WHERE Continent = 'Europe'
)
ORDER BY Population;


-- 하나라도 큰값보다 작다
-- 유럽 국가 중 한 나라라도 자신보다 인구가 많은 나라가 있으면 출력
-- 유럽의 쵀대 인구 보다 작음 146,934,000보다작은 값
SELECT Name, format(Population,0), Continent
FROM country
WHERE Population < ANY (
    SELECT Population
    FROM country
    WHERE Continent = 'Europe'
)
ORDER BY Population;

########################
# 2. 상관커리
# 상관 서브쿼리는 서브쿼리 내부에서 바깥 쿼리(메인쿼리)의 컬럼을 참조하는 서브쿼리입니다. 


-- 각 도시가 자국의 평균(각가코드별 평균) 도시 인구보다 많은 도시 찾기

select  CountryCode, avg(population) as 평균
from city
group by CountryCode;

-- 특정국가의 평균, 국가코드가 AFG # 538,025
select avg(ci2.population)
from city as ci2
where ci2.countrycode='AFG';

-- 각 도시가 자국의 평균 도시 인구보다 많은 도시 찾기
-- 국가별 평균보다 높은 도시를 조회
select ci.name, ci.countrycode, ci.population
from city as ci
where ci.population > (
	select avg(ci2.population)
	from city as ci2
	where ci2.countrycode=ci.countrycode
);

#########################
# EXISTS서브쿼리에 결과가 “하나라도 존재하면” 참(TRUE) 으로 판단 
# NOT EXISTS: 서브쿼리에 결과가 하나도 없을 때 참(TRUE)으로 
# 즉, “특정 조건을 만족하는 행이 존재하지 않는가?” 를 확인할 때 사용합니다.

# 도시(city)가 하나라도 등록된 나라(country)의 이름을 조회하라
SELECT co.code, co.name
FROM country AS co
WHERE EXISTS (
    SELECT 1
    FROM city AS ci
    WHERE ci.countrycode = co.code
);

-- “도시(city)가 하나도 없는 나라(country)의 이름을 조회하라”
SELECT co.code, co.name
FROM country AS co
WHERE NOT EXISTS (
    SELECT 1
    FROM city AS ci
    WHERE ci.countrycode = co.code
);

#4️⃣ EXISTS vs IN 차이점
# IN - 아시아(Asia) 대륙에 속한 나라들의 도시만 조회하시오.
# 1. 아시아대륙에 속산 나라코드
select code
from country
where continent='asia';

select name, countrycode
from city 
where countrycode IN(
	select code
    from country
    where continent = 'asia'
);

select c.name, c.countrycode
from city as c
where EXISTS(
	select 1
    from country as co
    where co.code=c.countrycode and co.continent='asia'
);


select *
from city;

select *
from country;

select c.name, c.countrycode
from city as c
where EXISTS(
	select 1
    from country as co
    where co.code=c.countrycode and co.continent='asia'
);




