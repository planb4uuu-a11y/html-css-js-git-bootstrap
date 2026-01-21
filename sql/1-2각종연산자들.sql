select 1+2;
-- 열의 이름이 difference로 나오고 값은 2.5로 나온다
select 5-2.5 as difference;
-- 열이 이름이 3*(2+4)/2로 나오고 값은 9로 나온다
select 3*(2+4)/2, 'Hello', 'df';
-- 열이 이름은 10%3으로 나오고 나눈 나머지 나온다.
select 10%3;
-- 문자열에 사칙연산을 할경우 문자는 0으로 처리함. 숫자를 문자로 처리해도 숫사로 처리함.
select 'abc'+3;
select 'abc'*3;
select '1'+3;
############################
-- 참거진 관련 연산자. true 는 1, false는 0값을 가짐
select true, false;
select !true, not 1, !false, false;
select true is true;
select true is not true;
select (true is false) is not true;
# AND, $$, ||, OR
select true and false, true or false;
select 2+3=6 or 2*3=6;
# =, !=, <>, >, >=,<,<=
select 1=1, !(1<>1), not(1<2), 1>0 is not false;

select 'A'='A', 'a'!='b', 'apple'<'bannana', 'a'< 1, 'accc'>'acca';
# 문자끼리 비교할때는 아스키 코드 로 비교함. 컴퓨터는 알파벳을 고유 숮자로 인식하기 때문
# 왼쪽부터 한 글자씩 비교, 다른 글자가 나오면 즉시 결정, 끌까지 같으면 길이 비교
# MySQL 기본 collection ;
# utf8mb4_general_ci
# ci= case-insensitive (대소문자 무시) 
# Binary를 써야만 ASCII(바이트) 비교가 된다. 
select binary 'A'='a';
select 'A'='a';
select binary 'A'<'a';
select 'A'<'B'; 
# 사전순으로 간다.a는 b봗 크므로 true
select '11'>'2';

-- 기대수명 칼럼은 0 또는 1 값으로 표시됨. 
use world;
select Name, LifeExpectancy, LifeExpectancy >= 80 as 기대수명
from country
where LifeExpectancy >= 80; 

# 연산자 BETWEEN {MIN} AND {MAX} 두 값 사이에 있음 NOT BETWEEN {MIN} AND {MAX} 두 값 사이가 아닌 곳에 있음 (양쪽끝값이 포함 이상. 이하) 

select 5 between 1 and 10; 
select 5 not between 1 and 10; 

select 'bannana' not between 'apple' and 'grape';

-- 테이블 데이터 조회에 적용하기
select *
from city;

select *
from city
where id between 1 and 4; 
 
select *
from city
where name between 'K' and 'L';
-- k부터L 까지 이름을 가진 나라를 선택할때 L까지라고 하면 L만 있는 나라는 없기 때문에 LZ를 써야 함. 

# In(...), 괄호 안의 값들 가운데 있음 NOT IN (...) 괄호 안의 값들 가운데 없음
select 1+2 in (2,3,4);
select 1+2 not in (2,3,4);
select 'hello' in (1,'hell');

select *
from city
where Name in ('Kabul');


# LIKE '... % ...'  0~N개 문자를 가진 패턴 LIKE '... _ ...'_ 갯수만큼의 문자를 가진 패턴

select 'hello' like 'hel%'; 
select 'hello' like 'H%';
select 'hello' like 'h%o';
select 'hello' like '%hello%';
select 'hello' like '%aello%';
select 'hello' like '%aello%';
select 'hello' like '______';

#city 테이블에서 name에 seoul을 포함하는 나라 조회하기
select *
from city 
where name like '%seoul%';

# city테이블에서 name이 5글자인 나라 조회하기
select *
from city 
where name like '_____';

select *
from city 
where population like '%1';

# city테이블에서 name이 s로 시작하고 4글자인 나라 조회하기
select *
from city 
where name like 's____';
