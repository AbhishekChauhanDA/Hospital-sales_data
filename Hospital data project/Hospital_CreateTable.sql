 create database hospital_data;
 use hospital_data;

CREATE TABLE Dim_Patient (
  PatientID varchar(20) PRIMARY KEY,
  FirstName varchar(50),
  LastName varchar(50),
  Gender varchar(10),
  DOB date,
  CityStateCountry varchar(150)
);

CREATE TABLE Dim_Doctor (
  DoctorID varchar(20) PRIMARY KEY,
  FirstName varchar(50),
  LastName varchar(50),
  Gender varchar(10),
  ExperienceYears integer
);

CREATE TABLE Dim_Department (
  DepartmentID varchar(20) PRIMARY KEY,
  DepartmentName varchar(100),
  DepartmentCategory varchar(100),
  Specialization varchar(100),
  HOD varchar(30)
);

CREATE TABLE Dim_Diagnosis (
  DiagnosisID varchar(20) PRIMARY KEY,
  DiagnosisName varchar(200)
);

CREATE TABLE Dim_Treatment (
  TreatmentID varchar(20) PRIMARY KEY,
  TreatmentName varchar(100)
);

CREATE TABLE Dim_PaymentMethod (
  PaymentMethodID varchar(20) PRIMARY KEY,
  PaymentMethod varchar(50)
);

CREATE TABLE PatientVisits_2020_2021 (
  VisitID varchar(20) PRIMARY KEY,
  PatientID varchar(20),
  DoctorID varchar(20),
  DepartmentID varchar(20),
  DiagnosisID varchar(20),
  TreatmentID varchar(20),
  PaymentMethodID varchar(20),
  VisitDate date,
  VisitTime time,
  DischargeDate date,
  BillAmount decimal(18,2),
  InsuranceAmount decimal(18,2),
  SatisfactionScore integer,
  WaitTimeMinutes integer,
FOREIGN KEY (PatientID) REFERENCES Dim_Patient(PatientID),
FOREIGN KEY (DoctorID) REFERENCES Dim_Doctor(DoctorID),
FOREIGN KEY (DepartmentID) REFERENCES Dim_Department(DepartmentID),
FOREIGN KEY (DiagnosisID) REFERENCES Dim_Diagnosis(DiagnosisID),
FOREIGN KEY (TreatmentID) REFERENCES Dim_Treatment(TreatmentID),
FOREIGN KEY (PaymentMethodID) REFERENCES Dim_PaymentMethod(PaymentMethodID)
);

CREATE TABLE PatientVisits_2022_2023 (
  VisitID varchar(20) PRIMARY KEY,
  PatientID varchar(20),
  DoctorID varchar(20),
  DepartmentID varchar(20),
  DiagnosisID varchar(20),
  TreatmentID varchar(20),
  PaymentMethodID varchar(20),
  VisitDate date,
  VisitTime time,
  DischargeDate date,
  BillAmount decimal(18,2),
  InsuranceAmount decimal(18,2),
  SatisfactionScore integer,
  WaitTimeMinutes integer,
FOREIGN KEY (PatientID) REFERENCES Dim_Patient(PatientID),
FOREIGN KEY (DoctorID) REFERENCES Dim_Doctor(DoctorID),
FOREIGN KEY (DepartmentID) REFERENCES Dim_Department(DepartmentID),
FOREIGN KEY (DiagnosisID) REFERENCES Dim_Diagnosis(DiagnosisID),
FOREIGN KEY (TreatmentID) REFERENCES Dim_Treatment(TreatmentID),
FOREIGN KEY (PaymentMethodID) REFERENCES Dim_PaymentMethod(PaymentMethodID)
);

CREATE TABLE PatientVisits_2024 (
  VisitID varchar(20) PRIMARY KEY,
  PatientID varchar(20),
  DoctorID varchar(20),
  DepartmentID varchar(20),
  DiagnosisID varchar(20),
  TreatmentID varchar(20),
  PaymentMethodID varchar(20),
  VisitDate date,
  VisitTime time,
  DischargeDate date,
  BillAmount decimal(18,2),
  InsuranceAmount decimal(18,2),
  SatisfactionScore integer,
  WaitTimeMinutes integer,
FOREIGN KEY (PatientID) REFERENCES Dim_Patient(PatientID),
FOREIGN KEY (DoctorID) REFERENCES Dim_Doctor(DoctorID),
FOREIGN KEY (DepartmentID) REFERENCES Dim_Department(DepartmentID),
FOREIGN KEY (DiagnosisID) REFERENCES Dim_Diagnosis(DiagnosisID),
FOREIGN KEY (TreatmentID) REFERENCES Dim_Treatment(TreatmentID),
FOREIGN KEY (PaymentMethodID) REFERENCES Dim_PaymentMethod(PaymentMethodID)
);

