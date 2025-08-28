use lms;
#1. list all course with category name
select co.course_name as courses, ca.category_name as category_name
from courses as co
join categories as ca on co.category_id = ca.category_id;

#2.Count the number of courses in each category

select count(co.course_id) as number_of_courses, ca.category_name
from courses as co
join categories as ca on co.category_id = ca.category_id
group by ca.category_id
order by number_of_courses desc;

#3. List All Students’ Full Names and Email Addresses
select concat(u.first_name, ' ', u.last_name) as students_full_name, u.email as email_address
from user as u
join enrollments as e on u.user_id = e.user_id
join courses as c on e.course_id = c.course_id;

#4. Retrieve All Modules for a Specific Course Sorted by Module Order
select m.module_name, c.course_name, m.module_order
from modules as m
join courses as c on m.course_id = c.course_id
order by m.module_order asc;

Select * from modules;
#5. List All Content Items for a Specific Module
select m.module_id, m.course_id, m.module_name, m.module_order
from modules as m
where m.module_id =2;

#6. Find the Average Score for a Specific Assessment
select * from assessment_submission;
select avg(asu.score) as avg_score, asu.assessment_id as specific_assignment
from assessment_submission as asu
where asu.assessment_id = 20;

#7. List All Enrollments with Student Names and Course Names
select e.enrollment_id, e.enrolled_at as enrollment_date, concat(u.first_name, ' ',u.last_name) as students_name, c.course_name 
from enrollments as e
join user as u on e.user_id = u.user_id
join courses as c on e.course_id = c.course_id
order by e.enrolled_at asc;

#8.List the full names and email addresses of all users with the role 'instructor'.
 select concat(u.first_name, ' ', last_name) as user_name, u.email as email_addresses, u.role 
 from user as u
 where u.role = 'instructor';
 use lms;
 #9. Count the Number of Assessment Submissions per Assessment
 select count(asu. submission_id) as no_of_assessment_submissions, a.assessment_name, a.assessment_type
 from assessment_submission as asu
 join assessments as a on asu.assessment_id = a.assessment_id
 group by asu. assessment_id;
 
#10. List the Top Scoring Submission for Each Assessment
select s.submission_id, s.assessment_id, s.score, a.assessment_name, a.assessment_type
from assessment_submission as s
join assessments as a on a.assessment_id = s.assessment_id
where s.score = max(s.score)
group by a.assessment_id
order by s.score desc; 

select asu.assessment_id, max(asu.score), a.assessment_name
from assessment_submission as asu
join assessments as a on asu.assessment_id = a.assessment_id
group by assessment_id;
   
   use lms;
   with High_score_submission_Assess as
   (select max(score) as top_scoring_submission, submission_id, assessment_id
   from assessment_submission as s
   group by submission_id
   order by top_scoring_submission Desc)
   select * from High_score_submission_Assess;
   
   #11.List courses that were created after '2023-04-01'.
   select course_id, course_name, created_at
   from courses 
   where created_at > '2023-04-01';
   
   #12.Retrieve a list of students who do not have any records in the assessment_submission table.(Doubt)
with Assess_submission as
(Select * from assessment_submission)
select e.enrollment_id, e.course_id, e.user_id 
  from enrollments as e
where assessment_submission not in enrollments
group by e.enrollment_id;

select e.enrollment_id, e.course_id, e.user_id, u.first_name as student_name
  from enrollments as e
  join user as u on e.user_id = u.user_id
where e.user_id not in(select distinct user_id from assessment_submission);

#13.Retrieve all content items for courses whose category is 'Programming'.

select c.course_id, c.course_name, c.description, cat.category_name
  from courses as c
join categories as cat
 on c.category_id = cat.category_id
 where cat.category_name = 'Programming';

use lms;
#14. List modules that do not have any content items linked to them

select * from modules;
select * from content;
select m.module_name, m.course_id, m.module_id
from modules as m
where m.module_id not in (select distinct module_id from content);

