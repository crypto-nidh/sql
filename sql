use student;
select * from stinformation;
select * from stresult;
select * from stfees;

create view age as select stid ,  stname , stage from stinformation;
select * from age ;

create view temp as select stinformation.stid, stinformation.stname, stinformation.stage,
stresult.stmarks from stinformation, stresult
where stinformation.stid = stresult.stid;
select * from temp;

alter table stresult add (SrNo int auto_increment primary key );

select * from stinformation where stage > 20;
select * from stfees where stpaidfees < 50000;
select stid, sum(stmarks)n from stresult group by stid;
select stinformation.stage, avg(stresult.stmarks) from stinformation, stresult where stinformation.stid = stresult.stid group by stinformation.stage;

