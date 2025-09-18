 1)How many total assets are there?
    SELECT 
  	COUNT(*) 
	AS total_assets
    FROM 
	assetsa;
2)Which type of asset is most common?
	SELECT 
	 type, 
	COUNT(*) 
	  AS total_count
	FROM 
 	 assetsa
	GROUP BY type
	ORDER BY total_count DESC
	LIMIT 1;

3)Which department owns the highest number of assets?
	SELECT 
	 owner_department, 	
	 COUNT(*) AS total_assets
	FROM
	  assetsa
	GROUP BY 
	  owner_department
	ORDER BY total_assets DESC
	LIMIT 1;


4)How many employees are in the company?
	SELECT  
	count(*) as total_employees
	FROM 
	employees;

5)How many employees have completed security training?
	SELECT
	 COUNT(*) as trained_employees
	 FROM 
	 employees
	 WHERE security_training='completed';

6)Which employee department has the most people?
	SELECT 
        department,
	COUNT(*) as total_employees
	FROM 
	employees
	group by department
	order by total_employees
	limit 1;

7)How many incidents are recorded in total?
	SELECT 
	COUNT(*) AS total_incidents
	FROM
        incidents;

8)How many different threat types exist?
	SELECT
	COUNT(DISTINCT type) AS total_threat_types
	FROM threats; 
  
9)Which threat has the highest severity level?
	SELECT name, type, severity
FROM threats
ORDER BY severity DESC
LIMIT 1;

10) Which type of asset is involved in the maximum incidents?
	SELECT a.type, 
	COUNT(i.incident_id) AS total_incidents
	FROM 
	assetsa a
	JOIN incidents i 
	ON 
	a.asset_id = i.asset_id
	GROUP BY a.type
	ORDER BY total_incidents DESC
	LIMIT 1;
11)Which department owns the most vulnerable assets (by avg score)?
	SELECT owner_department,
	 AVG(vulnerability_score) AS avg_vulnerability
	FROM 
	assetsa
	GROUP BY owner_department
	ORDER BY avg_vulnerability DESC
	LIMIT 1;

 12)Identify the Top 5 assets with the highest vulnerability score.
	SELECT asset_id, 
	name,	
	 type, 
	owner_department,
	 vulnerability_score
	FROM assetsa
	ORDER BY vulnerability_score DESC
	LIMIT 5;

 13) How many assets belong to each department?
	SELECT 
	owner_department, 
	COUNT(*) AS total_assets
	FROM 
	assetsa
	GROUP BY owner_department
	ORDER BY total_assets DESC;

 14)Which is the most common asset type?
 	SELECT 
	type, 
	COUNT(*) AS total_count
	FROM 
	assetsa
	GROUP BY type
	ORDER BY total_count DESC
	LIMIT 1;
 
15)How many employees have completed security training?
	SELECT 
	COUNT(*) AS trained_employees
	FROM 
	employees
	WHERE
        security_training = 'Completed';