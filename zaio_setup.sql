--Task 1: Database Creation
CREATE DATABASE zaio_bootcamp;

--Task 2: Table Creation
CREATE TABLE zaio_students (
    id SERIAL PRIMARY KEY,
   full_name VARCHAR(100) NOT NULL,
   bootcamp_track VARCHAR(50) NOT NULL,
    cohort_year INTEGER DEFAULT 2026
);

--Task 3: Bulk Data Ingestion
Copy zaio_students (full_name, bootcamp_track, cohort_year)
from 'C:\Users\Public\Downloads\zaio_50_students_data.txt'
with (format csv, delimiter ',');

--Task 4: Data Verification Queries
select count (*) from zaio_students;

select bootcamp_track , 
count (*) as total_students
from zaio_students 
group by bootcamp_track
order by total_students Desc;
