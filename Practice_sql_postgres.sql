SELECT 
	year
	, exp_level AS level
	, emp_type AS type
FROM salaries
WHERE 
	year != 2022
	AND exp_level = 'SE'
ORDER BY year ASC
LIMIT 20
;

-- Top 5 Data science salaries in 2023

SELECT
	year
	, job_title
	, salary_in_usd
FROM salaries
WHERE 
	year = 2023
	AND job_title = 'Data Scientist'
	ORDER BY salary_in_usd DESC
LIMIT 5
;

-- Вивести з/п спеціалістів ML Engineer в 2023 році

SELECT 
	year
	, job_title
	, salary_in_usd
FROM salaries
WHERE year = 2023
	AND job_title = 'ML Engineer'
;

-- Назвати країну (company_location), в якій зафіксована 
-- найменша з/п спеціаліста в сфері Data Scientist в 2023 році

SELECT 
	year
	, comp_location
	, salary_in_usd
	, job_title
FROM salaries
WHERE 
	job_title = 'Data Scientist'
	AND year = 2023
ORDER BY salary_in_usd ASC
LIMIT 1
;

-- Вивести з/п українців (код країни UA), додати сортування 
-- за зростанням з/п

SELECT 
	salary_in_usd
FROM salaries
WHERE comp_location = 'UA'
ORDER BY salary_in_usd ASC
;

-- Вивести топ 5 з/п серед усіх спеціалістів, 
-- які працюють повністю віддалено (remote_ratio = 100)

SELECT 
	salary_in_usd
FROM salaries
WHERE 
	remote_ratio = 100
ORDER BY salary_in_usd DESC
LIMIT 5
;


-- генерувати .csv файл з таблицею даних всіх спеціалістів, 
-- які в 2023 році мали з/п більшу за $100,000 і працювали в 
-- компаніях середнього розміру (company_size = 'M')

SELECT *
FROM salaries
WHERE 
	year = 2023
	AND salary_in_usd > 100000
	AND comp_size = 'M'
;

-- Вивести унікальні значення для колонки

SELECT DISTINCT job_title
FROM salaries;


-- Вивести кілкість унікальних значення для колонки

SELECT COUNT(DISTINCT comp_location)
FROM salaries;


-- Вивести середню, мінімальну та максимальну зп (salary_in_usd) за 2023 рік

SELECT
	ROUND(AVG(salary_in_usd),2) AS avg_salary_in_usd
	, MIN(salary_in_usd) 		AS min_salary_in_usd
	, MAX(salary_in_usd)		AS max_salary_in_usd
FROM salaries;


/* Вивести топ 5 найвищих зп в 2023 році 
для представників спеціалності ML Engineer. 
ЗП перевести в гривні */

SELECT (salary_in_usd * 38) AS salary_in_uah
FROM salaries
WHERE 
	year = 2023
	AND job_title = 'ML Engineer'
ORDER BY salary_in_uah DESC
LIMIT 5
;


/* Вивести унікальні значення колонки remote_ratio, формат даних має бути
дробовим з здвома знаками після коми*/ 

SELECT DISTINCT ROUND((remote_ratio/100.0),2) AS remote_frac 
FROM salaries
;


/* Вивести дані таблиці, додавши колонку exp_level_full
з повною назвою рівнів досвіду працівників відповідно до колонки exp_level
Визначенні: Entry-level (EN), Mid-level (Ml), Senior-level (SE), Executive-level (EX) */

SELECT *
	, CASE 
		WHEN exp_level = 'EN' THEN 'Entry-level'
		WHEN exp_level = 'Ml' THEN 'Mid-level'
		WHEN exp_level = 'SE' THEN 'Senior-level'
		ELSE 'Executive-level'	END					AS 	exp_level_full

FROM salaries
LIMIT 10
;


/* Дослідити всі колонки на наявність відсутніх значень*/

SELECT COUNT(*) - COUNT(salary_in_usd)
FROM salaries
;

-- COUNT(salary_in_usd) - COUNT для колонки рахує кілкість наявних значень



/*
1. Вивести всіх співробітників, 
які в 2023 отримували з/п більшу за $300тис.
*/

SELECT 
	job_title
FROM salaries
WHERE 
	year = 2023
	AND salary_in_usd > 300000
;


/*
2. Вивести всіх співробітників, 
які в 2023 отримували з/п більшу за $300тис. 
та не працювали в великих компаніях 
*/

SELECT *
FROM salaries
WHERE 1=1
	AND year = 2023
	AND salary_in_usd > 300000
	AND comp_size != 'L'
;


/*
3. Чи є співробітники, які
працювали на Українську компанію 
повністю віддалено?
*/

SELECT *
FROM salaries
WHERE 1=1
	AND remote_ratio = 100
	AND comp_location = 'UA'
;


/*
4. Вивести всіх співробітників, 
які в 2023 році 
працюючи в Німеччині (company_location = 'DE') 
отримували з/п більшу за $100тис.
*/

SELECT *
FROM salaries
WHERE 1=1
	AND year = 2023
	AND comp_location = 'DE'
	AND salary_in_usd >= 100000
;


/*
5. Доопрацювати попередній запит:
Вивести тільки ТОП 5 співробітників 
за рівнем з/п з попередньої таблиці
*/

