SELECT * 
	FROM insurance_data_sets.insurance;

-- i created a copy for the original data so i won't change the original data
-- i do (create a new copy) this so i an change the date data type to `date`, 

    
CREATE TABLE `insuranceCopy` (
  `age` int DEFAULT NULL,
  `sex` text,
  `bmi` double DEFAULT NULL,
  `children` int DEFAULT NULL,
  `smoker` text,
  `region` text,
  `charges` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

insert into insuranceCopy
SELECT * 
	FROM insurance_data_sets.insurance;

update insuranceCopy
set bmi = round(bmi,2);

SELECT * 
	FROM insuranceCopy;

-- checking for irregular values or word, so i can correct them with matching records
SELECT distinct sex
	FROM insuranceCopy;

-- Analysing the data

select region, round(avg(charges),2) avg_charges
		from insurancecopy
        group by region;
        
-- select *,
	 -- (case when smoker = 'yes' then 1 else 0,
      --  when smoker = 'no' then 1 else 0)
			


    
