insert into public.problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement) values ('W04_05','บวกเลขสองจำนวน','C',1000,64,100,'รับจำนวนเต็ม 2 ค่า (คั่นด้วยช่องว่าง) แล้วแสดงผลบวก

ตัวอย่าง
  input:  1 2
  output: 3') on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score;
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
insert into public.problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement) values ('W04_06','หาค่ามากสุดของ 3 จำนวน','C',1000,64,100,'รับจำนวนเต็ม 3 ค่า แล้วแสดงค่าที่มากที่สุด

ตัวอย่าง
  input:  1 2 3
  output: 3') on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score;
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
