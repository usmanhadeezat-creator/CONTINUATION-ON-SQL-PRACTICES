--stored procedures


/*select *
from employee_salary
where salary >=50000;
*/

/*
create procedure  large_salaries
as
begin
select *
from employee_salary
where salary >=50000
end;

exec large_salaries
*/



/*
create procedure  large_salaries3
as
begin
	select *
	from employee_salary
	where salary >=50000;
	select *
	from employee_salary
	where salary >=10000
end


exec  large_salaries3
*/



create procedure  large_salaries4
@employee_id int
as
begin
	select salary
	from employee_salary
	where employee_id = @employee_id
	;
end

exec large_salaries4 @employee_id =1