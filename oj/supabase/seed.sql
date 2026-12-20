insert into public.problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode) values ('S01_01','นักเรียนที่สอบผ่าน (SQL)','SQL',2000,64,100,'ตาราง students(id, name, score) เขียน SELECT แสดง name และ score ของนักเรียนที่ score >= 50 เรียงจาก score มากไปน้อย (ถ้าเท่ากันเรียง name ก-ฮ/A-Z)

ส่งไฟล์ .sql ที่มีคำสั่ง SELECT คำสั่งเดียว','exact') on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode;
insert into public.test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'create table students(id integer primary key, name text, score integer);
insert into students values (1,"Ann",80),(2,"Bob",45),(3,"Cat",50),(4,"Dan",80);
','Ann|80
Dan|80
Cat|50
',1,false from public.problems where code='S01_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into public.test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'create table students(id integer primary key, name text, score integer);
insert into students values (1,"Zed",10);
','',1,false from public.problems where code='S01_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into public.test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'create table students(id integer primary key, name text, score integer);
insert into students values (1,"A",99),(2,"B",50),(3,"C",51),(4,"D",49),(5,"E",null);
','A|99
C|51
B|50
',1,true from public.problems where code='S01_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into public.problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode) values ('W04_05','บวกเลขสองจำนวน','C',1000,64,100,'รับจำนวนเต็ม 2 ค่า (คั่นด้วยช่องว่าง) แล้วแสดงผลบวก

ตัวอย่าง
  input:  1 2
  output: 3','exact') on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode;
insert into public.test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'1 2
','3
',1,false from public.problems where code='W04_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into public.test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'10 20
','30
',1,false from public.problems where code='W04_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into public.test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'-5 5
','0
',1,false from public.problems where code='W04_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into public.test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'2000000000 1000000000
','3000000000
',1,true from public.problems where code='W04_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into public.test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'-7 -8
','-15
',1,true from public.problems where code='W04_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into public.problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode) values ('W04_06','หาค่ามากสุดของ 3 จำนวน','C',1000,64,100,'รับจำนวนเต็ม 3 ค่า แล้วแสดงค่าที่มากที่สุด

ตัวอย่าง
  input:  1 2 3
  output: 3','exact') on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode;
insert into public.test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'1 2 3
','3
',1,false from public.problems where code='W04_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into public.test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'9 2 5
','9
',1,false from public.problems where code='W04_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into public.test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'4 8 4
','8
',1,false from public.problems where code='W04_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into public.test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'-3 -1 -2
','-1
',1,true from public.problems where code='W04_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into public.test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'7 7 7
','7
',1,true from public.problems where code='W04_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into public.problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode) values ('W05_01','แฟกทอเรียล (Python)','Python',1000,64,100,'รับจำนวนเต็ม n (0 <= n <= 20) แล้วแสดง n!

ตัวอย่าง
  input:  5
  output: 120','exact') on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode;
insert into public.test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'5
','120
',1,false from public.problems where code='W05_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into public.test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'0
','1
',1,false from public.problems where code='W05_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into public.test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'10
','3628800
',1,false from public.problems where code='W05_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into public.test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'20
','2432902008176640000
',1,true from public.problems where code='W05_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into public.test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'1
','1
',1,true from public.problems where code='W05_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
