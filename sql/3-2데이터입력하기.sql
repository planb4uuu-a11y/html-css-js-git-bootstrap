#3-2강 데이터 입력하기 
select *
from members;

# insert into 테이블명 (컬럼1, 컬럼2, 컬럼3) 
# values (값1, 값2, 값3);
# 컬럼 순서를 몰라도됨 
-- -----------------------------------------------
# insert into 테이블명 
# values (값1, 값2, 값3); 
# 내가만들 컬럼 순서와 동일해야함. 불편함 

use test;
desc members;

#예제1- 기본적인 insert
insert into members(user_name, age, gender, email, phone)
values ('홍길동', 30, 'm', 'hong@gmail.com', '010-222-2222');

delete from members;
# error code: 1175
# where 절 없이 delete금지 설정이 켜져 있음.
delete from members
where id=1000;

alter table members
modify column created_at datetime default current_timestamp;


#예제2- 일부 컬럼만 넣기 (null허용되는 컬럼 제외 가능) 
insert into members (user_name, email, phone)
values ('김철수', 'kim@gmail.com', '010-477-4444')

#예제3- 여러 행을 한번에 삽입(batch insert) 

insert into members (user_name, email, phone,gender)
values 
	('임철수', 'kqm@gmail.com', '010-477-4464','M'),
    ('소철수', 'kwm@gmail.com', '010-473-4444','M'),
    ('감철수', 'kem@gmail.com', '010-472-4444','M'),
    ('김철수', 'krm@gmail.com', '010-417-4444','F'),
    ('염철수', 'ktm@gmail.com', '010-467-4444','M'),
    ('임철수', 'kym@gmail.com', '010-491-4441','M');

#두번째 방법##############################################################
insert into members 
values (null, '이기자',30,'f', 'aaa@gmail.com', current_timestamp(),'010-111-1111');

# 예제5 - auto_increment로 다음 번호 확인하기
select auto_increment
from information_schema.tables
where table_name='members';