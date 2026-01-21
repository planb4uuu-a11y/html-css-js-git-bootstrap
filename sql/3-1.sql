# 3-1강 테이블 만들고 데이터 입력하기
# 데이터베이스(스키마) 생성(만들기)
# CREATE DATABASE 데이터베이스명;
create database test;

 #사용할 데이터베이스 사용하기
 use test;
 
#데이터베이스 삭제하기
DROP DATABASE 데이터베이스명;

#데이터베이스 리스트 확인하기
SHOW DATABASES;

# C:\ProgramData\MySQL\MySQL Server 8.0\Data\
# information_schema : MySQL 내부 구조 정보 (테이블 정보, 컬럼 정보 등)
# mysql : 사용자 계정, 권한 정보
# performance_schema : 성능 모니터링용
# sys : performance_schema를 보기 쉽게 만든 뷰

# 3-1강 테이블 만들고 데이터 입력하기
# 데이터베이스(스키마) 생성(만들기)
# CREATE DATABASE 데이터베이스명;
create database test;

 #사용할 데이터베이스 사용하기
 use test;
 
#데이터베이스 삭제하기
DROP DATABASE 데이터베이스명;

#데이터베이스 리스트 확인하기
SHOW DATABASES;

# C:\ProgramData\MySQL\MySQL Server 8.0\Data\
# information_schema : MySQL 내부 구조 정보 (테이블 정보, 컬럼 정보 등)
# mysql : 사용자 계정, 권한 정보
# performance_schema : 성능 모니터링용
# sys : performance_schema를 보기 쉽게 만든 뷰

# 3-2. 테이블 생성/수정/삭제
# CREATE TABLE 테이블명 ( 
      #컬럼명 데이터타입 [제약조건], 
      #컬럼명 데이터타입 [제약조건],
      # ... 
# );

 #3-2. 테이블 생성/수정/삭제
 CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY, 
    username VARCHAR(50) NOT NULL, 
    age INT DEFAULT 0,
    email VARCHAR(100) UNIQUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

#table생성 확인하기
show tables;

#테이블의 구조 확인
desc users;

##########################
#3-2.테이블 수정  
select *
from users;
# ① 컬럼 추가하기 (ADD COLUMN) - 예: 회원에게 전화번호 컬럼 추가
alter table users
add column phone varchar(20);

# ① 컬럼 추가하기 (ADD COLUMN) - 📌 특정 위치에 넣기
alter table users
add column gender enum('M','F') after username;
 
# ② 컬럼 삭제하기 (DROP COLUMN) - 예: age 컬럼 삭제
alter table users
drop column age;

alter table users
change column username user_name varchar(50) not null;


select *
from users;

# 혼자해보기: user_name 다음에 age추가하기, age INT DEFAULT 0

alter table users
add column age int default 0 after user_name;

#user 테이블의 구조 확인 
desc users; 

#데이터타입 변경-age 컬럽을 INT- TINY INT로 변경alter
alter table users
modify column age tinyint default 0; 

# 기본값 디폴트 변경
# 예: created_at기본값을 current_timestamp -> numm가능하게 변경
alter table users
modify column created_at datetime default null;
desc users;

#테이블 이름 변경(rename to)
alter table users
rename to members;

show databases;

select *
from members;

desc members;

# 추가로 자주 쓰는 기능- phone열에 unique제약조건 추가alter
alter table members
add unique(phone); 

#추가로 자주 쓰는 기능- phone열에 not null추가

alter table members
modify column phone varchar(20) not null; 
desc members;

alter table members
-- 시작번호를 1000번으로 함
auto_increment = 1000;
desc members;

#auto_increment
#insert 시 자동으로 증가하는 숫자
#중복안됨, ull안됨
#테이블당 1개만 가능
#인덱스(pk또는 unique) 필수 