SELECT *
FROM salaries
WHERE 1=1
	AND year = 2023
	AND comp_location = 'DE'
	AND salary_in_usd >= 100000 
ORDER BY salary_in_usd DESC
LIMIT 5
;

/*
6. Додати в попередню таблицю окрім 
спеціалістів з Німеччини спеціалістів з Канади (CA).
*/

SELECT *
FROM salaries
WHERE 1=1
	AND year = 2023
	AND (comp_location = 'DE' 
	OR comp_location = 'CA')
	AND salary_in_usd >= 100000 
ORDER BY salary_in_usd DESC
LIMIT 5
;


/*
7. Надати перелік країн, в яких 
в 2021 році 
спеціалісти "ML Engineer" та "Data Scientist"
отримувати з/п в діапазоні між $50тис і $100тис
*/


SELECT comp_location
FROM salaries
WHERE 1=1
	AND year = 2021
	AND (job_title = 'ML Engineer' 
	OR job_title = 'Data Scientist')
	AND salary_in_usd BETWEEN 50000 AND 100000
;


/*
8. Порахувати кількість спеціалістів,
які працюючи в середніх компаніях 
(company_size = M) 
та в великих компаніях 
(company_size = L)
працювали віддалено 
(remote_ratio=100 або remote_ratio=50). 
Є багато різних варіантів прописання таких фільтрів,
доречно експерементувати.
*/


SELECT COUNT(*)
FROM salaries
WHERE 1=1
	AND comp_size IN ('M', 'L')
	AND remote_ratio NOT IN (0)
;



/*
Вправа:
Для кожного року навести дані щодо середньої заробітної плати та кількість спеціалістів в таблиці.
Результат експортувати в .csv файл, імпортувати в Power BI і побудувати доречну візуалізацію отриманих даних
*/

SELECT 
	year
	job_title
	, COUNT(*) AS emp_nmb
	, ROUND(AVG(salary_in_usd),2)
FROM salaries
GROUP BY year
;


/* знайти кількість клієнтів у кожній країні".*/

SELECT 
    COUNT(*) AS emp_nmb,
    comp_location,
    MAX(salary_in_usd) AS max_salary
FROM salaries
GROUP BY comp_location
ORDER BY max_salary DESC;


--Вкладені запити

SELECT * 
FROM salaries
LIMIT 20
;

/* ЗАДАЧА 1

Вивести всіх спеціалістів, в яких з/п вище середньої в таблиці
*/

SELECT *
FROM salaries
WHERE 
	salary_in_usd > 			-- порівняння з avg_salary
(
	SELECT AVG(salary_in_usd)
	FROM salaries
	WHERE year = 2023
)
	AND year = 2023;


/* ЗАДАЧА 2 

Вивести всіх спеціалістів, які живуть в країнах, де середня з/п вища за середню серед усіх країн.
*/
	
--1. Пошук середньої з/п
--2. По кожній країні - середня з/п
--3. Порівнюємо, виводимо передік країн
--4. Спеціалісти, що проживають в цих країнах

-- 1
SELECT AVG(salary_in_usd)
FROM salaries

-- 2,3
SELECT
	company_location
FROM salaries
WHERE year = 2023
GROUP BY 1
HAVING AVG(salary_in_usd) > 
(
	SELECT AVG(salary_in_usd)
	FROM salaries
	WHERE year = 2023
)

-- 4
SELECT *
FROM salaries
WHERE emp_location IN 
(
	SELECT
	company_location
FROM salaries
WHERE year = 2023
GROUP BY 1
HAVING AVG(salary_in_usd) > 
(
	SELECT AVG(salary_in_usd)
	FROM salaries
	WHERE year = 2023
)
)


/* ЗАДАЧА 3

Знайти мінімальну заробітну плату серед максимальних з/п по країнах
*/

-- 1. максимальних з/п по країнах в 2023 році
-- 2. Знайти мінімальну з/п

SELECT 
	MAX(salary_in_usd)
	, comp_location
FROM salaries
WHERE year = 2023
GROUP BY comp_location
;

SELECT 
	MIN(t.salary_in_usd)
FROM 
(
	SELECT 
		MAX(salary_in_usd) AS salary_in_usd
		, comp_location
	FROM salaries
	GROUP BY comp_location
) AS t
;


-- альтернатива
SELECT 
	company_location
	, MAX(salary_in_usd) AS salary_in_usd
FROM salaries
GROUP BY 1
ORDER BY 2 ASC
LIMIT 1


/* ЗАДАЧА 4

По кожній професії вивести різницю між середньою з/п та максимальною з/п усіх спеціалістів
*/

--1. Максимальна з/п
--2. Таблиця професій і середніх з/п
--3. Результат

SELECT 
	job_title
	, AVG(salary_in_usd) -
	(
		SELECT 
			MAX(salary_in_usd)
		FROM salaries
	) AS diff
FROM salaries
GROUP BY job_title;


/* ЗАДАЧА 5

Вивести дані по співробітнику, який отримує другу по розміру з/п в таблиці
*/


SELECT *
FROM
(
	SELECT *
	FROM salaries
	ORDER BY salary_in_usd DESC
	LIMIT 2
) AS t
ORDER BY salary_in_usd ASC
LIMIT 1
;


SELECT *
FROM salaries
ORDER BY salary_in_usd DESC
LIMIT 1 OFFSET 1
;
























