create database btth;
use btth;

create table patients (
    Patient_ID char(5) primary key,
    Full_Name varchar(100) not null,
    Admission_Time timestamp default current_timestamp
);

create table vitals_logs (
    Log_ID int primary key auto_increment,
    Patient_ID char(5),
    Heart_Rate int check (Heart_Rate > 0),
    Blood_Pressure varchar(20),
    Record_Time timestamp default current_timestamp,
    foreign key (Patient_ID) references patients(Patient_ID)
);

create view ER_Dashboard_View as
select 
    p.Patient_ID,
    p.Full_Name,
    COALESCE(v.Heart_Rate, 'Pending') as Heart_Rate,
    v.Blood_Pressure,
    v.Record_Time,
    CASE 
        WHEN v.Heart_Rate > 120 OR v.Heart_Rate < 50 THEN 'CRITICAL'
        ELSE 'STABLE'
    END as Urgency_Level
from patients p
left join vitals_logs v on p.Patient_ID = v.Patient_ID;

update ER_Dashboard_View
set Heart_Rate = 80
where Patient_ID = 'BN001';

insert into ER_Dashboard_View (Patient_ID, Full_Name, Heart_Rate, Blood_Pressure, Record_Time, Urgency_Level)
values ('BN002', 'Nguyen Van Muoi', 75, '120/80', current_timestamp, 'STABLE');