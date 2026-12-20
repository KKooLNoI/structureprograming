insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W01_01','แสดงชื่อภาควิชา','C',2000,256,100,'เขียนโปรแกรมแสดงผลดังนี้ (ไม่มี input)

Department of Computer Science and Information Sciences','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'
','Department of Computer Science and Information Sciences
',1,true from problems where code='W01_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W01_02','สี่เหลี่ยมดาว 4x4','C',2000,256,100,'เขียนโปรแกรมแสดงผลดังรูป (ไม่มี input)

****
****
****
****','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'
','****
****
****
****
',1,true from problems where code='W01_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W01_03','สามเหลี่ยม * และ +','C',2000,256,100,'เขียนโปรแกรมแสดงผลดังรูป (ไม่มี input)

*+++
**++
***+
****','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'
','*+++
**++
***+
****
',1,true from problems where code='W01_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W01_04','พีระมิด * และ +','C',2000,256,100,'เขียนโปรแกรมแสดงผลดังรูป (ไม่มี input)

+++*+++
++***++
+*****+
*******','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'
','+++*+++
++***++
+*****+
*******
',1,true from problems where code='W01_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W01_05','แสดงข้อความ I love KMUTNB','C',2000,256,100,'เขียนโปรแกรมแสดงข้อความต่อไปนี้ (รวมเครื่องหมาย " ด้วย)

"I love KMUTNB"','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'
','"I love KMUTNB"
',1,true from problems where code='W01_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W01_06','แสดงข้อความ 4 บรรทัด','C',2000,256,100,'เขียนโปรแกรมแสดงข้อความดังนี้

KOR ma di KUB
ONE TO ONE
I get Grade F
Election Cheat in TH','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'
','KOR ma di KUB
ONE TO ONE
I get Grade F
Election Cheat in TH
',1,true from problems where code='W01_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W01_07','เครื่องหมายคำพูดและ backslash','C',2000,256,100,'เขียนโปรแกรมแสดงข้อความดังนี้ (ระวังเครื่องหมาย '' " และ \)

''10 / 2 = 5''
"21 - 20 = 1"
\Who \are \YoU.','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'
','''10 / 2 = 5''
"21 - 20 = 1"
\Who \are \YoU.
',1,true from problems where code='W01_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W01_08','ข้อความมีเครื่องหมายคำพูด','C',2000,256,100,'เขียนโปรแกรมแสดงข้อความดังนี้

You "GOOD BOY"
I ''BAD boy''','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'
','You "GOOD BOY"
I ''BAD boy''
',1,true from problems where code='W01_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W02_01','บวกเลข 3 ค่า','C',2000,256,100,'เขียนโปรแกรมบวกเลข 3 ค่า โดยใช้ตัวแปร int เท่านั้น รับ input 3 ค่าทาง Console (บรรทัดละค่า) แล้วแสดงผลรวม

ตัวอย่างที่ 1
input:
3
4
5
output:
12

ตัวอย่างที่ 2
input:
1
2
3
output:
6','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3
4
5
','12
',1,false from problems where code='W02_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
2
3
','6
',1,false from problems where code='W02_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'-10
20
7
','17
',1,true from problems where code='W02_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'0
0
0
','0
',1,true from problems where code='W02_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'100
200
300
','600
',1,true from problems where code='W02_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'-1
-2
-3
','-6
',1,true from problems where code='W02_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'2147
1
1
','2149
',1,true from problems where code='W02_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W02_02','หารเลข 2 ค่า (ผลหาร และเศษ)','C',2000,256,100,'รับจำนวนเต็ม 2 ค่า (ตัวตั้ง ตัวหาร) ใช้ตัวแปร int เท่านั้น แสดงผลหารในบรรทัดแรก และแสดงเศษในบรรทัดที่สอง

ตัวอย่างที่ 1
input:
3
4
output:
0
3

ตัวอย่างที่ 2
input:
4
3
output:
1
1','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3
4
','0
3
',1,false from problems where code='W02_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'4
3
','1
1
',1,false from problems where code='W02_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'100
7
','14
2
',1,true from problems where code='W02_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'12
4
','3
0
',1,true from problems where code='W02_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'9
2
','4
1
',1,true from problems where code='W02_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'1
1
','1
0
',1,true from problems where code='W02_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'50
50
','1
0
',1,true from problems where code='W02_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'7
10
','0
7
',1,true from problems where code='W02_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W02_03','ลดราคา 5%','C',2000,256,100,'รับราคาสินค้าเป็นทศนิยม ลดราคา 5% แล้วแสดงราคาหลังลด (ทศนิยม 2 ตำแหน่ง)

ตัวอย่างที่ 1
input:
100
output:
95.00','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'100
','95.00
',1,false from problems where code='W02_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'250.4
','237.88
',1,true from problems where code='W02_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'0
','0.00
',1,true from problems where code='W02_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'1234.56
','1172.83
',1,true from problems where code='W02_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'1000
','950.00
',1,true from problems where code='W02_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'80
','76.00
',1,true from problems where code='W02_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'19.99
','18.99
',1,true from problems where code='W02_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'5.6
','5.32
',1,true from problems where code='W02_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W02_04','รับข้อความ 3 ข้อความแล้วแสดงต่อกัน','C',2000,256,100,'รับข้อความ 3 ข้อความ (คำเดียวไม่มีช่องว่าง คั่นด้วยช่องว่างหรือขึ้นบรรทัดใหม่) แล้วแสดงผลต่อกันโดยไม่มีช่องว่างคั่น

ตัวอย่างที่ 1
input:
Hello
World
C
output:
HelloWorldC','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'Hello
World
C
','HelloWorldC
',1,false from problems where code='W02_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'KMUTNB Structured Programming
','KMUTNBStructuredProgramming
',1,true from problems where code='W02_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'a b c
','abc
',1,true from problems where code='W02_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'one two three
','onetwothree
',1,true from problems where code='W02_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'x
y
z
','xyz
',1,true from problems where code='W02_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W02_05','ค่าเฉลี่ยจำนวนเต็ม 5 ตัว','C',2000,256,100,'รับจำนวนเต็ม 5 ตัว แล้วหาค่าเฉลี่ย (แสดงทศนิยม 1 ตำแหน่ง)

ตัวอย่างที่ 1
input:
1
2
3
4
5
output:
3.0','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'1
2
3
4
5
','3.0
',1,false from problems where code='W02_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'10 20 30 40 51
','30.2
',1,true from problems where code='W02_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'-5 -4 0 9 2
','0.4
',1,true from problems where code='W02_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'5 5 5 5 5
','5.0
',1,true from problems where code='W02_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'1 1 1 1 2
','1.2
',1,true from problems where code='W02_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'-10 10 -20 20 7
','1.4
',1,true from problems where code='W02_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'100 200 300 400 500
','300.0
',1,true from problems where code='W02_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W02_06','ผลรวมกำลังสอง 3 ค่า','C',2000,256,100,'รับจำนวนทศนิยม 3 ตัว นำแต่ละตัวมายกกำลัง 2 แล้วรวมกัน แสดงผลทศนิยม 2 ตำแหน่ง

ตัวอย่างที่ 1
input:
1.5 2.5 3.5
output:
20.75','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'1.5 2.5 3.5
','20.75
',1,false from problems where code='W02_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'0.1 0.2 0.3
','0.14
',1,true from problems where code='W02_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'-2 4 6.5
','62.25
',1,true from problems where code='W02_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'1 1 1
','3.00
',1,true from problems where code='W02_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'2 3 4
','29.00
',1,true from problems where code='W02_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'-1.5 0 1.5
','4.50
',1,true from problems where code='W02_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'10 10 10
','300.00
',1,true from problems where code='W02_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W02_07','ยกกำลัง 2','C',2000,256,100,'รับจำนวนทศนิยม 1 ตัว แล้วยกกำลัง 2 แสดงผลทศนิยม 2 ตำแหน่ง

ตัวอย่างที่ 1
input:
1.5
output:
2.25','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'1.5
','2.25
',1,false from problems where code='W02_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'12
','144.00
',1,true from problems where code='W02_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'-3.3
','10.89
',1,true from problems where code='W02_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'0
','0.00
',1,true from problems where code='W02_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'2
','4.00
',1,true from problems where code='W02_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'-1.5
','2.25
',1,true from problems where code='W02_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'100
','10000.00
',1,true from problems where code='W02_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'0.25
','0.06
',1,true from problems where code='W02_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W02_08','หารทศนิยม','C',2000,256,100,'รับจำนวนทศนิยม 2 ตัว นำตัวแรกเป็นตัวตั้งหารด้วยตัวที่สอง แสดงผลทศนิยม 2 ตำแหน่ง

ตัวอย่างที่ 1
input:
7 2
output:
3.50','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'7 2
','3.50
',1,false from problems where code='W02_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'10 3
','3.33
',1,true from problems where code='W02_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'-9 4
','-2.25
',1,true from problems where code='W02_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'1 4
','0.25
',1,true from problems where code='W02_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'100 8
','12.50
',1,true from problems where code='W02_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'-7 2
','-3.50
',1,true from problems where code='W02_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'5 10
','0.50
',1,true from problems where code='W02_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'0 3
','0.00
',1,true from problems where code='W02_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W02_09','Fahrenheit เป็น Celsius','C',2000,256,100,'รับอุณหภูมิ Fahrenheit (ทศนิยม) แปลงเป็น Celsius ด้วย C = (F - 32) x 5/9 แสดงทศนิยม 2 ตำแหน่ง

ตัวอย่างที่ 1
input:
212
output:
100.00','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'212
','100.00
',1,false from problems where code='W02_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'0
','-17.78
',1,true from problems where code='W02_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'98.6
','37.00
',1,true from problems where code='W02_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'32
','0.00
',1,true from problems where code='W02_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'-40
','-40.00
',1,true from problems where code='W02_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'37
','2.78
',1,true from problems where code='W02_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'50
','10.00
',1,true from problems where code='W02_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'-10
','-23.33
',1,true from problems where code='W02_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W02_10','Celsius เป็น Fahrenheit','C',2000,256,100,'รับอุณหภูมิ Celsius (ทศนิยม) แปลงเป็น Fahrenheit ด้วย F = (1.8 x C) + 32 แสดงทศนิยม 2 ตำแหน่ง

ตัวอย่างที่ 1
input:
100
output:
212.00','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'100
','212.00
',1,false from problems where code='W02_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'-40
','-40.00
',1,true from problems where code='W02_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'36.6
','97.88
',1,true from problems where code='W02_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'0
','32.00
',1,true from problems where code='W02_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'37
','98.60
',1,true from problems where code='W02_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'-10
','14.00
',1,true from problems where code='W02_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'1000
','1832.00
',1,true from problems where code='W02_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'25
','77.00
',1,true from problems where code='W02_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W02_11','Bitwise AND OR XOR','C',2000,256,100,'รับจำนวนเต็มบวก 2 ตัว แสดงผลของ AND, OR, XOR แบบบิต ตามลำดับ บรรทัดละค่า

ตัวอย่างที่ 1
input:
13
21
output:
5
29
24','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'13
21
','5
29
24
',1,false from problems where code='W02_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'255 15
','15
255
240
',1,true from problems where code='W02_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'1000 2024
','1000
2024
1024
',1,true from problems where code='W02_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'1 1
','1
1
0
',1,true from problems where code='W02_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'8 4
','0
12
12
',1,true from problems where code='W02_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'0 5
','0
5
5
',1,true from problems where code='W02_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'65535 255
','255
65535
65280
',1,true from problems where code='W02_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'12 10
','8
14
6
',1,true from problems where code='W02_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W02_12','Bit shift','C',2000,256,100,'รับจำนวนเต็ม 2 ตัว คือ ตัวเลข x และจำนวนครั้งที่ shift n
ถ้า n เป็นบวก ให้ shift ไปทางซ้าย n ครั้ง ถ้า n เป็นลบ ให้ shift ไปทางขวา |n| ครั้ง แล้วแสดงผล

ตัวอย่างที่ 1
input:
10
3
output:
80

ตัวอย่างที่ 2
input:
1024
-5
output:
32','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'10
3
','80
',1,false from problems where code='W02_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1024
-5
','32
',1,false from problems where code='W02_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'7 4
','112
',1,true from problems where code='W02_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'255 -3
','31
',1,true from problems where code='W02_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'1 0
','1
',1,true from problems where code='W02_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'1 10
','1024
',1,true from problems where code='W02_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'100 -2
','25
',1,true from problems where code='W02_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'5 -1
','2
',1,true from problems where code='W02_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,9,'3 3
','24
',1,true from problems where code='W02_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W02_15','แปลง Fahrenheit 3 ค่าเป็น Celsius','C',2000,256,100,'รับอุณหภูมิ Fahrenheit 3 ค่า แปลงเป็น Celsius ตามสูตร C = 5*(F-32)/9 แสดงผลทศนิยม 2 ตำแหน่ง บรรทัดละค่า

ตัวอย่างที่ 1
input:
15
32
0
output:
-9.44
0.00
-17.78','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'15
32
0
','-9.44
0.00
-17.78
',1,false from problems where code='W02_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'100 212 -40
','37.78
100.00
-40.00
',1,true from problems where code='W02_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'-40 -40 -40
','-40.00
-40.00
-40.00
',1,true from problems where code='W02_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'50 60 70
','10.00
15.56
21.11
',1,true from problems where code='W02_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'1 2 3
','-17.22
-16.67
-16.11
',1,true from problems where code='W02_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'212 32 0
','100.00
0.00
-17.78
',1,true from problems where code='W02_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W02_16','Median ของข้อมูล 4 ค่า','C',2000,256,100,'รับข้อมูล 4 ค่า (x1 x2 x3 x4 เรียงจากน้อยไปมาก) แสดงค่ามัธยฐาน ทศนิยม 1 ตำแหน่ง

ตัวอย่างที่ 1
input:
1
2
3
4
output:
2.5','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'1
2
3
4
','2.5
',1,false from problems where code='W02_16' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'10 20 30 41
','25.0
',1,true from problems where code='W02_16' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'-3 -2 5 9
','1.5
',1,true from problems where code='W02_16' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'1 1 1 1
','1.0
',1,true from problems where code='W02_16' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'0 5 7 100
','6.0
',1,true from problems where code='W02_16' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'-4 -2 2 4
','0.0
',1,true from problems where code='W02_16' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'2 3 4 20
','3.5
',1,true from problems where code='W02_16' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W02_17','ปริมาตรทรงกระบอก','C',2000,256,100,'รับความสูงและรัศมีของทรงกระบอก (ตามลำดับ) คำนวณปริมาตร = 3.1416 * ความสูง * รัศมี * รัศมี แสดงทศนิยม 1 ตำแหน่ง

ตัวอย่างที่ 1
input:
3.0
4.0
output:
150.8','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3.0
4.0
','150.8
',1,false from problems where code='W02_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'10 2.5
','196.4
',1,true from problems where code='W02_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'1.1 0.3
','0.3
',1,true from problems where code='W02_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'1 1
','3.1
',1,true from problems where code='W02_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'5 3
','141.4
',1,true from problems where code='W02_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'2.5 2
','31.4
',1,true from problems where code='W02_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'100 0.5
','78.5
',1,true from problems where code='W02_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'7 7
','1077.6
',1,true from problems where code='W02_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_01','เปรียบเทียบเลข 3 ค่า (มากสุด/น้อยสุด/เท่ากัน)','C',2000,256,100,'รับตัวเลข 3 ค่า (บรรทัดละค่า) เปรียบเทียบว่าตัวใดมากที่สุด น้อยที่สุด หรือเท่ากันหมด

กรณีตัวเลขไม่เท่ากัน
  บรรทัดที่ 1: ตัวเลขที่น้อยที่สุด ตามด้วย " is the lowest"
  บรรทัดที่ 2: ตัวเลขที่มากที่สุด ตามด้วย " is the greatest"
กรณีตัวเลขเท่ากันหมด
  บรรทัดที่ 1: Equal

ตัวอย่างที่ 1
input:
3
3
3
output:
Equal

ตัวอย่างที่ 2
input:
3
4
5
output:
3 is the lowest
5 is the greatest

ตัวอย่างที่ 3
input:
5
5
3
output:
3 is the lowest
5 is the greatest','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3
3
3
','Equal
',1,false from problems where code='W03_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'3
4
5
','3 is the lowest
5 is the greatest
',1,false from problems where code='W03_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'5
5
3
','3 is the lowest
5 is the greatest
',1,false from problems where code='W03_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'-7 0 -7
','-7 is the lowest
0 is the greatest
',1,true from problems where code='W03_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'9 2 9
','2 is the lowest
9 is the greatest
',1,true from problems where code='W03_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'100 -100 0
','-100 is the lowest
100 is the greatest
',1,true from problems where code='W03_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_02','เลขคู่ / เลขคี่','C',2000,256,100,'รับจำนวนเต็ม x ที่ 0 < x < INT_MAX
  ถ้า x เป็นเลขคู่ แสดง  "x is even"
  ถ้า x เป็นเลขคี่ แสดง  "x is odd"
  ถ้า x ไม่อยู่ในช่วงดังกล่าว แสดง  "0 < x < INT_MAX"  (โดย x คือค่าที่รับเข้ามา)

เช่น input -1 จะแสดง  0 < -1 < INT_MAX

ตัวอย่างที่ 1
input:
3
output:
3 is odd

ตัวอย่างที่ 2
input:
5
output:
5 is odd

ตัวอย่างที่ 3
input:
2
output:
2 is even

ตัวอย่างที่ 4
input:
-1
output:
0 < -1 < INT_MAX','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3
','3 is odd
',1,false from problems where code='W03_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'5
','5 is odd
',1,false from problems where code='W03_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'2
','2 is even
',1,false from problems where code='W03_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'-1
','0 < -1 < INT_MAX
',1,false from problems where code='W03_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'0
','0 < 0 < INT_MAX
',1,true from problems where code='W03_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'2147483646
','2147483646 is even
',1,true from problems where code='W03_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'2147483647
','0 < 2147483647 < INT_MAX
',1,true from problems where code='W03_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'1000000
','1000000 is even
',1,true from problems where code='W03_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_03','ตรวจสอบตัวเลขติดลบ','C',2000,256,100,'รับจำนวนเต็ม ถ้าเป็นตัวเลขติดลบให้แสดงข้อความ  number < 0

ตัวอย่างที่ 1
input:
-5
output:
number < 0','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'-5
','number < 0
',1,false from problems where code='W03_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'-1
','number < 0
',1,true from problems where code='W03_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'-999999
','number < 0
',1,true from problems where code='W03_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'-100
','number < 0
',1,true from problems where code='W03_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'-2147483647
','number < 0
',1,true from problems where code='W03_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'-3
','number < 0
',1,true from problems where code='W03_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'-10
','number < 0
',1,true from problems where code='W03_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_04','โบนัสแต้ม','C',2000,256,100,'รับจำนวนเต็ม (ยอด) ถ้ามากกว่า 5000 จะได้โบนัส 100 แต้ม ถ้าไม่ใช่ได้ 10 แต้ม แสดงจำนวนแต้ม

ตัวอย่างที่ 1
input:
5001
output:
100

ตัวอย่างที่ 2
input:
75
output:
10','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'5001
','100
',1,false from problems where code='W03_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'75
','10
',1,false from problems where code='W03_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'5000
','10
',1,true from problems where code='W03_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'0
','10
',1,true from problems where code='W03_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'123456
','100
',1,true from problems where code='W03_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_05','สถานะอุณหภูมิ','C',2000,256,100,'รับค่าอุณหภูมิ
  ตั้งแต่ 80 ขึ้นไป                แสดง High
  ตั้งแต่ 50 แต่น้อยกว่า 80        แสดง Medium
  ต่ำกว่า 50                       แสดง Low

ตัวอย่างที่ 1
input:
77
output:
Medium','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'77
','Medium
',1,false from problems where code='W03_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'80
','High
',1,true from problems where code='W03_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'79.9
','Medium
',1,true from problems where code='W03_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'50
','Medium
',1,true from problems where code='W03_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'49
','Low
',1,true from problems where code='W03_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'-5
','Low
',1,true from problems where code='W03_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'120
','High
',1,true from problems where code='W03_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_06','ตัวเลขที่มากกว่า','C',2000,256,100,'รับตัวเลขจำนวนเต็ม 2 ตัว แสดงค่าที่มากกว่า (ถ้าเท่ากันแสดงค่านั้น)

ตัวอย่างที่ 1
input:
20
30
output:
30','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'20
30
','30
',1,false from problems where code='W03_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'30 20
','30
',1,true from problems where code='W03_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'-5 -9
','-5
',1,true from problems where code='W03_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'7 7
','7
',1,true from problems where code='W03_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'0 -1
','0
',1,true from problems where code='W03_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'1000 999
','1000
',1,true from problems where code='W03_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'-3 -3
','-3
',1,true from problems where code='W03_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_07','ยกกำลัง 2 หรือคูณ 3','C',2000,256,100,'รับจำนวนเต็ม ถ้ามีค่ามากกว่าหรือเท่ากับ 50 ให้ยกกำลัง 2 แล้วแสดง
แต่ถ้ามีค่าน้อยกว่า 50 ให้คูณ 3 แล้วแสดง

ตัวอย่างที่ 1
input:
55
output:
3025','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'55
','3025
',1,false from problems where code='W03_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'49
','147
',1,true from problems where code='W03_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'50
','2500
',1,true from problems where code='W03_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'-4
','-12
',1,true from problems where code='W03_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'0
','0
',1,true from problems where code='W03_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_08','ตัดเกรด','C',2000,256,100,'รับคะแนน (ทศนิยมได้) แล้วตัดเกรด
  80 ขึ้นไป  = A
  70 ขึ้นไป แต่ไม่ถึง 80 = B
  60 ขึ้นไป แต่ไม่ถึง 70 = C
  50 ขึ้นไป แต่ไม่ถึง 60 = D
  ต่ำกว่า 50 = F

ตัวอย่างที่ 1
input:
49.5
output:
F','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'49.5
','F
',1,false from problems where code='W03_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'100
','A
',1,true from problems where code='W03_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'80
','A
',1,true from problems where code='W03_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'79.5
','B
',1,true from problems where code='W03_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'70
','B
',1,true from problems where code='W03_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'65
','C
',1,true from problems where code='W03_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'59.9
','D
',1,true from problems where code='W03_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'50
','D
',1,true from problems where code='W03_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,9,'0
','F
',1,true from problems where code='W03_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_09','ฝาก / ถอน / แสดงเงิน','C',2000,256,100,'รับจำนวนเต็ม (เมนู) แล้วรับตัวเลขทศนิยม (จำนวนเงิน) เงินในบัญชีเดิม 5000.50 บาท
  เมนู 1 = ฝาก   : นำจำนวนเงินมาบวกเข้าบัญชี แล้วแสดงเงินในบัญชี
  เมนู 2 = ถอน   : นำจำนวนเงินมาลบออกจากบัญชี แล้วแสดงเงินในบัญชี
  เมนู 3 หรืออื่น ๆ : แสดงเงินในบัญชีเฉย ๆ
แสดงเงินในบัญชีทศนิยม 1 ตำแหน่ง

ตัวอย่างที่ 1
input:
1
255.50
output:
5256.0','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'1
255.50
','5256.0
',1,false from problems where code='W03_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'2
1000
','4000.5
',1,true from problems where code='W03_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'3
0
','5000.5
',1,true from problems where code='W03_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'9
12
','5000.5
',1,true from problems where code='W03_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'2
200.5
','4800.0
',1,true from problems where code='W03_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'1
0.5
','5001.0
',1,true from problems where code='W03_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_10','ค่ากลาง (median) ของจำนวนเต็ม 3 ตัว','C',2000,256,100,'รับจำนวนเต็ม 3 ตัว แสดงค่ากลาง (ค่าที่อยู่ตรงกลางเมื่อเรียงลำดับ) เช่น 35 69 12 ตอบ 35

ตัวอย่างที่ 1
input:
35
69
12
output:
35','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'35
69
12
','35
',1,false from problems where code='W03_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1 2 3
','2
',1,true from problems where code='W03_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'9 9 1
','9
',1,true from problems where code='W03_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'-5 -1 -3
','-3
',1,true from problems where code='W03_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'8 8 8
','8
',1,true from problems where code='W03_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_11','คะแนนสอบ 3 คน','C',2000,256,100,'นางสาวเชอปราง สอบได้คะแนนตาม input (จำนวนเต็ม) นางสาวมิวสิค สอบได้น้อยกว่าเชอปราง 20% ส่วนนายเจมส์จิ สอบได้เป็นค่ากึ่งกลางของคนทั้งสอง
แสดงผลในรูปแบบ (ทศนิยม 2 ตำแหน่ง)

Cherprang=70.00, music=56.00, jameji=63.00

ตัวอย่างที่ 1
input:
70
output:
Cherprang=70.00, music=56.00, jameji=63.00','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'70
','Cherprang=70.00, music=56.00, jameji=63.00
',1,false from problems where code='W03_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'100
','Cherprang=100.00, music=80.00, jameji=90.00
',1,true from problems where code='W03_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'85
','Cherprang=85.00, music=68.00, jameji=76.50
',1,true from problems where code='W03_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'0
','Cherprang=0.00, music=0.00, jameji=0.00
',1,true from problems where code='W03_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'10
','Cherprang=10.00, music=8.00, jameji=9.00
',1,true from problems where code='W03_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'60
','Cherprang=60.00, music=48.00, jameji=54.00
',1,true from problems where code='W03_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'90
','Cherprang=90.00, music=72.00, jameji=81.00
',1,true from problems where code='W03_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'1
','Cherprang=1.00, music=0.80, jameji=0.90
',1,true from problems where code='W03_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_12','พื้นที่สามเหลี่ยม','C',2000,256,100,'รับความยาวฐาน (base) และความสูง (height) ของสามเหลี่ยม (จำนวนจริง) คำนวณพื้นที่ แสดงผลในรูปแบบ  Area=185.00  (ทศนิยม 2 ตำแหน่ง)

ตัวอย่างที่ 1
input:
37
10
output:
Area=185.00','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'37
10
','Area=185.00
',1,false from problems where code='W03_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'3.5 4
','Area=7.00
',1,true from problems where code='W03_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'10 10
','Area=50.00
',1,true from problems where code='W03_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'0.5 0.5
','Area=0.12
',1,true from problems where code='W03_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'4 5
','Area=10.00
',1,true from problems where code='W03_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'100 0.1
','Area=5.00
',1,true from problems where code='W03_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'7 7
','Area=24.50
',1,true from problems where code='W03_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_13','ใครสูงกว่า','C',2000,256,100,'รับชื่อ (ไม่มีช่องว่าง) และส่วนสูง (จำนวนจริง) ของนักเรียน 2 คน (ชื่อ ส่วนสูง ชื่อ ส่วนสูง) นักเรียนคนแรกสูงกว่าคนที่สอง แสดงผลว่าสูงกว่าเท่าไร ตามรูปแบบ

kak is taller than IherePin = 50.00

ตัวอย่างที่ 1
input:
kak
100
IherePin
50
output:
kak is taller than IherePin = 50.00','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'kak
100
IherePin
50
','kak is taller than IherePin = 50.00
',1,false from problems where code='W03_13' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'Mild 175.5 Nan 160
','Mild is taller than Nan = 15.50
',1,true from problems where code='W03_13' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'A 2 B 1
','A is taller than B = 1.00
',1,true from problems where code='W03_13' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'Z 300 Y 299.5
','Z is taller than Y = 0.50
',1,true from problems where code='W03_13' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'Bob 180 Tom 170.25
','Bob is taller than Tom = 9.75
',1,true from problems where code='W03_13' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'a 1000 b 1
','a is taller than b = 999.00
',1,true from problems where code='W03_13' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_14','พื้นที่วงกลม small / large','C',2000,256,100,'รับรัศมี r คำนวณพื้นที่วงกลม (PI = 3.14159)
ถ้าพื้นที่อยู่ระหว่าง 0 ถึง 300 ตารางหน่วย ให้พิมพ์ค่าพื้นที่ (%f) ตามด้วย small
ถ้าพื้นที่มากกว่า 300 ให้พิมพ์ค่าพื้นที่ ตามด้วย large

หมายเหตุ: ตัวอย่างใน PDF แสดง 21.870001 small สำหรับ r=2.7 ซึ่งไม่ตรงกับสูตร PI*r*r (ได้ 22.902251) ระบบนี้ตรวจตามสูตรที่ถูกต้อง

ตัวอย่างที่ 1
input:
2.7
output:
22.902191 small','float',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'2.7
','22.902191 small
',1,false from problems where code='W03_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'10
','314.159000 large
',1,true from problems where code='W03_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'9.77
','299.873876 small
',1,true from problems where code='W03_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'9.78
','300.488057 large
',1,true from problems where code='W03_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'0.5
','0.785397 small
',1,true from problems where code='W03_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'25
','1963.493750 large
',1,true from problems where code='W03_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_15','ราคาสินค้า + ภาษี 7% จ่ายคนละครึ่ง','C',2000,256,100,'รับราคาต่อหน่วย และจำนวนหน่วยที่ซื้อ คำนวณราคารวม + ภาษี 7% แล้วลูกค้าจ่ายครึ่งหนึ่ง (คนละครึ่ง) แสดงจำนวนเงินที่ลูกค้าต้องจ่าย ทศนิยม 2 ตำแหน่ง

ตัวอย่างที่ 1
input:
90
3
output:
144.45','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'90
3
','144.45
',1,false from problems where code='W03_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'100 1
','53.50
',1,true from problems where code='W03_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'12.5 8
','53.50
',1,true from problems where code='W03_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'33 7
','123.59
',1,true from problems where code='W03_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'50 2
','53.50
',1,true from problems where code='W03_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'1 100
','53.50
',1,true from problems where code='W03_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'7.5 4
','16.05
',1,true from problems where code='W03_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_16','sin(x) และ cos(x) จากองศา','C',2000,256,100,'รับมุมเป็นองศา (x) แสดงค่า sin(x) และ cos(x) คนละบรรทัด ทศนิยม 4 ตำแหน่ง
(แปลงองศาเป็นเรเดียนโดยใช้ π = 3.14 ตามตัวอย่าง) ใช้ฟังก์ชัน sin(), cos() ใน math.h

ตัวอย่างที่ 1
input:
90
output:
1.0000
0.0008','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'90
','1.0000
0.0008
',1,false from problems where code='W03_16' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'0
','0.0000
1.0000
',1,true from problems where code='W03_16' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'30
','0.4998
0.8662
',1,true from problems where code='W03_16' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'45
','0.7068
0.7074
',1,true from problems where code='W03_16' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'180
','0.0016
-1.0000
',1,true from problems where code='W03_16' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_17','แยกธนบัตร/เหรียญ','C',2000,256,100,'รับจำนวนเงิน a (0 <= a <= 1000000) แสดงจำนวนใบ/เหรียญของแต่ละชนิดราคา 1000, 500, 100, 50, 20, 10 และ 1 บาท ตามลำดับ (บรรทัดเดียว คั่นด้วยช่องว่าง)

ตัวอย่างที่ 1
input:
1751
output:
1 1 2 1 0 0 1','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'1751
','1 1 2 1 0 0 1
',1,false from problems where code='W03_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'0
','0 0 0 0 0 0 0
',1,true from problems where code='W03_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'1000000
','1000 0 0 0 0 0 0
',1,true from problems where code='W03_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'999
','0 1 4 1 2 0 9
',1,true from problems where code='W03_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'89
','0 0 0 1 1 1 9
',1,true from problems where code='W03_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_18','ทฤษฎีบทพีทาโกรัส','C',2000,256,100,'รับความยาวด้านประกอบมุมฉาก 2 ด้าน (จำนวนจริงบวก) คำนวณความยาวด้านตรงข้ามมุมฉาก ตอบเป็นทศนิยม 6 ตำแหน่ง

ตัวอย่างที่ 1
input:
3.000000 4.00000
output:
5.000000','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3.000000 4.00000
','5.000000
',1,false from problems where code='W03_18' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1 1
','1.414214
',1,true from problems where code='W03_18' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'5 12
','13.000000
',1,true from problems where code='W03_18' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'0.5 2.25
','2.304886
',1,true from problems where code='W03_18' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'8 15
','17.000000
',1,true from problems where code='W03_18' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'0.3 0.4
','0.500000
',1,true from problems where code='W03_18' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'100 100
','141.421356
',1,true from problems where code='W03_18' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_19','เจ้ากบน้อย','C',2000,256,100,'เจ้ากบน้อยกระโดดได้ทุกทิศทางบนระนาบ ครั้งละ X หน่วยพอดี ต้องการกระโดดจากจุด A ไปจุด B ที่อยู่ห่างกัน Y หน่วย ต้องกระโดดอย่างน้อยกี่ครั้งจึงหยุดที่จุด B พอดี
input: จำนวนเต็ม X และ Y (1 <= X,Y <= 1,000)   output: จำนวนครั้งที่น้อยที่สุด

ตัวอย่างที่ 1
input:
3 12
output:
4

ตัวอย่างที่ 2
input:
5 23
output:
5','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3 12
','4
',1,false from problems where code='W03_19' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'5 23
','5
',1,false from problems where code='W03_19' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'10 3
','2
',1,true from problems where code='W03_19' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'7 7
','1
',1,true from problems where code='W03_19' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'1 1000
','1000
',1,true from problems where code='W03_19' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'1000 1
','2
',1,true from problems where code='W03_19' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'4 9
','3
',1,true from problems where code='W03_19' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_20','เรียงตัวเลข A < B < C ตามลำดับที่กำหนด','C',2000,256,100,'บรรทัดแรก: เลขจำนวนเต็มบวก 3 ตัว (ไม่เกิน 100) ซึ่งไม่ได้เรียงลำดับ แต่ทราบว่า A < B < C
บรรทัดที่สอง: ตัวอักษร 3 ตัว (A B C เขียนติดกัน) แสดงลำดับที่ต้องการ
output: แสดงตัวเลขทั้งหมดตามลำดับที่โจทย์ต้องการ คั่นด้วยช่องว่าง 1 ช่อง

ตัวอย่างที่ 1
input:
1 5 3
ABC
output:
1 3 5

ตัวอย่างที่ 2
input:
6 4 2
CAB
output:
6 2 4','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'1 5 3
ABC
','1 3 5
',1,false from problems where code='W03_20' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'6 4 2
CAB
','6 2 4
',1,false from problems where code='W03_20' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'10 20 30
CBA
','30 20 10
',1,true from problems where code='W03_20' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'99 1 50
BAC
','50 1 99
',1,true from problems where code='W03_20' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'7 3 5
ACB
','3 7 5
',1,true from problems where code='W03_20' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W03_21','โรงงานโต๊ะ','C',2000,256,100,'คนงานคนหนึ่งผลิตโต๊ะใหญ่ได้ 6 ตัวต่อวัน และโต๊ะเล็กได้ 10 ตัวต่อวัน แผนกโต๊ะใหญ่มีคนงาน A คน แผนกโต๊ะเล็กมี B คน ลูกค้าสั่งโต๊ะใหญ่ M ตัว และโต๊ะเล็ก N ตัว
(ไม่ย้ายแผนก ทั้งสองแผนกผลิตพร้อมกันได้) คำนวณจำนวนวันที่ใช้ผลิตจนเสร็จ
input บรรทัดที่ 1: A B   บรรทัดที่ 2: M N
output: จำนวนวัน (จำนวนเต็มบวก)  ถ้าไม่มีคนงานผลิตโต๊ะที่ลูกค้าสั่งเลย ให้แสดง Unable to finish order

ตัวอย่างที่ 1
input:
1 0
17 0
output:
3

ตัวอย่างที่ 2
input:
2 2
34 34
output:
3','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'1 0
17 0
','3
',1,false from problems where code='W03_21' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'2 2
34 34
','3
',1,false from problems where code='W03_21' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'0 10
5 100
','Unable to finish order
',1,true from problems where code='W03_21' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'5 5
30 50
','1
',1,true from problems where code='W03_21' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'3 1
7 11
','2
',1,true from problems where code='W03_21' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'1 1
6 10
','1
',1,true from problems where code='W03_21' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W04_01','สามเหลี่ยมมุมฉากกลับหัว (*)','C',2000,256,100,'รับขนาดของสามเหลี่ยมมุมฉาก n แสดงรูปดาวโดยบรรทัดแรกมี n ดาว ลดลงทีละ 1 จนเหลือ 1 ดาว โดยจัดชิดขวา (เติมช่องว่างด้านหน้า)

ตัวอย่าง n=3
***
 **
  *

ตัวอย่างที่ 1
input:
3
output:
***
 **
  *

ตัวอย่างที่ 2
input:
5
output:
*****
 ****
  ***
   **
    *','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3
','***
 **
  *
',1,false from problems where code='W04_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'5
','*****
 ****
  ***
   **
    *
',1,false from problems where code='W04_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'1
','*
',1,true from problems where code='W04_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'2
','**
 *
',1,true from problems where code='W04_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'4
','****
 ***
  **
   *
',1,true from problems where code='W04_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'7
','*******
 ******
  *****
   ****
    ***
     **
      *
',1,true from problems where code='W04_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'10
','**********
 *********
  ********
   *******
    ******
     *****
      ****
       ***
        **
         *
',1,true from problems where code='W04_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W04_02','มากสุด/น้อยสุด จาก 10 ค่า','C',2000,256,100,'รับตัวเลข 10 ค่า หาค่ามากที่สุดและน้อยที่สุด
  บรรทัด 1: "<max> is the greatest"
  บรรทัด 2: "<min> is the lowest"
ถ้าค่าเท่ากันทุกค่า ให้แสดง Equal

ตัวอย่างที่ 1
input:
10 9 8 7 6 5 4 3 2 1
output:
10 is the greatest
1 is the lowest

ตัวอย่างที่ 2
input:
5 5 5 5 5 5 5 5 5 5
output:
Equal

ตัวอย่างที่ 3
input:
3 4 2 1 0 10 20 30 100 -5
output:
100 is the greatest
-5 is the lowest','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'10 9 8 7 6 5 4 3 2 1
','10 is the greatest
1 is the lowest
',1,false from problems where code='W04_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'5 5 5 5 5 5 5 5 5 5
','Equal
',1,false from problems where code='W04_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'3 4 2 1 0 10 20 30 100 -5
','100 is the greatest
-5 is the lowest
',1,false from problems where code='W04_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'-1 -2 -3 -4 -5 -6 -7 -8 -9 -10
','-1 is the greatest
-10 is the lowest
',1,true from problems where code='W04_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'0 0 0 0 0 0 0 0 0 1
','1 is the greatest
0 is the lowest
',1,true from problems where code='W04_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'7 7 7 7 7 7 7 7 7 7
','Equal
',1,true from problems where code='W04_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'1 2 3 4 5 6 7 8 9 10
','10 is the greatest
1 is the lowest
',1,true from problems where code='W04_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'1000 -1000 0 5 5 5 5 5 5 5
','1000 is the greatest
-1000 is the lowest
',1,true from problems where code='W04_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W04_03','ผลรวมจากเลขแรกถึงเลขที่สอง','C',2000,256,100,'รับตัวเลข 2 ตัว (ตัวแรกน้อยกว่าหรือเท่ากับตัวที่สอง) หาผลรวมตั้งแต่ตัวแรกถึงตัวที่สอง เช่น 2 กับ 9 คือ 2+3+...+9 = 44

ตัวอย่างที่ 1
input:
2
9
output:
44','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'2
9
','44
',1,false from problems where code='W04_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1 100
','5050
',1,true from problems where code='W04_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'5 5
','5
',1,true from problems where code='W04_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'-3 3
','0
',1,true from problems where code='W04_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'0 0
','0
',1,true from problems where code='W04_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'10 20
','165
',1,true from problems where code='W04_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'1 1
','1
',1,true from problems where code='W04_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W04_04','สี่เหลี่ยม 1|2|3|','C',2000,256,100,'รับตัวเลข n แล้วสร้างสี่เหลี่ยมขนาด n x n โดยแต่ละบรรทัดแสดง 1|2|...|n| ตัวอย่าง n=4

1|2|3|4|
1|2|3|4|
1|2|3|4|
1|2|3|4|

ตัวอย่างที่ 1
input:
4
output:
1|2|3|4|
1|2|3|4|
1|2|3|4|
1|2|3|4|','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'4
','1|2|3|4|
1|2|3|4|
1|2|3|4|
1|2|3|4|
',1,false from problems where code='W04_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
','1|
',1,true from problems where code='W04_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'2
','1|2|
1|2|
',1,true from problems where code='W04_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'3
','1|2|3|
1|2|3|
1|2|3|
',1,true from problems where code='W04_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'6
','1|2|3|4|5|6|
1|2|3|4|5|6|
1|2|3|4|5|6|
1|2|3|4|5|6|
1|2|3|4|5|6|
1|2|3|4|5|6|
',1,true from problems where code='W04_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'9
','1|2|3|4|5|6|7|8|9|
1|2|3|4|5|6|7|8|9|
1|2|3|4|5|6|7|8|9|
1|2|3|4|5|6|7|8|9|
1|2|3|4|5|6|7|8|9|
1|2|3|4|5|6|7|8|9|
1|2|3|4|5|6|7|8|9|
1|2|3|4|5|6|7|8|9|
1|2|3|4|5|6|7|8|9|
',1,true from problems where code='W04_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W04_05','สามเหลี่ยม 1| 1|2| ... (ส่ง grader)','C',2000,256,100,'รับตัวเลข n แล้วสร้างสามเหลี่ยม ตัวอย่าง n=4

1|
1|2|
1|2|3|
1|2|3|4|

ตัวอย่างที่ 1
input:
4
output:
1|
1|2|
1|2|3|
1|2|3|4|','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'4
','1|
1|2|
1|2|3|
1|2|3|4|
',1,false from problems where code='W04_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
','1|
',1,true from problems where code='W04_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'2
','1|
1|2|
',1,true from problems where code='W04_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'3
','1|
1|2|
1|2|3|
',1,true from problems where code='W04_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'5
','1|
1|2|
1|2|3|
1|2|3|4|
1|2|3|4|5|
',1,true from problems where code='W04_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'8
','1|
1|2|
1|2|3|
1|2|3|4|
1|2|3|4|5|
1|2|3|4|5|6|
1|2|3|4|5|6|7|
1|2|3|4|5|6|7|8|
',1,true from problems where code='W04_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W04_06','สามเหลี่ยมกลับหัว 1|2|3|','C',2000,256,100,'รับตัวเลข n แล้วสร้างสามเหลี่ยม ตัวอย่าง n=5

1|2|3|4|5|
1|2|3|4|
1|2|3|
1|2|
1|

ตัวอย่างที่ 1
input:
5
output:
1|2|3|4|5|
1|2|3|4|
1|2|3|
1|2|
1|','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'5
','1|2|3|4|5|
1|2|3|4|
1|2|3|
1|2|
1|
',1,false from problems where code='W04_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
','1|
',1,true from problems where code='W04_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'2
','1|2|
1|
',1,true from problems where code='W04_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'3
','1|2|3|
1|2|
1|
',1,true from problems where code='W04_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'4
','1|2|3|4|
1|2|3|
1|2|
1|
',1,true from problems where code='W04_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'7
','1|2|3|4|5|6|7|
1|2|3|4|5|6|
1|2|3|4|5|
1|2|3|4|
1|2|3|
1|2|
1|
',1,true from problems where code='W04_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W04_07','สามเหลี่ยมชิดขวา 1|2|3|','C',2000,256,100,'รับตัวเลข n สร้างสามเหลี่ยมชิดขวา แต่ละตัวเลขตามด้วย | และเว้นช่องว่างนำหน้าให้ชิดขวา (บรรทัดสุดท้ายยาวที่สุด) ตัวอย่าง n=6

     1|
    1|2|
   1|2|3|
  1|2|3|4|
 1|2|3|4|5|
1|2|3|4|5|6|

(ช่องว่างนำหน้า = n - เลขบรรทัด ตัว)

ตัวอย่างที่ 1
input:
6
output:
     1|
    1|2|
   1|2|3|
  1|2|3|4|
 1|2|3|4|5|
1|2|3|4|5|6|','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'6
','     1|
    1|2|
   1|2|3|
  1|2|3|4|
 1|2|3|4|5|
1|2|3|4|5|6|
',1,false from problems where code='W04_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
','1|
',1,true from problems where code='W04_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'2
',' 1|
1|2|
',1,true from problems where code='W04_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'3
','  1|
 1|2|
1|2|3|
',1,true from problems where code='W04_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'5
','    1|
   1|2|
  1|2|3|
 1|2|3|4|
1|2|3|4|5|
',1,true from problems where code='W04_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'8
','       1|
      1|2|
     1|2|3|
    1|2|3|4|
   1|2|3|4|5|
  1|2|3|4|5|6|
 1|2|3|4|5|6|7|
1|2|3|4|5|6|7|8|
',1,true from problems where code='W04_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W04_08','สามเหลี่ยมกลับหัวชิดขวา 1|2|3|','C',2000,256,100,'รับตัวเลข n สร้างสามเหลี่ยมกลับหัว บรรทัดแรกยาวที่สุดชิดซ้าย บรรทัดถัดไปเว้นช่องว่างนำหน้าเพิ่มทีละ 1 ตัว (ให้ปลายขวาตรงกัน) ตัวอย่าง n=7

1|2|3|4|5|6|7|
 1|2|3|4|5|6|
  1|2|3|4|5|
   1|2|3|4|
    1|2|3|
     1|2|
      1|

หมายเหตุ: รูปใน PDF จัดชิดขวาในแบบเดียวกัน (บรรทัดสุดท้ายคือ 1|)

ตัวอย่างที่ 1
input:
7
output:
1|2|3|4|5|6|7|
 1|2|3|4|5|6|
  1|2|3|4|5|
   1|2|3|4|
    1|2|3|
     1|2|
      1|','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'7
','1|2|3|4|5|6|7|
 1|2|3|4|5|6|
  1|2|3|4|5|
   1|2|3|4|
    1|2|3|
     1|2|
      1|
',1,false from problems where code='W04_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
','1|
',1,true from problems where code='W04_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'2
','1|2|
 1|
',1,true from problems where code='W04_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'3
','1|2|3|
 1|2|
  1|
',1,true from problems where code='W04_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'4
','1|2|3|4|
 1|2|3|
  1|2|
   1|
',1,true from problems where code='W04_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'6
','1|2|3|4|5|6|
 1|2|3|4|5|
  1|2|3|4|
   1|2|3|
    1|2|
     1|
',1,true from problems where code='W04_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W04_09','เลขคี่ 1 ถึง 150','C',2000,256,100,'แสดงเลขคี่ตั้งแต่ 1 ถึง 150 (คั่นด้วยช่องว่างหรือขึ้นบรรทัดใหม่ก็ได้) ไม่มี input','tokens',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'
','1
3
5
7
9
11
13
15
17
19
21
23
25
27
29
31
33
35
37
39
41
43
45
47
49
51
53
55
57
59
61
63
65
67
69
71
73
75
77
79
81
83
85
87
89
91
93
95
97
99
101
103
105
107
109
111
113
115
117
119
121
123
125
127
129
131
133
135
137
139
141
143
145
147
149
',1,true from problems where code='W04_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W04_10','เลขคู่ 200 ถึง 448','C',2000,256,100,'แสดงเลขคู่ตั้งแต่ 200 ถึง 448 (คั่นด้วยช่องว่างหรือขึ้นบรรทัดใหม่ก็ได้) ไม่มี input','tokens',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'
','200
202
204
206
208
210
212
214
216
218
220
222
224
226
228
230
232
234
236
238
240
242
244
246
248
250
252
254
256
258
260
262
264
266
268
270
272
274
276
278
280
282
284
286
288
290
292
294
296
298
300
302
304
306
308
310
312
314
316
318
320
322
324
326
328
330
332
334
336
338
340
342
344
346
348
350
352
354
356
358
360
362
364
366
368
370
372
374
376
378
380
382
384
386
388
390
392
394
396
398
400
402
404
406
408
410
412
414
416
418
420
422
424
426
428
430
432
434
436
438
440
442
444
446
448
',1,true from problems where code='W04_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W04_11','เครื่องคิดเลข','C',2000,256,100,'รับข้อมูล 3 ตัว: ตัวเลขตัวที่ 1, ตัวเลขตัวที่ 2, เครื่องหมาย (+ - * / %) แล้วแสดงผลลัพธ์ทศนิยม 2 ตำแหน่ง
ถ้า operator เป็น / หรือ % และตัวหารเป็น 0 ให้แสดง cannot divide by zero
(ตัวเลขเป็นจำนวนเต็ม; % คือหารเอาเศษ)

ตัวอย่างที่ 1
input:
1
2
+
output:
3.00','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'1
2
+
','3.00
',1,false from problems where code='W04_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'10 3 /
','3.33
',1,true from problems where code='W04_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'10 3 %
','1.00
',1,true from problems where code='W04_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'5 0 /
','cannot divide by zero
',1,true from problems where code='W04_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'5 0 %
','cannot divide by zero
',1,true from problems where code='W04_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'7 8 *
','56.00
',1,true from problems where code='W04_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'3 10 -
','-7.00
',1,true from problems where code='W04_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'-9 4 /
','-2.25
',1,true from problems where code='W04_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W04_12','คำนวณ Y จาก A B C m','C',2000,256,100,'รับจำนวนเต็ม A B C m (บรรทัดละค่า หรือในบรรทัดเดียวก็ได้) คำนวณ Y
  Y = A*m^2 + B*m + C   เมื่อ m > 7
  Y = A*m^2 - B*m - C   เมื่อ m = 7
  Y = A*m^2 + B*m       เมื่อ m < 7

ตัวอย่างที่ 1
input:
2 4 5 1
output:
6

ตัวอย่างที่ 2
input:
2 41 9 4
output:
196','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'2 4 5 1
','6
',1,false from problems where code='W04_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'2 41 9 4
','196
',1,false from problems where code='W04_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'1 1 1 7
','41
',1,true from problems where code='W04_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'3 2 1 10
','321
',1,true from problems where code='W04_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'-2 5 8 0
','0
',1,true from problems where code='W04_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'2 -3 4 8
','108
',1,true from problems where code='W04_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'1 0 0 6
','36
',1,true from problems where code='W04_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W04_13','น้ำหนักมาตรฐาน','C',2000,256,100,'รับ ชื่อ, เพศ (M/F), ส่วนสูง, น้ำหนัก (ทีละบรรทัด) น้ำหนักมาตรฐานชาย = สูง-105, หญิง = สูง-110
แสดงผลตามรูปแบบ (ชื่อ, your ideal weight is X kg, you are Y kg underweight./overweight.)

Yaya, your ideal weight is 60 kg, you are 5 kg underweight.

ถ้าน้ำหนักเท่ากับมาตรฐานให้แสดง: <ชื่อ>, your ideal weight is X kg, you are normal weight.
(ตัวเลขเป็นจำนวนเต็ม)

ตัวอย่างที่ 1
input:
Yaya
F
170
55
output:
Yaya, your ideal weight is 60 kg, you are 5 kg underweight.','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'Yaya
F
170
55
','Yaya, your ideal weight is 60 kg, you are 5 kg underweight.
',1,false from problems where code='W04_13' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'Tom M 180 90
','Tom, your ideal weight is 75 kg, you are 15 kg overweight.
',1,true from problems where code='W04_13' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'Mai F 160 50
','Mai, your ideal weight is 50 kg, you are normal weight.
',1,true from problems where code='W04_13' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'Ann F 165 70
','Ann, your ideal weight is 55 kg, you are 15 kg overweight.
',1,true from problems where code='W04_13' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'Bob M 170 65
','Bob, your ideal weight is 65 kg, you are normal weight.
',1,true from problems where code='W04_13' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'Ken M 175 70
','Ken, your ideal weight is 70 kg, you are normal weight.
',1,true from problems where code='W04_13' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W04_14','เกรดรวม (Mid 40% + Final 50% + HW 10%)','C',2000,256,100,'รับคะแนน Mid-term (เต็ม 100), Final (เต็ม 100), Homework (เต็ม 10) คำนวณคะแนนรวม
(ตามตัวอย่างใน PDF: 28, 50, 5 ได้ 41.20 จึงคิด HW ตามคะแนนที่ได้ตรง ๆ เพราะเต็ม 10 = 10%)
x = Mid*0.4 + Final*0.5 + HW
แสดง x ทศนิยม 2 ตำแหน่ง และเกรดในบรรทัดถัดไป
  90<=x<=100 A | 85<=x<90 B+ | 80<=x<85 B | 70<=x<80 C+ | 60<=x<70 C | 55<=x<60 D+ | 50<=x<55 D | x<50 F

ตัวอย่างที่ 1
input:
28
50
5
output:
41.20
F','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'28
50
5
','41.20
F
',1,false from problems where code='W04_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'100 100 10
','100.00
A
',1,true from problems where code='W04_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'80 80 5
','77.00
C+
',1,true from problems where code='W04_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'70 70 7
','70.00
C+
',1,true from problems where code='W04_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'60 50 10
','59.00
D+
',1,true from problems where code='W04_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'50 50 5
','50.00
D
',1,true from problems where code='W04_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'90 90 8
','89.00
B+
',1,true from problems where code='W04_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'0 0 0
','0.00
F
',1,true from problems where code='W04_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W04_15','แฟกทอเรียล','C',2000,256,100,'รับจำนวนเต็ม n (0 <= n <= 12) แสดง n!

ตัวอย่างที่ 1
input:
3
output:
6','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3
','6
',1,false from problems where code='W04_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'0
','1
',1,true from problems where code='W04_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'1
','1
',1,true from problems where code='W04_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'5
','120
',1,true from problems where code='W04_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'6
','720
',1,true from problems where code='W04_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'10
','3628800
',1,true from problems where code='W04_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'12
','479001600
',1,true from problems where code='W04_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W05_01','เรียงเลขคู่/เลขคี่ จากมากไปน้อย','C',2000,256,100,'รับตัวอักษร 1 ตัวก่อน: ''o'' = ต้องการเลขคี่, ''e'' = ต้องการเลขคู่ จากนั้นรับจำนวนเต็ม 10 ตัว
แสดงเลขคี่ (หรือคู่) เรียงจากมากไปน้อย คั่นด้วยช่องว่าง 1 ช่อง
ถ้าป้อนตัวอักษรอื่นให้จบโปรแกรมโดยไม่แสดงอะไร

ตัวอย่างที่ 1
input:
e
1 2 3 4 5 6 7 8 9 10
output:
10 8 6 4 2

ตัวอย่างที่ 2
input:
o
1 3 4 5 6 7 8 9 10 20
output:
9 7 5 3 1

ตัวอย่างที่ 3
input:
a
1 1 1 1 1 2 2 2 2 2
output:
','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'e
1 2 3 4 5 6 7 8 9 10
','10 8 6 4 2
',1,false from problems where code='W05_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'o
1 3 4 5 6 7 8 9 10 20
','9 7 5 3 1
',1,false from problems where code='W05_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'a
1 1 1 1 1 2 2 2 2 2
','
',1,false from problems where code='W05_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'e
10 3 8 1 6 5 4 7 2 9
','10 8 6 4 2
',1,true from problems where code='W05_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'o
2 4 6 8 10 12 14 16 18 20
','',1,true from problems where code='W05_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'e
-2 -4 0 7 7 8 8 100 -100 3
','100 8 8 0 -2 -4 -100
',1,true from problems where code='W05_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'o
-1 -3 -5 7 9 11 0 2 4 5
','11 9 7 5 -1 -3 -5
',1,true from problems where code='W05_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'x
1 2 3 4 5 6 7 8 9 10
','',1,true from problems where code='W05_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W05_02','จำนวนเฉพาะที่มากที่สุด','C',2000,256,100,'อ่านจำนวนเต็มบวกไปเรื่อย ๆ จนกว่าจะเจอ 0 หาจำนวนเฉพาะที่มีค่ามากที่สุด แสดงค่านั้น ถ้าไม่มีจำนวนเฉพาะเลยให้แสดง -1

ตัวอย่างที่ 1
input:
3 5 2 5 5 0
output:
5

ตัวอย่างที่ 2
input:
103 2 4 8 9 24 53 59 111 0
output:
103

ตัวอย่างที่ 3
input:
4 8 6 10 12 14 0
output:
-1','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3 5 2 5 5 0
','5
',1,false from problems where code='W05_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'103 2 4 8 9 24 53 59 111 0
','103
',1,false from problems where code='W05_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'4 8 6 10 12 14 0
','-1
',1,false from problems where code='W05_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'0
','-1
',1,true from problems where code='W05_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'1 0
','-1
',1,true from problems where code='W05_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'2 0
','2
',1,true from problems where code='W05_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'97 89 83 100 0
','97
',1,true from problems where code='W05_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'7919 7907 7917 0
','7919
',1,true from problems where code='W05_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W05_04','ลดทีละ 3','C',2000,256,100,'รับตัวเลข n (มากกว่า 30) แสดง n แล้วแสดงค่าที่ลดลงทีละ 3 ไปเรื่อย ๆ จนได้ค่าน้อยกว่าหรือเท่ากับ 10 (พิมพ์ตัวที่ <= 10 ก่อนแล้วจึงหยุด) บรรทัดละค่า

ตัวอย่างที่ 1
input:
40
output:
40
37
34
31
28
25
22
19
16
13
10

ตัวอย่างที่ 2
input:
41
output:
41
38
35
32
29
26
23
20
17
14
11
8','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'40
','40
37
34
31
28
25
22
19
16
13
10
',1,false from problems where code='W05_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'41
','41
38
35
32
29
26
23
20
17
14
11
8
',1,false from problems where code='W05_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'42
','42
39
36
33
30
27
24
21
18
15
12
9
',1,true from problems where code='W05_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'43
','43
40
37
34
31
28
25
22
19
16
13
10
',1,true from problems where code='W05_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'31
','31
28
25
22
19
16
13
10
',1,true from problems where code='W05_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'100
','100
97
94
91
88
85
82
79
76
73
70
67
64
61
58
55
52
49
46
43
40
37
34
31
28
25
22
19
16
13
10
',1,true from problems where code='W05_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'50
','50
47
44
41
38
35
32
29
26
23
20
17
14
11
8
',1,true from problems where code='W05_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W05_06','ตรวจจำนวนเฉพาะ','C',2000,256,100,'รับจำนวนเต็ม 1 ค่า ถ้าเป็นจำนวนเฉพาะแสดง "prime number" ถ้าไม่ใช่แสดง "No prime number"

ตัวอย่างที่ 1
input:
7
output:
prime number

ตัวอย่างที่ 2
input:
8
output:
No prime number','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'7
','prime number
',1,false from problems where code='W05_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'8
','No prime number
',1,false from problems where code='W05_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'2
','prime number
',1,true from problems where code='W05_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'1
','No prime number
',1,true from problems where code='W05_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'0
','No prime number
',1,true from problems where code='W05_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'97
','prime number
',1,true from problems where code='W05_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'100
','No prime number
',1,true from problems where code='W05_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'7919
','prime number
',1,true from problems where code='W05_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W05_07','ค่าเฉลี่ยของ n จำนวน','C',2000,256,100,'รับ n แล้วรับจำนวนทศนิยม n ตัว แสดงค่าเฉลี่ย ทศนิยม 2 ตำแหน่ง

ตัวอย่างที่ 1
input:
3
1.5 2.5 3.5
output:
2.50','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3
1.5 2.5 3.5
','2.50
',1,false from problems where code='W05_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
7
','7.00
',1,true from problems where code='W05_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'4
10 20 30 41
','25.25
',1,true from problems where code='W05_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'5
-1.5 2 3 4.25 0
','1.55
',1,true from problems where code='W05_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'2
1 2
','1.50
',1,true from problems where code='W05_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'6
100 99 98 97 96 95
','97.50
',1,true from problems where code='W05_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W05_08','ค่าเฉลี่ยจนกว่าจะเจอ 0','C',2000,256,100,'รับตัวเลขทศนิยมไปเรื่อย ๆ จนกว่าจะเจอ 0 (ไม่นับ 0) แสดงค่าเฉลี่ยของตัวเลขที่รับ ทศนิยม 2 ตำแหน่ง (รับประกันว่ามีอย่างน้อย 1 ตัวก่อน 0)

ตัวอย่างที่ 1
input:
1 2 3 0
output:
2.00','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'1 2 3 0
','2.00
',1,false from problems where code='W05_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'5 0
','5.00
',1,true from problems where code='W05_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'1.5 2.5 0
','2.00
',1,true from problems where code='W05_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'10 20 30 40 51 0
','30.20
',1,true from problems where code='W05_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'-3 3 -4 4 7 0
','1.40
',1,true from problems where code='W05_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'100 0 200
','100.00
',1,true from problems where code='W05_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W05_10','ค.ร.น. ของจำนวนเต็ม 4 ค่า','C',2000,256,100,'รับจำนวนเต็มบวก 4 ค่า แสดงค่า ค.ร.น. (LCM)

ตัวอย่างที่ 1
input:
2 3 4 5
output:
60','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'2 3 4 5
','60
',1,false from problems where code='W05_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1 1 1 1
','1
',1,true from problems where code='W05_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'6 8 12 18
','72
',1,true from problems where code='W05_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'7 7 7 7
','7
',1,true from problems where code='W05_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'10 20 30 40
','120
',1,true from problems where code='W05_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'13 17 19 23
','96577
',1,true from problems where code='W05_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W05_11','ห.ร.ม. ของจำนวนเต็ม 4 ค่า','C',2000,256,100,'รับจำนวนเต็มบวก 4 ค่า แสดงค่า ห.ร.ม. (GCD)

ตัวอย่างที่ 1
input:
12 18 24 30
output:
6','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'12 18 24 30
','6
',1,false from problems where code='W05_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1 1 1 1
','1
',1,true from problems where code='W05_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'7 14 21 28
','7
',1,true from problems where code='W05_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'17 19 23 29
','1
',1,true from problems where code='W05_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'100 200 300 400
','100
',1,true from problems where code='W05_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'48 36 60 84
','12
',1,true from problems where code='W05_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W05_12','ผลรวมจนเจอ 0 แล้วคูณตามช่วง','C',2000,256,100,'รับตัวเลขไปเรื่อย ๆ จนกว่าจะเจอ 0 หาผลรวม
  ถ้าผลรวม <= 100       ให้คูณ 0.255 แล้วแสดง
  ถ้าผลรวม > 100 ถึง 500 ให้คูณ 0.754 แล้วแสดง
  ถ้าผลรวม > 500        ให้คูณ 1.532 แล้วแสดง
แสดงผลทศนิยม 2 ตำแหน่ง

ตัวอย่างที่ 1
input:
50 50 0
output:
25.50','float',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'50 50 0
','25.50
',1,false from problems where code='W05_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'0
','0.00
',1,true from problems where code='W05_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'100 1 0
','76.15
',1,true from problems where code='W05_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'200 300 0
','377.00
',1,true from problems where code='W05_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'200 301 0
','767.53
',1,true from problems where code='W05_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'1000 2000 0
','4596.00
',1,true from problems where code='W05_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'10 20 30 0
','15.30
',1,true from problems where code='W05_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W05_15','ระยะทางรถยนต์','C',2000,256,100,'บรรทัดแรก: จำนวนช่วง n  อีก n บรรทัด: ความเร็ว (กม./ชม.) และระยะเวลา (นาที) หาระยะทางรวม (กม.)

ตัวอย่างที่ 1
input:
3
40 15
60 20
90 45
output:
97.5','float',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3
40 15
60 20
90 45
','97.5
',1,false from problems where code='W05_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
60 60
','60.00
',1,true from problems where code='W05_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'2
100 30 50 30
','75.00
',1,true from problems where code='W05_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'4
10 6 20 12 30 18 40 24
','30.00
',1,true from problems where code='W05_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'1
0 100
','0.00
',1,true from problems where code='W05_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'3
80 90 70 45 120 15
','202.50
',1,true from problems where code='W05_15' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W05_16','กำไรขายเสื้อยืด','C',2000,256,100,'ราคาจากโรงงาน: ซื้อไม่เกิน 100 ตัว ตัวละ 80 บาท, ตัวที่ 101-250 ตัวละ 70 บาท, ตัวที่ 251 ขึ้นไป ตัวละ 60 บาท
ขายต่อตัวละ 100 บาท input: ยอดจองรายวัน 7 วัน (บรรทัดเดียว) output 3 บรรทัด: ค่าใช้จ่ายที่ต้องจ่ายโรงงาน, รายได้, กำไร

ตัวอย่างที่ 1
input:
20 10 15 15 13 32 35
output:
10800
14000
3200','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'20 10 15 15 13 32 35
','10800
14000
3200
',1,false from problems where code='W05_16' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1 1 1 1 1 1 1
','560
700
140
',1,true from problems where code='W05_16' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'10 10 10 10 10 10 10
','5600
7000
1400
',1,true from problems where code='W05_16' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'50 50 50 50 50 0 0
','18500
25000
6500
',1,true from problems where code='W05_16' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'0 0 0 0 0 0 0
','0
0
0
',1,true from problems where code='W05_16' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'100 100 100 100 100 100 100
','45500
70000
24500
',1,true from problems where code='W05_16' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'14 14 14 14 14 14 14
','7840
9800
1960
',1,true from problems where code='W05_16' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W05_17','สร้างรหัสลับ 8 หลัก','C',2000,256,100,'รับจำนวนเต็มบวก สร้างรหัส 8 ตำแหน่ง
 1: 1 ถ้าเป็นเลขคู่, 0 ถ้าคี่
 2: 1 ถ้าหลักหน่วยเป็นเลขคี่, 0 ถ้าคู่
 3: คี่ -> 0 ถ้าหาร 3 ลงตัว, 1 ถ้าไม่; คู่ -> 0 ถ้าหาร 4 ลงตัว, 1 ถ้าไม่
 4: คี่ -> 0 ถ้าหาร 5 ลงตัว, 1 ถ้าไม่; คู่ -> 0 ถ้าหาร 6 ลงตัว, 1 ถ้าไม่
 5: 0 ถ้า > 10, 1 ถ้า < 10
 6: 0 ถ้า > 100, 1 ถ้า < 100
 7: 0 ถ้า > 1000, 1 ถ้า < 1000
 8: 0 ถ้า > 10000, 1 ถ้า < 10000
(ชุดทดสอบไม่มีค่าที่เท่ากับ 10, 100, 1000, 10000)

ตัวอย่างที่ 1
input:
124514
output:
10110000','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'124514
','10110000
',1,false from problems where code='W05_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'7
','01111111
',1,true from problems where code='W05_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'8
','10011111
',1,true from problems where code='W05_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'15
','01000111
',1,true from problems where code='W05_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'12
','10000111
',1,true from problems where code='W05_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'999
','01010011
',1,true from problems where code='W05_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'12345
','01000000
',1,true from problems where code='W05_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'2000
','10010001
',1,true from problems where code='W05_17' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W06_02','ดึงข้อมูลตามตำแหน่ง 3 4 9 8','C',2000,256,100,'รับตัวเลข 10 ตัวเก็บใน list (array) แสดงข้อมูลที่ตำแหน่ง (index) 3 4 9 8 ตามลำดับ คั่นด้วยช่องว่าง

ตัวอย่างที่ 1
input:
7 8 9 3 1 2 10 4 5 6
output:
3 1 6 5','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'7 8 9 3 1 2 10 4 5 6
','3 1 6 5
',1,false from problems where code='W06_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'0 1 2 3 4 5 6 7 8 9
','3 4 9 8
',1,true from problems where code='W06_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'9 8 7 6 5 4 3 2 1 0
','6 5 0 1
',1,true from problems where code='W06_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'-1 -2 -3 -4 -5 -6 -7 -8 -9 -10
','-4 -5 -10 -9
',1,true from problems where code='W06_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'100 200 300 400 500 600 700 800 900 1000
','400 500 1000 900
',1,true from problems where code='W06_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'5 5 5 5 5 5 5 5 5 5
','5 5 5 5
',1,true from problems where code='W06_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W06_03','หาตำแหน่งของค่าใน list ที่กำหนด','C',2000,256,100,'list คือ 7 8 9 3 1 2 10 4 5 6 รับตัวเลข 4 ตัว (ค่าระหว่าง 1 ถึง 10) แสดงตำแหน่ง (index เริ่มจาก 0) ของตัวเลขแต่ละตัวใน list คั่นด้วยช่องว่าง

ตัวอย่างที่ 1
input:
2 3 1 8
output:
5 3 4 1','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'2 3 1 8
','5 3 4 1
',1,false from problems where code='W06_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'7 8 9 3
','0 1 2 3
',1,true from problems where code='W06_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'10 10 10 10
','6 6 6 6
',1,true from problems where code='W06_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'6 5 4 3
','9 8 7 3
',1,true from problems where code='W06_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'1 2 3 4
','4 5 3 7
',1,true from problems where code='W06_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'9 7 8 6
','2 0 1 9
',1,true from problems where code='W06_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W06_04','list เพิ่มทีละ 1','C',2000,256,100,'รับค่า x แล้วเก็บ x, x+1, ..., x+9 ลงใน list ขนาด 10 ตัว แสดงข้อมูลที่ตำแหน่ง 0 5 8 7 4 คั่นด้วยช่องว่าง

ตัวอย่างที่ 1
input:
5
output:
5 10 13 12 9','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'5
','5 10 13 12 9
',1,false from problems where code='W06_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'0
','0 5 8 7 4
',1,true from problems where code='W06_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'-5
','-5 0 3 2 -1
',1,true from problems where code='W06_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'100
','100 105 108 107 104
',1,true from problems where code='W06_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'1
','1 6 9 8 5
',1,true from problems where code='W06_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'-20
','-20 -15 -12 -13 -16
',1,true from problems where code='W06_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W06_05','แสดงข้อมูลที่ตำแหน่งที่ระบุ','C',2000,256,100,'รับ n แล้วรับตัวเลข n ตัวเก็บใน list จากนั้นรับตัวเลขอีก 1 ตัวเป็นตำแหน่ง (index เริ่มจาก 0) แสดงข้อมูลที่ตำแหน่งนั้น

ตัวอย่างที่ 1
input:
5
1 2 3 4 5
3
output:
4','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'5
1 2 3 4 5
3
','4
',1,false from problems where code='W06_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
42
0
','42
',1,true from problems where code='W06_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'3
9 8 7
0
','9
',1,true from problems where code='W06_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'3
9 8 7
2
','7
',1,true from problems where code='W06_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'6
-1 -2 -3 -4 -5 -6
4
','-5
',1,true from problems where code='W06_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'4
10 20 30 40
1
','20
',1,true from problems where code='W06_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W06_06','มากสุด น้อยสุด และผลรวมใน list','C',2000,256,100,'รับ n แล้วรับตัวเลข n ตัวเก็บใน list แสดง ค่ามากที่สุด, ค่าน้อยที่สุด, ผลรวม (บรรทัดละค่า ตามลำดับ)

ตัวอย่างที่ 1
input:
3
12 13 100
output:
100
12
125','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3
12 13 100
','100
12
125
',1,false from problems where code='W06_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
5
','5
5
5
',1,true from problems where code='W06_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'4
-1 -2 -3 -4
','-1
-4
-10
',1,true from problems where code='W06_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'5
0 0 0 0 0
','0
0
0
',1,true from problems where code='W06_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'6
10 20 30 40 50 60
','60
10
210
',1,true from problems where code='W06_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'3
7 7 7
','7
7
21
',1,true from problems where code='W06_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W06_07','เรียงลำดับน้อยไปมาก และมากไปน้อย','C',2000,256,100,'รับ n แล้วรับตัวเลข n ตัว แสดงข้อมูลเรียงจากน้อยไปมาก 1 บรรทัด และมากไปน้อยอีก 1 บรรทัด คั่นแต่ละตัวด้วย ", " (คอมมา+ช่องว่าง)

ตัวอย่างที่ 1
input:
5
13 5 100 9 45
output:
5, 9, 13, 45, 100
100, 45, 13, 9, 5','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'5
13 5 100 9 45
','5, 9, 13, 45, 100
100, 45, 13, 9, 5
',1,false from problems where code='W06_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
7
','7
7
',1,true from problems where code='W06_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'3
3 2 1
','1, 2, 3
3, 2, 1
',1,true from problems where code='W06_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'4
-1 5 -3 0
','-3, -1, 0, 5
5, 0, -1, -3
',1,true from problems where code='W06_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'6
1 1 2 2 3 3
','1, 1, 2, 2, 3, 3
3, 3, 2, 2, 1, 1
',1,true from problems where code='W06_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'5
5 4 3 2 1
','1, 2, 3, 4, 5
5, 4, 3, 2, 1
',1,true from problems where code='W06_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W06_08','ค่าเฉลี่ย (Mean) และ Median','C',2000,256,100,'รับ n แล้วรับตัวเลขจำนวนเต็ม n ตัว แสดงค่าเฉลี่ย (ทศนิยม 2 ตำแหน่ง) และ Median
Median: เรียงค่าจากน้อยไปมาก แล้วนำค่าที่ index = (n-1)/2 (หารจำนวนเต็ม ถ้า n เป็นคู่จึงได้ตัวน้อย ไม่ต้องหาค่าเฉลี่ย 2 ตัวกลาง)
เช่น 3 1 2 5 -> เรียง 1 2 3 5 -> index 1 -> Median = 2

ตัวอย่างที่ 1
input:
4
3 1 2 5
output:
2.75
2','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'4
3 1 2 5
','2.75
2
',1,false from problems where code='W06_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
9
','9.00
9
',1,true from problems where code='W06_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'3
1 2 3
','2.00
2
',1,true from problems where code='W06_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'5
10 20 30 40 50
','30.00
30
',1,true from problems where code='W06_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'6
-3 -2 -1 1 2 3
','0.00
-1
',1,true from problems where code='W06_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'4
100 1 1 100
','50.50
1
',1,true from problems where code='W06_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W06_09','ค้นหาใน list (MEET / MISS)','C',2000,256,100,'รับ n แล้วรับตัวเลข n ตัวเก็บใน list จากนั้นรับตัวเลขที่ต้องการค้นหา ถ้าพบแสดง "MEET" ถ้าไม่พบแสดง "MISS"

ตัวอย่างที่ 1
input:
3
1 2 3
2
output:
MEET

ตัวอย่างที่ 2
input:
3
1 2 3
5
output:
MISS','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3
1 2 3
2
','MEET
',1,false from problems where code='W06_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'3
1 2 3
5
','MISS
',1,false from problems where code='W06_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'1
0
0
','MEET
',1,true from problems where code='W06_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'5
10 20 30 40 50
50
','MEET
',1,true from problems where code='W06_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'5
10 20 30 40 50
10
','MEET
',1,true from problems where code='W06_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'4
-1 -2 -3 -4
4
','MISS
',1,true from problems where code='W06_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'2
7 8
9
','MISS
',1,true from problems where code='W06_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W06_10','Fibonacci ใน list','C',2000,256,100,'เก็บลำดับ Fibonacci ใน list: index 0 = 0, index 1 = 1, index ถัดไป = ผลรวมของ 2 ตำแหน่งก่อนหน้า รับตำแหน่ง k แสดงค่าที่ตำแหน่งนั้น (k <= 90)

ตัวอย่างที่ 1
input:
6
output:
8','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'6
','8
',1,false from problems where code='W06_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'0
','0
',1,true from problems where code='W06_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'1
','1
',1,true from problems where code='W06_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'2
','1
',1,true from problems where code='W06_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'10
','55
',1,true from problems where code='W06_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'50
','12586269025
',1,true from problems where code='W06_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'90
','2880067194370816120
',1,true from problems where code='W06_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W06_11','นักวิ่ง 100 เมตร (3 อันดับแรก)','C',2000,256,100,'นักวิ่ง 10 คน รับ ID และเวลา (วินาที) ทีละบรรทัด (ID เวลา) แสดง ID ของ 3 อันดับแรกที่ใช้เวลาน้อยที่สุด ตามลำดับ บรรทัดละ ID (ไม่มีเวลาที่เท่ากัน)

ตัวอย่างที่ 1
input:
1 12
2 20
3 14
4 16
5 8
6 7
7 11
8 15
9 3
0 1
output:
0
9
6','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'1 12
2 20
3 14
4 16
5 8
6 7
7 11
8 15
9 3
0 1
','0
9
6
',1,false from problems where code='W06_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'0 10.5
1 11.5
2 12.5
3 13.5
4 14.5
5 15.5
6 16.5
7 17.5
8 18.5
9 19.5
','0
1
2
',1,true from problems where code='W06_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'0 19.5
1 18.5
2 17.5
3 16.5
4 15.5
5 14.5
6 13.5
7 12.5
8 11.5
9 10.5
','9
8
7
',1,true from problems where code='W06_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'5 12.01
6 12.02
7 12.03
1 13
2 14
3 15
4 16
8 17
9 18
0 19
','5
6
7
',1,true from problems where code='W06_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'10 9.58
11 9.69
12 9.79
13 10.1
14 10.2
15 10.3
16 10.4
17 10.5
18 10.6
19 10.7
','10
11
12
',1,true from problems where code='W06_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'0 20
1 19
2 18
3 17
4 16
5 15
6 14
7 13
8 12
9 11
','9
8
7
',1,true from problems where code='W06_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W06_12','ตรวจเลขบัตรประชาชน','C',2000,256,100,'รับเลขบัตรประชาชน 13 หลัก ตรวจ Check Digit: นำ 12 หลักแรกคูณเลขประจำตำแหน่ง (13,12,...,2) รวมกัน หารเอาเศษด้วย 11 แล้วนำ 11 ลบเศษ นำหลักหน่วยของผลลัพธ์เป็น Check Digit เทียบกับหลักที่ 13
ถูกต้องแสดง Valid ไม่ถูกต้องแสดง Invalid

ตัวอย่างที่ 1
input:
3340100019856
output:
Valid','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3340100019856
','Valid
',1,false from problems where code='W06_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1234567890129
','Invalid
',1,true from problems where code='W06_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'1234567890121
','Valid
',1,true from problems where code='W06_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'1101700203451
','Invalid
',1,true from problems where code='W06_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'1101700203452
','Invalid
',1,true from problems where code='W06_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'3100600123456
','Invalid
',1,true from problems where code='W06_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W06_13','ค่าสูงสุดและจำนวนครั้งที่ปรากฏ','C',2000,256,100,'อ่านจำนวนเต็มบวกไปเรื่อย ๆ จนกว่าจะเจอ 0 หาค่าที่มากที่สุด และนับจำนวนครั้งที่ค่านั้นปรากฏ แสดง "ค่าสูงสุด จำนวนครั้ง" คั่นด้วยช่องว่าง
(หมายเหตุ: ตัวอย่างใน PDF 3 5 2 5 5 0 ระบุว่านับได้ 4 แต่ในข้อมูลนั้น 5 ปรากฏ 3 ครั้ง ระบบนี้นับตามจริง)

ตัวอย่างที่ 1
input:
3 5 2 5 5 0
output:
5 3','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3 5 2 5 5 0
','5 3
',1,false from problems where code='W06_13' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1 0
','1 1
',1,true from problems where code='W06_13' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'7 7 7 7 0
','7 4
',1,true from problems where code='W06_13' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'1 2 3 4 5 0
','5 1
',1,true from problems where code='W06_13' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'5 4 3 2 1 5 0
','5 2
',1,true from problems where code='W06_13' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'100 1 100 50 100 100 0
','100 4
',1,true from problems where code='W06_13' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W06_14','ค่าเช่าเครื่องไอพ่นเจ็ต','C',2000,256,100,'สนามมี N แถว M คอลัมน์ ค่าไฟแต่ละช่องไม่เท่ากัน เครื่องไอพ่น 1 เครื่องบินได้ K ครั้ง ครั้งละใช้เชื้อเพลิง L บาท มีผู้เล่น C คน
ค่าใช้จ่ายรวม = ผลรวมค่าไฟทุกช่อง + C*K*L  ต้องการค่าเช่าต่อคน (จำนวนเต็ม) ที่น้อยที่สุดที่ไม่ขาดทุน
input: บรรทัด 1: N M, บรรทัด 2: L K, บรรทัด 3: C, ต่อมาอีก N บรรทัด แต่ละบรรทัดมี M จำนวน (ค่าไฟ)
output: ค่าเช่าต่อคน

ตัวอย่างที่ 1
input:
3 3
2 1
1
1 1 1
1 1 1
1 1 1
output:
11

ตัวอย่างที่ 2
input:
3 4
3 2
7
1 2 3 4
4 3 2 1
1 1 1 1
output:
10','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3 3
2 1
1
1 1 1
1 1 1
1 1 1
','11
',1,false from problems where code='W06_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'3 4
3 2
7
1 2 3 4
4 3 2 1
1 1 1 1
','10
',1,false from problems where code='W06_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'1 1
1 1
1
5
','6
',1,true from problems where code='W06_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'2 2
10 10
5
100 200
300 400
','300
',1,true from problems where code='W06_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'1 3
5 2
3
3000 3000 3000
','3010
',1,true from problems where code='W06_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'2 3
7 3
10
1 1 1
2 2 2
','22
',1,true from problems where code='W06_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'4 1
100 100
999
1
2
3
4
','10001
',1,true from problems where code='W06_14' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W07_01','เฉลี่ยคะแนนจนเจอ -1 -1','C',2000,256,100,'วนรับ ชื่อ (ไม่มีช่องว่าง) และ คะแนน จนกว่าจะเจอ  -1 -1  แล้วหาค่าเฉลี่ยของคะแนน (ไม่นับบรรทัด -1 -1) แสดงทศนิยม 2 ตำแหน่ง

ตัวอย่างที่ 1
input:
Apichit 11
man 9
paradee 14
-1 -1
output:
11.33','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'Apichit 11
man 9
paradee 14
-1 -1
','11.33
',1,false from problems where code='W07_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'A 10
-1 -1
','10.00
',1,true from problems where code='W07_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'A 1
B 2
-1 -1
','1.50
',1,true from problems where code='W07_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'x 100
y 90
z 80
w 70
-1 -1
','85.00
',1,true from problems where code='W07_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'a 5
b 6
c 7
d 8
e 9
f 10
-1 -1
','7.50
',1,true from problems where code='W07_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'p 0
q 0
r 1
-1 -1
','0.33
',1,true from problems where code='W07_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W07_02','เฉลี่ยคะแนน (ชื่อ วิชา คะแนน)','C',2000,256,100,'รับจำนวนข้อมูล n แล้ววนรับ ชื่อ วิชา คะแนน (ไม่มีช่องว่างในแต่ละคำ) n รายการ แสดงค่าเฉลี่ยของคะแนน ทศนิยม 2 ตำแหน่ง

ตัวอย่างที่ 1
input:
3
Apichit computer 11
man thai 9
paradee computer 14
output:
11.33','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3
Apichit computer 11
man thai 9
paradee computer 14
','11.33
',1,false from problems where code='W07_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
A math 100
','100.00
',1,true from problems where code='W07_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'2
A x 1
B y 2
','1.50
',1,true from problems where code='W07_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'4
a b 10
c d 20
e f 30
g h 41
','25.25
',1,true from problems where code='W07_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'3
n s 0
m s 0
k s 1
','0.33
',1,true from problems where code='W07_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'5
a x 5
b x 6
c x 7
d x 8
e x 9
','7.00
',1,true from problems where code='W07_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W07_03','ส่วนเบี่ยงเบนมาตรฐานส่วนสูง','C',2000,256,100,'รับจำนวนคน n แล้วรับส่วนสูง n ค่า คำนวณส่วนเบี่ยงเบนมาตรฐานของตัวอย่าง (sample SD) = sqrt( sum((xi - mean)^2) / (n-1) ) แสดงทศนิยม 2 ตำแหน่ง (n >= 2)

ตัวอย่างที่ 1
input:
5
160 178 169 177 168
output:
7.37

ตัวอย่างที่ 2
input:
5
185 166 172 167 177
output:
7.83','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'5
160 178 169 177 168
','7.37
',1,false from problems where code='W07_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'5
185 166 172 167 177
','7.83
',1,false from problems where code='W07_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'2
1 3
','1.41
',1,true from problems where code='W07_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'3
10 20 30
','10.00
',1,true from problems where code='W07_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'4
150 150 150 150
','0.00
',1,true from problems where code='W07_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'6
155 160 165 170 175 181
','9.63
',1,true from problems where code='W07_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'3
1.5 2.5 4
','1.26
',1,true from problems where code='W07_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W07_04','Z-score','C',2000,256,100,'รับ n แล้วรับตัวเลข n ตัวเก็บใน list หา Z-score ของทุกตัว z = (x - mean)/SD โดย SD เป็น sample SD (หารด้วย n-1) แสดงบรรทัดละค่า ทศนิยม 2 ตำแหน่ง

ตัวอย่างที่ 1
input:
3
10 12 8
output:
0.0
1.00
-1.00','float',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3
10 12 8
','0.0
1.00
-1.00
',1,false from problems where code='W07_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'2
1 3
','-0.71
0.71
',1,true from problems where code='W07_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'4
2 4 4 6
','-1.22
0.00
0.00
1.22
',1,true from problems where code='W07_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'3
100 200 300
','-1.00
0.00
1.00
',1,true from problems where code='W07_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'5
1 2 3 4 5
','-1.26
-0.63
0.00
0.63
1.26
',1,true from problems where code='W07_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'3
-1 0 1
','-1.00
0.00
1.00
',1,true from problems where code='W07_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W07_05','Mode (ถ้าซ้ำเท่ากัน เอาค่ามาก)','C',2000,256,100,'รับ n แล้วรับตัวเลข n ตัว หาค่า Mode (ค่าที่ซ้ำมากที่สุด) ถ้าซ้ำเท่ากันหลายค่าให้เอาค่าที่มากที่สุด

ตัวอย่างที่ 1
input:
4
2 2 1 1
output:
2','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'4
2 2 1 1
','2
',1,false from problems where code='W07_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
5
','5
',1,true from problems where code='W07_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'5
1 1 2 3 4
','1
',1,true from problems where code='W07_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'6
3 3 3 9 9 9
','9
',1,true from problems where code='W07_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'5
-1 -1 -2 -2 -3
','-1
',1,true from problems where code='W07_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'7
5 4 4 5 6 6 7
','6
',1,true from problems where code='W07_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W07_06','เรียงลำดับน้อยไปมาก','C',2000,256,100,'รับ n แล้วรับตัวเลข n ตัว เรียงจากน้อยไปมาก แสดงในบรรทัดเดียว คั่นด้วยช่องว่าง

ตัวอย่างที่ 1
input:
4
36 45 12 20
output:
12 20 36 45','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'4
36 45 12 20
','12 20 36 45
',1,false from problems where code='W07_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
1
','1
',1,true from problems where code='W07_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'5
5 4 3 2 1
','1 2 3 4 5
',1,true from problems where code='W07_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'5
1 2 3 4 5
','1 2 3 4 5
',1,true from problems where code='W07_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'6
-1 5 -3 0 5 2
','-3 -1 0 2 5 5
',1,true from problems where code='W07_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'3
7 7 7
','7 7 7
',1,true from problems where code='W07_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W07_07','เรียงมากไปน้อยจนกว่าจะเจอ 0','C',2000,256,100,'รับตัวเลขไปเรื่อย ๆ จนกว่าจะเจอ 0 (ไม่นับ 0) แล้วแสดงข้อมูลเรียงจากมากไปน้อย คั่นด้วยช่องว่าง

ตัวอย่างที่ 1
input:
36 45 12 20 0
output:
45 36 20 12','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'36 45 12 20 0
','45 36 20 12
',1,false from problems where code='W07_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1 0
','1
',1,true from problems where code='W07_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'1 2 3 4 5 0
','5 4 3 2 1
',1,true from problems where code='W07_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'5 4 3 2 1 0
','5 4 3 2 1
',1,true from problems where code='W07_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'-1 -5 3 0
','3 -1 -5
',1,true from problems where code='W07_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'9 9 1 1 0
','9 9 1 1
',1,true from problems where code='W07_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W07_08','เรียงเลขและข้อความ (น้อยไปมาก)','C',2000,256,100,'รับ n แล้วรับ "ตัวเลข ข้อความ" n คู่ (ข้อความไม่มีช่องว่าง ตัวเลขไม่ซ้ำกัน) เรียงจากตัวเลขน้อยไปมาก แสดงบรรทัดละคู่ ("ตัวเลข ข้อความ")

ตัวอย่างที่ 1
input:
4
36 man
45 ohm
12 IhereMimi
20 ISadPin
output:
12 IhereMimi
20 ISadPin
36 man
45 ohm','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'4
36 man
45 ohm
12 IhereMimi
20 ISadPin
','12 IhereMimi
20 ISadPin
36 man
45 ohm
',1,false from problems where code='W07_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
5 five
','5 five
',1,true from problems where code='W07_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'3
3 c
2 b
1 a
','1 a
2 b
3 c
',1,true from problems where code='W07_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'3
1 x
2 y
3 z
','1 x
2 y
3 z
',1,true from problems where code='W07_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'5
50 e
10 a
40 d
20 b
30 c
','10 a
20 b
30 c
40 d
50 e
',1,true from problems where code='W07_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'2
-1 neg
-5 more
','-5 more
-1 neg
',1,true from problems where code='W07_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W07_09','เรียงเลขและข้อความ (มากไปน้อย จนเจอ 0)','C',2000,256,100,'รับ "ตัวเลข ข้อความ" ไปเรื่อย ๆ จนกว่าจะเจอตัวเลข 0 (ไม่นับ 0) เรียงตามตัวเลขจากมากไปน้อย แสดงบรรทัดละคู่

ตัวอย่างที่ 1
input:
36 man
45 ohm
12 IhereMimi
20 ISadPin
0
output:
45 ohm
36 man
20 ISadPin
12 IhereMimi','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'36 man
45 ohm
12 IhereMimi
20 ISadPin
0
','45 ohm
36 man
20 ISadPin
12 IhereMimi
',1,false from problems where code='W07_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1 a
0
','1 a
',1,true from problems where code='W07_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'1 a
2 b
3 c
0
','3 c
2 b
1 a
',1,true from problems where code='W07_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'3 c
2 b
1 a
0
','3 c
2 b
1 a
',1,true from problems where code='W07_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'10 x
-5 y
7 z
0
','10 x
7 z
-5 y
',1,true from problems where code='W07_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'100 big
50 mid
0 end
','100 big
50 mid
',1,true from problems where code='W07_09' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W07_10','คู่จุดที่ใกล้กันมากที่สุด','C',2000,256,100,'บรรทัดแรก: จำนวนจุด n  ต่อมา n บรรทัด: พิกัด x y ของแต่ละจุด (จุดที่ 1 ถึง n)
output: หมายเลขจุดสองจุดที่ใกล้กันที่สุด (หมายเลขน้อยก่อน) และระยะห่าง ทศนิยม 2 ตำแหน่ง คั่นด้วยช่องว่าง เช่น  3 5 1.12  (ไม่มีคู่ที่ระยะเท่ากัน)

ตัวอย่างที่ 1
input:
8
-1 3
3 3
1 1
4 2
2 0.5
4 -0.5
2 -1
-1 -1
output:
3 5 1.12','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'8
-1 3
3 3
1 1
4 2
2 0.5
4 -0.5
2 -1
-1 -1
','3 5 1.12
',1,false from problems where code='W07_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'2
0 0
3 4
','1 2 5.00
',1,true from problems where code='W07_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'3
0 0
10 10
10 11
','2 3 1.00
',1,true from problems where code='W07_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'4
0 0
100 0
0 100
50 49
','1 4 70.01
',1,true from problems where code='W07_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'5
1 1
5 5
9 9
5.5 5.2
20 20
','2 4 0.54
',1,true from problems where code='W07_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'3
-5 -5
-5 5
-4 5.5
','2 3 1.12
',1,true from problems where code='W07_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W07_11','Matrix Transpose','C',2000,256,100,'บรรทัดแรก: ขนาด n  ต่อมา n บรรทัด: สมาชิกของเมทริกซ์ A ขนาด n x n  แสดงเมทริกซ์ทรานสโพส (แต่ละแถวคั่นด้วยช่องว่าง)

ตัวอย่างที่ 1
input:
4
1 5 3 7
2 6 9 2
4 10 1 0
9 0 8 7
output:
1 2 4 9
5 6 10 0
3 9 1 8
7 2 0 7','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'4
1 5 3 7
2 6 9 2
4 10 1 0
9 0 8 7
','1 2 4 9
5 6 10 0
3 9 1 8
7 2 0 7
',1,false from problems where code='W07_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
5
','5
',1,true from problems where code='W07_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'2
1 2
3 4
','1 3
2 4
',1,true from problems where code='W07_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'3
1 2 3
4 5 6
7 8 9
','1 4 7
2 5 8
3 6 9
',1,true from problems where code='W07_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'3
-1 0 1
0 0 0
5 -5 5
','-1 0 5
0 0 -5
1 0 5
',1,true from problems where code='W07_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'5
1 0 0 0 0
0 2 0 0 0
0 0 3 0 0
0 0 0 4 0
0 0 0 0 5
','1 0 0 0 0
0 2 0 0 0
0 0 3 0 0
0 0 0 4 0
0 0 0 0 5
',1,true from problems where code='W07_11' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W07_12','Matrix Addition','C',2000,256,100,'บรรทัดแรก: ขนาด n  ต่อมา n บรรทัดคือเมทริกซ์ A และอีก n บรรทัดคือเมทริกซ์ B แสดงผลบวก C = A + B (แต่ละแถวคั่นด้วยช่องว่าง)

ตัวอย่างที่ 1
input:
4
1 5 3 7
2 6 9 2
4 10 1 0
9 0 8 7
11 3 2 1
5 -5 0 4
12 1 1 3
7 5 -4 6
output:
12 8 5 8
7 1 9 6
16 11 2 3
16 5 4 13','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'4
1 5 3 7
2 6 9 2
4 10 1 0
9 0 8 7
11 3 2 1
5 -5 0 4
12 1 1 3
7 5 -4 6
','12 8 5 8
7 1 9 6
16 11 2 3
16 5 4 13
',1,false from problems where code='W07_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
2
3
','5
',1,true from problems where code='W07_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'2
1 2
3 4
5 6
7 8
','6 8
10 12
',1,true from problems where code='W07_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'2
0 0
0 0
0 0
0 0
','0 0
0 0
',1,true from problems where code='W07_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'3
1 1 1
1 1 1
1 1 1
-1 -1 -1
-1 -1 -1
-1 -1 -1
','0 0 0
0 0 0
0 0 0
',1,true from problems where code='W07_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'3
1 2 3
4 5 6
7 8 9
9 8 7
6 5 4
3 2 1
','10 10 10
10 10 10
10 10 10
',1,true from problems where code='W07_12' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W09_02','ปริมาตรทรงกระบอก (ฟังก์ชัน cylinder)','C',2000,256,100,'รับจำนวนเต็มบวก r และ h (ตามลำดับ) เรียกใช้ฟังก์ชัน cylinder เพื่อคำนวณปริมาตร = π r² h (π = 3.14) แสดงผลทศนิยม 2 ตำแหน่ง

ตัวอย่างที่ 1
input:
2 5
output:
62.80','exact',array['cylinder']::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'2 5
','62.80
',1,false from problems where code='W09_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1 1
','3.14
',1,true from problems where code='W09_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'3 4
','113.04
',1,true from problems where code='W09_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'10 10
','3140.00
',1,true from problems where code='W09_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'7 2
','307.72
',1,true from problems where code='W09_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'100 3
','94200.00
',1,true from problems where code='W09_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W09_03','ความเร็ว (ฟังก์ชัน velocity)','C',2000,256,100,'รับจำนวนเต็มบวก ระยะทาง s และเวลา t คำนวณความเร็ว v = s/t ด้วยฟังก์ชัน velocity แสดงทศนิยม 2 ตำแหน่ง

ตัวอย่างที่ 1
input:
100 8
output:
12.50','exact',array['velocity']::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'100 8
','12.50
',1,false from problems where code='W09_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'10 3
','3.33
',1,true from problems where code='W09_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'1 1
','1.00
',1,true from problems where code='W09_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'500 20
','25.00
',1,true from problems where code='W09_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'7 9
','0.78
',1,true from problems where code='W09_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'1000 7
','142.86
',1,true from problems where code='W09_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W09_07','ฟังก์ชัน f(x) (ฟังก์ชัน fx)','C',2000,256,100,'f(x) = x^2 + 2x + 3 เมื่อ x < 0 ; f(x) = 0 เมื่อ x = 0 ; f(x) = x - 2 เมื่อ x > 0
ส่วนคำนวณอยู่ในฟังก์ชัน fx รับ x และแสดงผลอยู่ใน main ห้ามใช้ตัวแปร global (แสดงเฉพาะค่า f(x))

ตัวอย่างที่ 1
input:
-3
output:
6','float',array['fx']::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'-3
','6
',1,false from problems where code='W09_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'0
','0
',1,true from problems where code='W09_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'5
','3
',1,true from problems where code='W09_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'-1
','2
',1,true from problems where code='W09_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'1
','-1
',1,true from problems where code='W09_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'-10
','83
',1,true from problems where code='W09_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W09_08','ระยะห่างสองจุด 3 มิติ (Distance)','C',2000,256,100,'รับจำนวนเต็ม 6 ตัว x1 y1 z1 x2 y2 z2 คำนวณระยะห่างด้วยฟังก์ชัน Distance แสดงทศนิยม 2 ตำแหน่ง

ตัวอย่างที่ 1
input:
0 0 0 1 2 2
output:
3.00','exact',array['Distance']::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'0 0 0 1 2 2
','3.00
',1,false from problems where code='W09_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1 1 1 1 1 1
','0.00
',1,true from problems where code='W09_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'0 0 0 1 1 1
','1.73
',1,true from problems where code='W09_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'-1 -2 -3 4 5 6
','12.45
',1,true from problems where code='W09_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'10 20 30 40 50 60
','51.96
',1,true from problems where code='W09_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'0 0 0 3 4 12
','13.00
',1,true from problems where code='W09_08' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W09_10','min / max / sum ของ Array (ฟังก์ชัน)','C',2000,256,100,'รับจำนวนเลข n แล้วรับค่าเก็บใน Array เขียนฟังก์ชัน minArray, maxArray, sumArray เพื่อหาค่าต่ำสุด ค่าสูงสุด และผลรวม แสดงผลบรรทัดละค่า (ต่ำสุด, สูงสุด, ผลรวม)

ตัวอย่างที่ 1
input:
5
3 21 14 8 10
output:
3
21
56','exact',array['minArray','maxArray','sumArray']::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'5
3 21 14 8 10
','3
21
56
',1,false from problems where code='W09_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
7
','7
7
7
',1,true from problems where code='W09_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'3
-5 0 5
','-5
5
0
',1,true from problems where code='W09_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'4
1 1 1 1
','1
1
4
',1,true from problems where code='W09_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'6
100 -100 50 -50 25 -25
','-100
100
0
',1,true from problems where code='W09_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'2
9 -9
','-9
9
0
',1,true from problems where code='W09_10' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W10_01','ดอกเบี้ยทบต้น 5% ต่อปี','C',2000,256,100,'ฝากเงิน X บาท ดอกเบี้ย 5% ต่อปี ทบต้น รับเงินฝากและจำนวนปี แสดงเงินในบัญชีเมื่อครบปี ทศนิยม 2 ตำแหน่ง (Pn = 1.05 * Pn-1)

ตัวอย่างที่ 1
input:
1000
30
output:
4321.94','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'1000
30
','4321.94
',1,false from problems where code='W10_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1000 0
','1000.00
',1,true from problems where code='W10_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'1000 1
','1050.00
',1,true from problems where code='W10_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'5000 10
','8144.47
',1,true from problems where code='W10_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'250.5 5
','319.71
',1,true from problems where code='W10_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'100000 20
','265329.77
',1,true from problems where code='W10_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W10_02','น้ำมันที่เหลือ (ลดลง 10% ต่อปี)','C',2000,256,100,'ในปี 2564 ประเทศไทยมีน้ำมัน X ล้านบาร์เรล ทุกปีใช้ไป 10% รับ X และ Y (ปี) แสดงน้ำมันที่เหลือเมื่อถึงปี Y ทศนิยม 2 ตำแหน่ง

ตัวอย่างที่ 1
input:
100000
2569
output:
59049.00','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'100000
2569
','59049.00
',1,false from problems where code='W10_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'100000 2564
','100000.00
',1,true from problems where code='W10_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'100000 2565
','90000.00
',1,true from problems where code='W10_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'500 2570
','265.72
',1,true from problems where code='W10_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'12345 2600
','278.11
',1,true from problems where code='W10_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'1 2574
','0.35
',1,true from problems where code='W10_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W10_03','Fibonacci กระต่าย','C',2000,256,100,'กระต่ายเริ่มต้น 1 คู่ เมื่ออายุครบ 2 เดือนให้กำเนิดอีก 1 คู่ รับ n (เดือน) แสดงจำนวนคู่กระต่ายทั้งหมด (ลำดับ Fibonacci: F1=1, F2=1, F3=2, ...)

ตัวอย่างที่ 1
input:
5
output:
5','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'5
','5
',1,false from problems where code='W10_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
','1
',1,true from problems where code='W10_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'2
','1
',1,true from problems where code='W10_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'3
','2
',1,true from problems where code='W10_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'10
','55
',1,true from problems where code='W10_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'20
','6765
',1,true from problems where code='W10_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'30
','832040
',1,true from problems where code='W10_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W10_04','ผลบวก 1+2+...+n ด้วย recursion','C',2000,256,100,'รับ n แสดงผลบวก 1+2+3+...+n โดยใช้ความสัมพันธ์แบบเวียนเกิด (recursion)

ตัวอย่างที่ 1
input:
5
output:
15','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'5
','15
',1,false from problems where code='W10_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
','1
',1,true from problems where code='W10_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'2
','3
',1,true from problems where code='W10_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'10
','55
',1,true from problems where code='W10_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'100
','5050
',1,true from problems where code='W10_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'1000
','500500
',1,true from problems where code='W10_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'5000
','12502500
',1,true from problems where code='W10_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W10_05','Factorial แบบ recursion (ห้ามใช้ loop)','C',2000,256,100,'รับค่า 1 ค่า แสดง factorial ในรูปแบบ  n! = ผลลัพธ์  เช่น  3! = 6  ห้ามใช้คำสั่งวนซ้ำ (for, while, do-while) ให้ใช้ recursion

ตัวอย่างที่ 1
input:
3
output:
3! = 6

ตัวอย่างที่ 2
input:
5
output:
5! = 120','exact',array[]::text[],array['for','while','do']::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3
','3! = 6
',1,false from problems where code='W10_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'5
','5! = 120
',1,false from problems where code='W10_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'0
','0! = 1
',1,true from problems where code='W10_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'1
','1! = 1
',1,true from problems where code='W10_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'2
','2! = 2
',1,true from problems where code='W10_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'7
','7! = 5040
',1,true from problems where code='W10_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'10
','10! = 3628800
',1,true from problems where code='W10_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'12
','12! = 479001600
',1,true from problems where code='W10_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W11_01','POINT: Quadrant และระยะห่างระหว่างจุด','C',2000,256,100,'ใช้ typedef struct { int x; int y; } POINT
บรรทัดแรกเป็นจำนวนจุด n (ข้อมูลทดสอบใช้ n = 2) ต่อมา n บรรทัดเป็นพิกัด x y (ไม่มีจุดบนแกน)
output: n บรรทัดแรกแสดง Quadrant (1-4) ของแต่ละจุด บรรทัดสุดท้ายแสดงระยะทางยูคลิเดียนระหว่างสองจุด

ตัวอย่างที่ 1
input:
2
2 -2
2 2
output:
4
1
4.00','float',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'2
2 -2
2 2
','4
1
4.00
',1,false from problems where code='W11_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'2
-1 1
-4 5
','2
2
5.00
',1,true from problems where code='W11_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'2
-3 -4
3 4
','3
1
10.00
',1,true from problems where code='W11_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'2
10 10
13 14
','1
1
5.00
',1,true from problems where code='W11_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'2
-100 -200
-100 200
','3
2
400.00
',1,true from problems where code='W11_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'2
1 -1
-1 -1
','4
3
2.00
',1,true from problems where code='W11_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W11_02','vector3D: FindLength','C',2000,256,100,'struct vector3D มี X, Y, Z (ทศนิยม) รับ n (ข้อมูลทดสอบใช้ n = 1) แล้วรับ X Y Z คำนวณความยาว l = sqrt(X²+Y²+Z²) ด้วยฟังก์ชัน FindLength แสดงทศนิยม 2 ตำแหน่ง

ตัวอย่างที่ 1
input:
1
0.5 1.2 2.0
output:
2.39','exact',array['FindLength']::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'1
0.5 1.2 2.0
','2.39
',1,false from problems where code='W11_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
3 4 0
','5.00
',1,true from problems where code='W11_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'1
1 1 1
','1.73
',1,true from problems where code='W11_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'1
-2 -3 -6
','7.00
',1,true from problems where code='W11_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'1
10.5 20.25 30.125
','37.79
',1,true from problems where code='W11_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'1
0 0 0
','0.00
',1,true from problems where code='W11_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W11_03','ช่องเก็บเงิน (struct)','C',2000,256,100,'รับจำนวนเงิน a (0 <= a <= 1000000) ส่งไปยังฟังก์ชันที่คืนค่า struct ซึ่งเก็บจำนวนแต่ละชนิดราคา 1000, 500, 100, 50, 20, 10, 1 บาท ตามลำดับ แสดงผลบรรทัดเดียวคั่นด้วยช่องว่าง

ตัวอย่างที่ 1
input:
1751
output:
1 1 2 1 0 0 1','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'1751
','1 1 2 1 0 0 1
',1,false from problems where code='W11_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'0
','0 0 0 0 0 0 0
',1,true from problems where code='W11_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'1
','0 0 0 0 0 0 1
',1,true from problems where code='W11_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'999
','0 1 4 1 2 0 9
',1,true from problems where code='W11_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'1000000
','1000 0 0 0 0 0 0
',1,true from problems where code='W11_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'12345
','12 0 3 0 2 0 5
',1,true from problems where code='W11_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W11_04','เรียงไพ่และรวมแต้ม','C',2000,256,100,'ไพ่ 1 ใบเขียนเป็น "ค่า+ดอก" เช่น 3C 7S AH (face: A 2 3 4 5 6 7 8 9 J Q K, suit: S H D C) A=1, 2-9 ตามเลข, J=11, Q=12, K=13
บรรทัดแรก: จำนวนไพ่ n (1..52) อีก n บรรทัด: ไพ่ (ข้อมูลทดสอบไม่มีค่า face ซ้ำกัน)
output บรรทัดที่ 1: ไพ่ทั้งหมดเรียงจากน้อยไปมาก รูปแบบ  A-H, 3-C, 7-S (คั่นด้วย ", ")
output บรรทัดที่ 2: ผลรวมแต้มของไพ่ที่ป้อนเข้ามา

ตัวอย่างที่ 1
input:
3
3C
7S
AH
output:
A-H, 3-C, 7-S
11','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3
3C
7S
AH
','A-H, 3-C, 7-S
11
',1,false from problems where code='W11_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
KS
','K-S
13
',1,true from problems where code='W11_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'2
QD
JH
','J-H, Q-D
23
',1,true from problems where code='W11_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'4
9C
2D
5H
8S
','2-D, 5-H, 8-S, 9-C
24
',1,true from problems where code='W11_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'5
AS
KH
QD
JC
9S
','A-S, 9-S, J-C, Q-D, K-H
46
',1,true from problems where code='W11_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'3
6D
4C
2H
','2-H, 4-C, 6-D
12
',1,true from problems where code='W11_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W12_01','เมนู sort / max / min (function pointer)','C',2000,256,100,'บรรทัด 1: จำนวนตัวเลข n (ไม่เกิน 100)  บรรทัด 2: ตัวเลข n ตัว (0 ถึง 10000)  บรรทัด 3: เมนู 1 = sort (น้อยไปมาก บรรทัดละค่า), 2 = max, 3 = min
ให้ใช้ pointer to function ในการเลือกฟังก์ชันตามเมนู

ตัวอย่างที่ 1
input:
5
11 65 30 7 8
1
output:
7
8
11
30
65

ตัวอย่างที่ 2
input:
3
55 6 150
2
output:
150

ตัวอย่างที่ 3
input:
3
55 6 150
3
output:
6','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'5
11 65 30 7 8
1
','7
8
11
30
65
',1,false from problems where code='W12_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'3
55 6 150
2
','150
',1,false from problems where code='W12_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'3
55 6 150
3
','6
',1,false from problems where code='W12_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'1
5
1
','5
',1,true from problems where code='W12_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'4
4 3 2 1
1
','1
2
3
4
',1,true from problems where code='W12_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'4
4 3 2 1
2
','4
',1,true from problems where code='W12_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'6
0 10000 5000 1 9999 2
3
','0
',1,true from problems where code='W12_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,8,'6
0 10000 5000 1 9999 2
2
','10000
',1,true from problems where code='W12_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W12_02','นักเรียน: คะแนนมากสุด น้อยสุด และค่าเฉลี่ย','C',2000,256,100,'บรรทัด 1: จำนวนนักเรียน n  จากนั้นรับ ชื่อ (ไม่เกิน 20 ตัวอักษร ไม่มีช่องว่าง) และ คะแนน (จำนวนเต็ม) n คน
output: บรรทัด 1 ชื่อคนที่ได้คะแนนมากที่สุด, บรรทัด 2 ชื่อคนที่ได้น้อยที่สุด, บรรทัด 3 คะแนนเฉลี่ย (ทศนิยม 4 ตำแหน่ง)  (ไม่มีคะแนนที่เท่ากัน)

ตัวอย่างที่ 1
input:
4
Apichit
16
Paradee
25
Manasawee
18
Chanida
50
output:
Chanida
Apichit
27.2500','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'4
Apichit
16
Paradee
25
Manasawee
18
Chanida
50
','Chanida
Apichit
27.2500
',1,false from problems where code='W12_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
Solo 77
','Solo
Solo
77.0000
',1,true from problems where code='W12_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'2
A 10
B 20
','B
A
15.0000
',1,true from problems where code='W12_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'3
Ann 100
Bob 50
Cat 75
','Ann
Bob
75.0000
',1,true from problems where code='W12_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'5
a 1
b 2
c 3
d 4
e 10
','e
a
4.0000
',1,true from problems where code='W12_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'3
Zed 0
Yan 9
Xia 4
','Yan
Zed
4.3333
',1,true from problems where code='W12_02' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W12_03','กลับสายอักขระ + นับตัวเลข (pointer)','C',2000,256,100,'รับสายอักขระ 1 บรรทัด (มีช่องว่างได้) แสดงสายอักขระกลับด้านจากหลังมาหน้า ในบรรทัดแรก และแสดงจำนวนตัวเลข (0-9) ที่อยู่ในสายอักขระในบรรทัดถัดไป ให้ใช้ pointer

ตัวอย่างที่ 1
input:
Computer Programming
output:
gnimmargorP retupmoC
0','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'Computer Programming
','gnimmargorP retupmoC
0
',1,false from problems where code='W12_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'abc123
','321cba
3
',1,true from problems where code='W12_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'Hello World 2024
','4202 dlroW olleH
4
',1,true from problems where code='W12_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'a
','a
0
',1,true from problems where code='W12_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'9 8 7 6 5
','5 6 7 8 9
5
',1,true from problems where code='W12_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'Never odd or even
','neve ro ddo reveN
0
',1,true from problems where code='W12_03' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W12_04','สลับตัวอักษรของ argument','C',2000,256,100,'บรรทัดแรก: จำนวน argument n  อีก n บรรทัด: argument (ความยาวเท่ากัน)  นำตัวอักษรลำดับที่ 1 ของทุก argument มาต่อกัน แล้วลำดับที่ 2 ... เช่น 123 abc xyz ได้ 1ax2by3cz  ใช้ pointer

ตัวอย่างที่ 1
input:
3
123
abc
xyz
output:
1ax2by3cz','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3
123
abc
xyz
','1ax2by3cz
',1,false from problems where code='W12_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
hello
','hello
',1,true from problems where code='W12_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'2
ab
cd
','acbd
',1,true from problems where code='W12_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'4
1234
abcd
WXYZ
5678
','1aW52bX63cY74dZ8
',1,true from problems where code='W12_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'3
aaa
bbb
ccc
','abcabcabc
',1,true from problems where code='W12_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'2
xyz
123
','x1y2z3
',1,true from problems where code='W12_04' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W13_01','Stack (ST) ด้วย struct และ pointer','C',2000,256,100,'สร้างโครงสร้าง typedef struct { int arr[10]; int t; } ST เริ่มต้น t = -1 คำสั่ง (บรรทัดละคำสั่ง)
  U x : เพิ่ม x เข้าโครงสร้าง (t เพิ่มทีละ 1 แล้วเก็บที่ arr[t])
  O   : นำข้อมูลออกที่ตำแหน่ง t แล้วแสดงค่านั้น (t ลดลง 1)
  T   : แสดงค่าที่ t ชี้อยู่ (arr[t])
  N   : แสดงขนาดปัจจุบัน (t + 1)
  X   : ออกจากโปรแกรม
แต่ละคำสั่งที่แสดงผล (O, T, N) พิมพ์บรรทัดละค่า (ข้อมูลทดสอบไม่มีการ O/T ตอนว่าง และไม่ push เกิน 10 ตัว)

ตัวอย่างที่ 1
input:
U 10
U 12
U 14
U 15
T
N
U 17
T
N
O
O
T
N
U 250
O
X
output:
15
4
17
5
17
15
14
3
250','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'U 10
U 12
U 14
U 15
T
N
U 17
T
N
O
O
T
N
U 250
O
X
','15
4
17
5
17
15
14
3
250
',1,false from problems where code='W13_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'U 5
T
N
X
','5
1
',1,true from problems where code='W13_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'U 1
U 2
U 3
O
O
O
N
X
','3
2
1
0
',1,true from problems where code='W13_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'U 7
O
U 8
O
N
X
','7
8
0
',1,true from problems where code='W13_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'U 1
U 2
U 3
U 4
U 5
U 6
U 7
U 8
U 9
U 10
N
T
O
N
X
','10
10
10
9
',1,true from problems where code='W13_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'N
U -4
T
O
N
X
','0
-4
-4
0
',1,true from problems where code='W13_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W14_01','ต้นไม้ที่มองเห็นได้','C',2000,256,100,'บรรทัดแรก: จำนวน test case n (1 <= n <= 10) อีก n บรรทัด: จำนวนต้นไม้ T ตามด้วยความสูงของต้นไม้ T ต้น (เรียงเป็นแถว)
ญาญายืนที่ปลายแถวด้านท้าย มองย้อนกลับไปทางต้นแถว ต้นไม้ต้นหนึ่งจะมองเห็นได้เมื่อสูงกว่าต้นไม้ทุกต้นที่อยู่ระหว่างตัวเรากับต้นนั้น (ต้องสูงกว่าโดยเด็ดขาด)
output: แต่ละ test case แสดงจำนวนต้นไม้ที่มองเห็นได้ บรรทัดละค่า

ตัวอย่างที่ 1
input:
3
12 1 2 3 4 5 6 7 8 9 10 11 12
8 2 13 6 1 7 2 1 3
5 15 10 10 9 8
output:
1
3
4','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3
12 1 2 3 4 5 6 7 8 9 10 11 12
8 2 13 6 1 7 2 1 3
5 15 10 10 9 8
','1
3
4
',1,false from problems where code='W14_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1
1 5
','1
',1,true from problems where code='W14_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'2
3 1 1 1
4 4 3 2 1
','1
4
',1,true from problems where code='W14_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'1
6 1 3 2 5 4 6
','1
',1,true from problems where code='W14_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'3
2 9 9
5 1 2 3 2 1
7 7 6 5 4 3 2 1
','1
3
7
',1,true from problems where code='W14_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'1
10 3 1 4 1 5 9 2 6 5 3
','4
',1,true from problems where code='W14_01' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W14_05','f(x, n) = ผลบวก x^i (i = 0..n)','C',2000,256,100,'รับ x (จำนวนจริง) และ n (จำนวนเต็ม) คำนวณ f(x, n) = Σ x^i สำหรับ i = 0 ถึง n แสดงผลทศนิยม 2 ตำแหน่ง (ยอมรับตัวเลขที่ค่าเท่ากัน)

ตัวอย่างที่ 1
input:
10 3
output:
1111.00','float',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'10 3
','1111.00
',1,false from problems where code='W14_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'2 10
','2047.00
',1,true from problems where code='W14_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'1 5
','6.00
',1,true from problems where code='W14_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'0.5 4
','1.94
',1,true from problems where code='W14_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'-2 3
','-5.00
',1,true from problems where code='W14_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'3 0
','1.00
',1,true from problems where code='W14_05' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W14_06','Recurrence ak = k^2 a(k-1) - a(k-2) + 3^k','C',2000,256,100,'รับ n, a0 และ a1 แสดงค่า a0, a1, ..., an ที่สัมพันธ์กับสมการ ak = k²·a(k-1) − a(k-2) + 3^k เมื่อ k = 2, 3, 4, ... (คั่นด้วยช่องว่าง บรรทัดเดียว)

ตัวอย่างที่ 1
input:
3 3 7
output:
3 7 34 326','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'3 3 7
','3 7 34 326
',1,false from problems where code='W14_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'1 5 6
','5 6
',1,true from problems where code='W14_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'2 0 0
','0 0 9
',1,true from problems where code='W14_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'4 1 1
','1 1 12 134 2213
',1,true from problems where code='W14_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'5 2 3
','2 3 19 195 3182 79598
',1,true from problems where code='W14_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'6 1 0
','1 0 8 99 1657 41569 1495556
',1,true from problems where code='W14_06' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) values ('W14_07','Matrix P = A x B (สมาชิก Pij = ai * bj)','C',2000,256,100,'บรรทัดแรก: N (1 <= N <= 10)  บรรทัดที่สอง: อาร์เรย์ A ขนาด N  บรรทัดที่สาม: อาร์เรย์ B ขนาด N  สร้าง Matrix P ขนาด NxN ที่ Pij = ai * bj แสดงแต่ละแถวคั่นด้วยช่องว่าง

ตัวอย่างที่ 1
input:
2
2 7
9 5
output:
18 10
63 35

ตัวอย่างที่ 2
input:
4
1 2 3 4
5 6 7 8
output:
5 6 7 8
10 12 14 16
15 18 21 24
20 24 28 32','exact',array[]::text[],array[]::text[]) on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,1,'2
2 7
9 5
','18 10
63 35
',1,false from problems where code='W14_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,2,'4
1 2 3 4
5 6 7 8
','5 6 7 8
10 12 14 16
15 18 21 24
20 24 28 32
',1,false from problems where code='W14_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,3,'1
3
4
','12
',1,true from problems where code='W14_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,4,'3
1 0 -1
2 2 2
','2 2 2
0 0 0
-2 -2 -2
',1,true from problems where code='W14_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,5,'2
-1 -2
3 4
','-3 -4
-6 -8
',1,true from problems where code='W14_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,6,'3
1 2 3
1 2 3
','1 2 3
2 4 6
3 6 9
',1,true from problems where code='W14_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) select id,7,'5
1 1 1 1 1
2 3 4 5 6
','2 3 4 5 6
2 3 4 5 6
2 3 4 5 6
2 3 4 5 6
2 3 4 5 6
',1,true from problems where code='W14_07' on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, weight=excluded.weight, is_hidden=excluded.is_hidden;