CREATE TABLE PatientVisits_2025 (
  VisitID varchar(20) PRIMARY KEY,
  PatientID varchar(20),
  DoctorID varchar(20),
  DepartmentID varchar(20),
  DiagnosisID varchar(20),
  TreatmentID varchar(20),
  PaymentMethodID varchar(20),
  VisitDate date,
  VisitTime time,
  DischargeDate date,
  BillAmount decimal(18,2),
  InsuranceAmount decimal(18,2),
  SatisfactionScore integer,
  WaitTimeMinutes integer,
FOREIGN KEY (PatientID) REFERENCES Dim_Patient(PatientID),
FOREIGN KEY (DoctorID) REFERENCES Dim_Doctor(DoctorID),
FOREIGN KEY (DepartmentID) REFERENCES Dim_Department(DepartmentID),
FOREIGN KEY (DiagnosisID) REFERENCES Dim_Diagnosis(DiagnosisID),
FOREIGN KEY (TreatmentID) REFERENCES Dim_Treatment(TreatmentID),
FOREIGN KEY (PaymentMethodID) REFERENCES Dim_PaymentMethod(PaymentMethodID)
);

select name from sys.tables
select * from Dim_Patient;
select * from Dim_Doctor;
select * from Dim_Department;
select * from Dim_Treatment;
select * from Dim_PaymentMethod;
select * from PatientVisits_2020_2021;
select * from PatientVisits_2022_2023;
select  * from PatientVisits_2024;
select * from PatientVisits_2025;

-- starting cleaning process

-- Data Cleaning (Patient Table)
---- Remove patient rows where FirstName is missing
select * from Dim_Patient;
delete from Dim_Patient
where FirstName is null;

---- Standardize FirstName and LastName to proper case and create a new FullName column  
update Dim_Patient
set fullname =
concat( concat(
upper(left(trim(firstname),1)),
lower(right(trim(firstname),len(trim(firstname))-1))),' ',
concat(
upper(left(trim(LastName),1)),
lower(right(trim(LastName),len(trim(LastName))-1)))) ;

select * from Dim_Patient;
alter table dim_patient
add  FullName varchar(30);

alter table dim_patient
drop column Firstname,lastname;

-- removing unwated space in firstname or lastname
update Dim_Patient
set
FirstName = trim(firstname),
LastName = trim(lastname);

---- Gender values should be either Male or Female
update Dim_Patient
set
Gender= case when Gender = 'M' then 'Male' else 'Female' end;

---- Split CityStateCountry into City, State, and Country columns
ALTER TABLE Dim_Patient
ADD City VARCHAR(100),
    State VARCHAR(100),
    Country VARCHAR(100);

    UPDATE Dim_Patient
SET 
City = TRIM(PARSENAME(REPLACE(CityStateCountry, ',', '.'),3)),
State = TRIM(PARSENAME(REPLACE(CityStateCountry, ',', '.'),2)),
Country = TRIM(PARSENAME(REPLACE(CityStateCountry, ',', '.'),1));

alter table dim_patient
drop column cityStateCountry;

select * from Dim_Patient;




-- Data Cleaning (Department Table)

---- Remove departments where DepartmentCategory is missing
select * from Dim_Department;

delete from Dim_Department
where DepartmentCategory is null;


---- Drop HOD and DepartmentName columns
alter table dim_department
drop column HOD,DepartmentName;

---- Use Specialization as DepartmentName column

exec sp_rename 'dbo.Dim_Department.Specialization','DepartmentName';



-- Data Cleaning (Patient Visits Table)
---- Merge all yearly visit tables (2020–2025) into one consolidated PatientVisits table
CREATE TABLE PatientVisits (
VisitID varchar(20),
PatientID varchar(20),
DoctorID varchar(20),
DepartmentID varchar(20),
DiagnosisID varchar(20),
TreatmentID varchar(20),
PaymentMethodID varchar(20),
VisitDate DATE,
VisitTime TIME,
DischargeDate DATE,
BillAmount DECIMAL(10,2),
InsuranceAmount DECIMAL(10,2),
SatisfactionScore INT,
WaitTimeMinutes INT
);
select * from PatientVisits;

insert into PatientVisits
select * from PatientVisits_2020_2021
union all
select * from PatientVisits_2022_2023
union all
select * from PatientVisits_2024
union all
select * from PatientVisits_2025;

  -- Optional: add FOREIGN KEYs here if you want to point to clean dimensions later
   -- end cleaning process.
   select * from PatientVisits;
   select * from Dim_Patient;
   select * from Dim_Doctor;
   select * from Dim_Department;
   select * from Dim_Treatment;
   select * from Dim_PaymentMethod;

 --Q1. For each doctor, count how many distinct patients they have treated.
    select * from Dim_Doctor;
    select * from PatientVisits;
    
    select d.DoctorID ,
    D.Firstname,d.lastname,
    count(distinct p.patientid) as 'Total treated patients'
    from Dim_Doctor d
    join PatientVisits p 
    on d.DoctorID = p.DoctorID
    group by d.FirstName,d.LastName,d.DoctorID;

--Q2. Show the revenue split by each payment method, along with total visits.

   select * from Dim_PaymentMethod;
  select * from PatientVisits;
 
 select  
 count(p.VisitID) as total_visits,
  dp.PaymentMethod ,
  sum(p.BillAmount + p.InsuranceAmount) as total_revenue
  from Dim_PaymentMethod dp
  join PatientVisits p
  on dp.PaymentMethodID = p.PaymentMethodID
  group by PaymentMethod;

