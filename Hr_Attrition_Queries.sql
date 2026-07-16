CREATE DATABASE hr_ibm;
USE hr_ibm;

select count(*) from attrition;
select * from attrition;

select
round((count(case when attrition='Yes' then attrition end)/count(*))*100 ,2)as attrition_rate
from attrition;

select
department,
count(employeenumber) as emp_count,
count(case when attrition='Yes' then employeenumber end) as attrited_emp,
round((count(case when attrition='Yes' then attrition end)/count(*))*100 ,2)as attrition_rate
from attrition
group by department;

select
case
when MonthlyIncome<=5000 then "Low_salary"
when MonthlyIncome>5000 and MonthlyIncome<=10000 then "Mid_Salary"
else "High_Salary"
end as salary_range,
round((count(case when attrition='Yes' then attrition end)/count(EmployeeNumber))*100 ,2) as attrition_rate
from attrition
group by salary_range
order by attrition_rate desc;

select
case
when MonthlyIncome<=5000 then "Low_salary"
when MonthlyIncome>5000 and MonthlyIncome<=10000 then "Mid_Salary"
else "High_Salary"
end as salary_range,
department,
count(employeenumber) as employee_count,
count(case when attrition='Yes' then employeenumber end) as attrited_emp,
round((count(case when attrition='Yes' then attrition end)/count(EmployeeNumber))*100 ,2) as attrition_rate
from attrition
group by salary_range,department
having salary_range="Low_salary" and count(EmployeeNumber)>10
order by attrition_rate desc;

select
case
when MonthlyIncome<=5000 then "Low_salary"
when MonthlyIncome>5000 and MonthlyIncome<=10000 then "Mid_Salary"
else "High_Salary"
end as salary_range,
department,
jobrole,
count(employeenumber) as emloyee_count,
count(case when attrition='Yes' then employeenumber end) as attrited_emp,
round((count(case when attrition='Yes' then attrition end)/count(EmployeeNumber))*100 ,2) as attrition_rate
from attrition
group by salary_range,department,jobrole
having salary_range="Low_salary" and count(EmployeeNumber)>10
order by attrition_rate desc;

select
JobSatisfaction,
count(JobSatisfaction) as emp_count,
count(case when attrition='Yes' then employeenumber end) as attrited_emp,
round((count(case when attrition='Yes' then attrition end)/count(EmployeeNumber))*100 ,2) as attrition_rate
from attrition
group by JobSatisfaction;

select
overtime,
count(overtime) as emp_count,
count(case when attrition='Yes' then employeenumber end) as attrited_emp,
round((count(case when attrition='Yes' then attrition end)/count(EmployeeNumber))*100 ,2) as attrition_rate
from attrition
group by overtime;

select
case
when MonthlyIncome<=5000 then "Low_salary"
when MonthlyIncome>5000 and MonthlyIncome<=10000 then "Mid_Salary"
else "High_Salary"
end as salary_range,
jobsatisfaction,
count(employeenumber) as emloyee_count,
count(case when attrition='Yes' then employeenumber end) as attrited_emp,
round((count(case when attrition='Yes' then attrition end)/count(EmployeeNumber))*100 ,2) as attrition_rate
from attrition
where jobsatisfaction=1
group by salary_range
order by attrition_rate desc;

select
worklifebalance,
count(worklifebalance) as total_emp,
count(case when attrition='Yes' then employeenumber end) as attrited_emp,
round((count(case when attrition='Yes' then attrition end)/count(EmployeeNumber))*100 ,2) as attrition_rate
from attrition
group by worklifebalance
order by worklifebalance;

select
avg(MonthlyIncome) as avg_income,
attrition
from attrition
where worklifebalance=4
group by attrition;

select
case
when MonthlyIncome<=5000 then "Low_salary"
when MonthlyIncome>5000 and MonthlyIncome<=10000 then "Mid_Salary"
else "High_Salary"
end as salary_range,
jobsatisfaction,
worklifebalance,
department,
count(EmployeeNumber) as employee_count,
round((count(case when attrition='Yes' then attrition end)/count(EmployeeNumber))*100 ,2) as attrition_rate
from attrition
where worklifebalance=1 and jobsatisfaction=1
group by salary_range,department
order by attrition_rate desc;

select 
case
	when age<=22 then "Fresher"
    when age>22 and age<=30 then "Experienced"
    when age>30 and age<=40 then "Seniors"
    when age>40 and age<=50 then "Professionals"
    else "Near Retirement"
end as age_group,
count(employeenumber) as employee_count,
count(case when attrition='Yes' then employeenumber end) as attrited_emp,
round(avg(monthlyincome),2) as avg_salary,
overtime,
round((count(case when attrition='Yes' then attrition end)/count(EmployeeNumber))*100 ,2) as attrition_rate
from attrition
where monthlyincome<=5000
group by age_group,overtime
having count(employeenumber)>20
order by attrition_rate desc;

select 
count(employeenumber) as employee_count,
count(case when attrition='Yes' then employeenumber end) as attrited_emp,
round(avg(monthlyincome),2) as avg_salary,
overtime,
round((count(case when attrition='Yes' then attrition end)/count(EmployeeNumber))*100 ,2) as attrition_rate
from attrition
where monthlyincome<=5000
group by overtime
having count(employeenumber)>20
order by attrition_rate desc;

select
gender,
round((count(case when attrition='Yes' then attrition end)/count(EmployeeNumber))*100 ,2) as attrition_rate
from attrition
group by gender;
  
select
case
	when age<=22 then "Fresher"
    when age>22 and age<=30 then "Experienced"
    when age>30 and age<=40 then "Seniors"
    when age>40 and age<=50 then "Professionals"
    else "Near Retirement"
end as age_group,
jobinvolvement,
count(employeenumber) as employee_count,
count(case when attrition='Yes' then employeenumber end) as attrited_emp,
round((count(case when attrition='Yes' then attrition end)/count(EmployeeNumber))*100 ,2) as attrition_rate
from attrition
where monthlyincome<=5000
group by age_group,jobinvolvement
having count(employeenumber)>10
order by employee_count desc;

