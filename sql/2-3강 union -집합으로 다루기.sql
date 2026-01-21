-- 3강 UNION - 집합으로 다루기
-- 1. `SELECT` 절의 **컬럼 개수가 같아야 함**
-- 2. 각 컬럼의 **자료형이 호환**되어야 함 (예: 둘 다 문자열, 둘 다 숫자 등)
-- 3. 컬럼 이름은 보통 **첫 번째 SELECT의 컬럼명**을 따름

#예제-아시아 유럽 국가 이름 합쳐서 보기
use world;

select
		name as 국가명,
        'Asia' as 국가그룹
from country
where continent = 'Asia' 

union

select
    name as 국가명,
        'Europe' as 국가그룹
from country
where continent='Europe'