--Q3. Categorize patients into age groups and calculate the average bill amount for each age band.
-- (Assume age at time of visit based on VisitDate.)
select * from PatientVisits;
   select * from Dim_Patient;
   
   WITH AgeGroup AS
(
    SELECT 
        p.PatientID,
        v.VisitDate,
        DATEDIFF(YEAR, p.DOB, v.VisitDate) AS Age
    FROM Dim_Patient p
    JOIN PatientVisits v
        ON p.PatientID = v.PatientID
)

SELECT 
    CASE 
        WHEN Age < 18 THEN 'Under 18'
        WHEN Age BETWEEN 18 AND 30 THEN 'Young Adult'
        WHEN Age BETWEEN 31 AND 60 THEN 'Middle Age'
        ELSE 'Senior'
    END AS AgeGroup,
    
   round( AVG(v.BillAmount),2) AS AvgBillAmount

FROM AgeGroup a
JOIN PatientVisits v
    ON a.PatientID = v.PatientID
GROUP BY
    CASE 
        WHEN Age < 18 THEN 'Under 18'
        WHEN Age BETWEEN 18 AND 30 THEN 'Young Adult'
        WHEN Age BETWEEN 31 AND 60 THEN 'Middle Age'
        ELSE 'Senior'
    END
ORDER BY AvgBillAmount DESC;

--Q4. Find total revenue and number of visits for each department.
select * from Dim_Department;
select * from PatientVisits;

select count(p.visitid) as total_visit,
sum(p.billAmount+p.InsuranceAmount) as total_revenue,
d.Departmentname
from dim_department d
join PatientVisits p
on D.DepartmentID = p.DepartmentID
group by d.departmentname;

--Q5. Rank departments based on their total revenue within each department category.

select d.Departmentname,d.DepartmentCategory,
sum(p.billAmount+p.InsuranceAmount) as total_revenue,
DENSE_RANK() over(partition by d.departmentCategory order by sum(p.billAmount+p.InsuranceAmount))as rank
from dim_department d
join PatientVisits p
on D.DepartmentID = p.DepartmentID
group by d.departmentname,d.DepartmentCategory;

--Q6. For each department, find the average satisfaction score and average wait time.
-- (dought in this query the avg wating time hold value 3 to 115 so it can hold outliers or not if they hold how to resolvede)
select * from Dim_Department;
select * from PatientVisits;

select d.departmentname,
avg(p.satisfactionScore) as avg_satisfactoin,
avg(p.waittimeminutes) as ' avg wating minutes'
from
Dim_Department d
join PatientVisits p
on d.DepartmentID = p.DepartmentID
group by d.departmentname;

--Q7. Compare the total number of hospital visits on weekdays vs weekends.
select * from PatientVisits;
select 
count(case when dayname in ('Sunday','Saturday') then visitid end )as weekends_visits,
count(case when dayname in( 'Monday','Tuesday','Wednesday','Thursday','Friday') then visitid end) as weekday_visit
from(
select 
VisitID,
DATENAME(weekday,VisitDate) as dayname
from PatientVisits) as day_name;


--Q8. For each month, calculate total visits and a running cumulative total of visits.
select 
visitdate,
MONTH(visitdate) as visit_month,
year(VisitDate)as visit_year,
count(visitid) as total_visit,
sum(count(visitid)) over(order by year(visitdate),month(visitdate)) as cumulative_total
from PatientVisits
group by visitdate,MONTH(visitdate),year(VisitDate)
order by VisitDate;



--Q9. Find the doctors with the highest average satisfaction score (minimum 100 visits).
-- (Dought for using top or fetch mehtog)
select * from Dim_Doctor;
select * from PatientVisits;

select  count(p.visitid)as total_visit,
CONCAT(coalesce(d.firstname,''),' ',coalesce(d.lastname,'')) as Fullname,
avg(p.satisfactionScore)as avg_score
from PatientVisits p
join Dim_Doctor d
on p.DoctorID = d.DoctorID
group by CONCAT(coalesce(d.firstname,''),' ',coalesce(d.lastname,''))
having count(p.visitid)> = 100
order by avg_score desc

--Q10. Identify the most commonly prescribed treatment for each diagnosis.
select * from PatientVisits;
select * from Dim_Treatment;
select * from Dim_Diagnosis;

WITH treatment_count AS (
SELECT 
p.DiagnosisID,
d.diagnosisname,
t.TreatmentName,
COUNT(*) AS total_prescribed,
ROW_NUMBER() OVER(
        PARTITION BY p.DiagnosisID
        ORDER BY COUNT(*) DESC
) AS rn
FROM Dim_Treatment t
JOIN PatientVisits p
ON p.TreatmentID = t.TreatmentID
join  Dim_Diagnosis d
on p.DiagnosisID = d.DiagnosisID
GROUP BY p.DiagnosisID, t.TreatmentName,d.DiagnosisName
)

SELECT 
DiagnosisID,
DiagnosisName,
TreatmentName,
total_prescribed
FROM treatment_count
WHERE rn = 1;