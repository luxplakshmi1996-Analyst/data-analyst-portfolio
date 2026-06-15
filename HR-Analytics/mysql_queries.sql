SELECT * FROM portfolio_project.hrdata;

#Employee Count
select count(employee_count) from hrdata;

#Attrition Count

select count(attrition) as Attrition_count 
from hrdata where attrition='Yes';



#Attrition rate
select (select count(attrition) as Attrition_count 
from hrdata where attrition='Yes')/sum(employee_count) as Attrition_rate 
from hrdata;



#Active Employee
select sum(employee_count) - (select count(attrition) as Attrition_count 
from hrdata where attrition='Yes') as Active_Emp
from hrdata;


#Average Age
select avg(Age) from hrdata;


#Attrition by Gender
select count(attrition), gender from hrdata
group by gender;


#Department wise Attrition
select count(attrition), department from hrdata
group by department;


#No of Employee by Age Group
select sum(employee_count),gender,age_band from hrdata
group by age_band,gender
order by age_band;


#Education Field wise Attrition
select education_field, count(attrition) from hrdata
where attrition='Yes'
group by education_field;



#Attrition  by Gender for different Age group
select age_band,gender,count(attrition) as attrition_count from hrdata
where attrition='Yes'
group by age_band,gender
order by age_band,gender;


#Job Satisfaction Rating
select job_role,job_satisfaction,sum(employee_count) as Rating from hrdata
group by job_role,job_satisfaction
order by job_role,job_satisfaction;
