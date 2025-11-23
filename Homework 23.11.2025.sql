-- Query 1
SELECT 
	id,
	ISNULL(name, 'No name'),
	birthday,
	CASE
		WHEN birthday IS NOT NULL
			THEN CASE 
				WHEN DATEDIFF(YEAR, birthday, GETDATE()) < 30 THEN 'Young'
				WHEN DATEDIFF(YEAR, birthday, GETDATE()) BETWEEN 30 AND 50 THEN 'Middle'
				ELSE 'Old'
			END
		ELSE 'No birthday date provided'
	END as [Generation]
FROM employees;

-- Query 2
SELECT 
	id,
	name,
	birthday
FROM employees
WHERE MONTH(birthday) = MONTH(GETDATE())

-- Query 3

SELECT 
	COUNT(*) AS [total_employees],
	COUNT(bonus_percent) AS [with_bonus],
	COUNT(CASE WHEN bonus_percent IS NULL THEN 1 END) AS [without_bonus],
	AVG(salary * (1 + (bonus_percent / 100))) AS [avg_salary_with_bonus],
	AVG(salary) AS [avg_salary_without_bonus]
FROM employees