select  m.module_id, m.module_name, m.course_id
from modules as m
left join content as c
on m.module_id = c.module_id
where c.content_id is NULL; 

#15.For each course, display the course name along with the count of enrollments.
select c.course_name as course_name, count(e.enrollment_id) as enrollment_count
from courses as c
join enrollments as e
on c.course_id = e.course_id
group by course_name
order by enrollment_count desc;

#16. Calculate the average score of all assessment submissions for each course by joining courses, modules, assessments, and submissions.
select asu.submission_id, asu.assessment_id, avg(asu.score) as avg_asses_sub_score, c. course_id, c.course_name
from assessment_submission as asu
join assessments as a 
on asu.assessment_id = a.assessment_id
join modules as m
on a.module_id = m.module_id
join courses as c
on m.course_id = c.course_id
group by asu.submission_id
order by avg_asses_sub_score desc;

#17. Retrieve a list of all users along with the count of courses they are enrolled in.
select u.user_id, concat(u.first_name, ' ', u.last_name) as user_name, count(c.course_id) as course_count
from user as u
join enrollments as e on u.user_id = e.user_id
join courses as c on e.course_id = c.course_id
group by u.user_id 
order by course_count desc;

#18.  Identify the assessment that has the highest average submission score
select asu.submission_id, asu.assessment_id,a.assessment_name,a.assessment_type, avg(asu.score) as avg_submission_score
from assessment_submission as asu
join assessments as a
on asu.assessment_id = a.assessment_id
group by asu.submission_id
order by avg_submission_score desc limit 1;

#19. Retrieve a hierarchical list that shows each course, its modules, and the content items within each module.
select c.course_id, c.course_name, m.module_id, m.module_name, m.module_order, co.content_id, co.title as content_title
from courses as c
join modules as m on c.course_id = m.course_id
join content as co on m.module_id = co.module_id
order by c.course_name, m.module_order, co.content_id;

#20.For each course, count the total number of assessments available by joining courses, modules, and assessments.
select c.course_id, c.course_name, count(a.assessment_id) as Total_assessments
from courses as c
join modules as m on c.course_id = m.course_id
join assessments as a on m.module_id = a.module_id
group by c.course_id, c.course_name
order by Total_assessments desc;

#21. List All Enrollments from May 2023
select * from enrollments 
where enrolled_at >= '2023-05-01'
and enrolled_at < '2023-06-01';

#22.For each assessment submission, display the submission details along with the corresponding course name, student name, and assessment name.
select s.assessment_id, s.submission_id, s.score, s.submission_data, s.submitted_at, Concat (u.first_name, ' ', u.last_name) as student_name, c.course_name, a.assessment_name
from assessment_submission as s
join user as u on s.user_id = u.user_id
join enrollments as e on u.user_id = e.user_id
join courses as c on e.course_id = c.course_id
join modules as m on c.course_id = m.course_id
join assessments as a on m.module_id = a.module_id;


#23. Retrieve a list of all users showing their full names and roles.
select user_id, concat(first_name, ' ', last_name) as user_name, role
from user;

#24. Assuming a passing score is 60 or above, calculate the passing percentage for each assessment.
with passing_table as
(select assessment_id, count(score) as passing_count
from assessment_submission 
where score > '60'
group by assessment_id),
total_table as 
(select assessment_id, count(score) as total_count
from assessment_submission
group by assessment_id)
select (passing_count / total_count) * 100 as passing_percentage, pt.assessment_id
from passing_table as pt
join total_table as tt on pt.assessment_id = tt.assessment_id
group by pt.assessment_id;



#25. List the courses for which there are no enrollment records
select c.course_id, c.course_name
from courses as c
where c.course_id not in (select distinct course_id from enrollments);

select c.course_id, c.course_name
from courses as c
left join enrollments as e
on c.course_id = e.course_id
where e.enrollment_id is null;