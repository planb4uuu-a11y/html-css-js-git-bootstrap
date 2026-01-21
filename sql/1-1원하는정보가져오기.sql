use world;
#############################
-- 1.테이블의 모든내용보기
select*from city;
select*from country;
select*from countrylanguage;
/*
여러줄주석
여러줄주석
여러줄주석
*/
#한줄주석
-- 
###################################
-- 2.원하는 column(열)만 골라서 보기
select name from city;
select name, CountryCode from city;
-- 열이 없는데 입력하면 그 열의 모든 행에 그 값을 채워줌
select population,1,"hello",null from city;
###########################################
-- 3.원하는 조건의 행만 가져옴(where)
-- 인구가 2,000,000만 이상인 행의 모든열 가져오기
select * from city where Population>=9000000;  
-- GNP(국민총생산) 300,000이상인 국가
select name,Population,GNP from country where GNP>=300000;
-- 국가이름을 알파벳순으로 정렬 (order by)  내림차순 desc, 오름차순 디폴트
select * from city order by name;
-- 문제
select name,Continent,Population,LifeExpectancy
from country
where Continent='Asia' and Population>=50000000
order by Population desc;


select name,Continent,Population
from country 
where Continent='Asia'
order by name; 

select name, Continent, Population
from country
where Continent='Asia'
order by Population desc;

select name, CountryCode, Population
from city
order by CountryCode asc, Population desc;

-- LIMIT {가져올 갯수} 또는 LIMIT {건너뛸 갯수}, {가져올 갯수} 를 사용하여, 원하는 위치에서 원하는 만큼만 데이터를 가져올 수 있습니다.
-- 인구가 많은 상위 5개 나라

select name, population
from country
order by population desc
limit 5;

select name, surfaceArea
from country
order by surfaceArea desc
limit 5;

select name, LifeExpectancy
from country
order by LifeExpectancy desc
limit 5;

select name, LifeExpectancy
from country
order by LifeExpectancy desc
limit 1,5;

#########################################
-- 6.원하는 별명으로 가져오기(alias)
-- AS를 사용해서 컬럼명 변경하기



select 1+2;
