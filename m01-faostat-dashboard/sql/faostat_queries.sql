CREATE TABLE faostat_ng(
	crop 			TEXT NOT NULL,
	prod_year 		INTEGER NOT NULL,
	area_ha			NUMERIC,
	area_flag		TEXT,
	yield_kg_per_ha	NUMERIC,
	yield_flag		TEXT,
	production_t	NUMERIC,
	production_flag	TEXT,
	PRIMARY KEY (crop, prod_year)
);

SELECT COUNT(*)
FROM faostat_ng;

-- (1) total production per crop per decade;
SELECT crop,
		(prod_year / 10) * 10 AS decade,
		SUM(production_t) AS production
FROM faostat_ng
GROUP BY crop, (prod_year / 10) * 10
ORDER BY crop, decade;


-- (2) year-on-year production % change;
SELECT crop,
		prod_year,
		production_t AS cur_prod,
		LAG(production_t) OVER (PARTITION BY crop ORDER BY prod_year) as prev_prod,
		ROUND(100.0 * (production_t - LAG(production_t) OVER (PARTITION BY crop ORDER BY prod_year))
		/NULLIF(LAG(production_t) OVER (PARTITION BY crop ORDER BY prod_year), 0), 2) AS yoy_percent_change
FROM faostat_ng;

-- (3) crop rank by production each year;
SELECT crop,
		prod_year,
		production_t,
		RANK() OVER (PARTITION BY prod_year ORDER BY production_t DESC) AS ranking
FROM faostat_ng;

-- (4) Top ranking crop produced for each year;
SELECT *
FROM (
	SELECT prod_year,
			crop,
			production_t,
			RANK() OVER (PARTITION BY prod_year ORDER BY production_t DESC) as ranking
	FROM faostat_ng
) AS ranked
WHERE ranking = 1;

-- (5) 5-year moving-average yield; 
SELECT crop,
		prod_year,
		yield_kg_per_ha,
		ROUND(AVG(yield_kg_per_ha) OVER (PARTITION BY crop ORDER BY prod_year ROWS BETWEEN 4 PRECEDING AND CURRENT ROW), 2) AS mv_avg_5yr,
		COUNT(*) OVER (PARTITION BY crop ORDER BY prod_year ROWS BETWEEN 4 PRECEDING AND CURRENT ROW) AS n_in_window
FROM faostat_ng;

-- (6) years where area rose but yield fell.
SELECT *
FROM (
	SELECT crop,
			prod_year,
			area_ha AS area,
			LAG(area_ha) OVER (PARTITION BY crop ORDER BY prod_year) AS prev_area,
			yield_kg_per_ha AS yield,
			LAG(yield_kg_per_ha) OVER (PARTITION BY crop ORDER BY prod_year) AS prev_yield
	FROM faostat_ng
) AS changed
WHERE area > prev_area AND yield < prev_yield;