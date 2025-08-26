

/* Relationships

-- country -> language is one-to-many joined on country_code_2
-- country -> cities is one-to-many joined on country_code_2
-- country -> curr

*/

/* Question 2 */
select 
	region,
	count(distinct country_name) as country_count
from countries
group by 1
order by 2 desc

;

/* Question 3 */

select
	co.sub_region,
	count(distinct ci.city_name) as count_cities
from countries as co
join cities as ci
	using(country_code_2)
group by 1
order by 2 desc

;

/* Question 4 */

select
	co.country_name,
	count(distinct ci.city_name) as num_cities
from countries as co
join cities as ci
	using(country_code_2)
where co.sub_region = 'northern europe'
group by 1
order by 2 desc


/* Question 5 */

select
	co.country_name,
	count(distinct ci.city_name) as num_cities
from countries as co
join cities as ci
	using(country_code_2)
where co.sub_region = 'southern europe'
	and date_part('year', insert_date) = 2021
group by 1
order by 2 desc

/* Question 6 */

select distinct
	co.country_name
from countries as co
left join cities as ci
	on co.country_code_2 = ci.country_code_2
	and date_part('year', ci.insert_date) = 2021
where co.region = 'asia'
	and ci.city_name is null


/* Question7 */

select 
	co.country_name,
	ci.city_name,
	ci.population
from countries as co
join cities as ci
	on co.country_code_2 = ci.country_code_2
where co.sub_region = 'western asia'
	and reverse(ci.city_name) = ci.city_name
;

/* Question 8 */

select distinct
	co.country_name,
	ci.city_name,
	ci.population % 2 = 0 as is_even,
	date_part('year', ci.insert_date) = 2022 as was_inserted_in_2022
from countries as co
join cities as ci
	on co.country_code_2 = ci.country_code_2
where co.country_name ilike '%stan'
order by 1, 2
;

/* Question 9 */

with cities_pop_rank as (
	select
		co.region,
		ci.city_name,
		ci.population,
		row_number() over (partition by co.region order by ci.population desc nulls last) as pop_rank
	from countries as co
	join cities as ci
		on co.country_code_2 = ci.country_code_2
)
select
	region,
	city_name,
	population
from cities_pop_rank
where pop_rank = 3
order by 1

;


/* Question 10 */

with countries_pop_rank as (
	select
		ci.city_name,
		ci.population,
		row_number() over (order by ci.population desc nulls last) as pop_rank
	from countries as co
	join cities as ci
		on co.country_code_2 = ci.country_code_2
	join languages as l
		on co.country_code_2 = l.country_code_2
	where co.sub_region = 'western asia'
		and l.language = 'arabic'
),
lower_third_percentile as (
	select
		max(pop_rank) * 2 / 3 as percentile
	from countries_pop_rank
)
select
	*
from countries_pop_rank
where pop_rank >= (select percentile from lower_third_percentile)
order by 3 asc

)
;

/* Question 11 */

select
	co.country_name,
	cap.city_name,
	sum(ci.population) as country_population,
	array_agg(distinct l.language) as languages,
	array_agg(distinct curr.currency_name) as currencies
from countries as co
join cities as ci
	on co.country_code_2 = ci.country_code_2
join (select * from cities where capital) as cap
	on co.country_code_2 = cap.country_code_2
join languages as l
	on co.country_code_2 = l.country_code_2
join currencies as curr
	on co.country_code_2 = curr.country_code_2
where co.sub_region = 'northern africa'
group by 1, 2
;

/* Question 12 */

-- skipped, not helpful for practice

/* Question 13 */

-- skipped, don't understand instruction

/* Question 14 */ 
;
drop view cities_inserted_running_total_2021;
;

create or replace view cities_inserted_running_total_2021 as
with monthly_cities_inserted as (
select
	date_trunc('month', insert_date) as trunc_inser_date,
	count(*) as cities_inserted
from cities as ci
group by 1
)
select
	to_char(trunc_inser_date, 'Mon-YYYY') as month_year,
	cities_inserted,
	sum(cities_inserted) over (order by trunc_inser_date asc rows between unbounded preceding and current row) as cumulative_sum,
	(cities_inserted - lag(cities_inserted) over (order by trunc_inser_date asc))::float / cities_inserted as mom_change
from monthly_cities_inserted
order by trunc_inser_date

;

select *
from cities_inserted_running_total_2021