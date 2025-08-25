-- Modifications to tables
-- only to be performed once data has been loaded


alter table cities add column city_id  INTEGER PRIMARY KEY GENERATED ALWAYS AS IDENTITY
;

;
alter table countries add column country_id  INTEGER PRIMARY KEY GENERATED ALWAYS AS IDENTITY
;
alter table currencies add column currency_id  INTEGER PRIMARY KEY GENERATED ALWAYS AS IDENTITY
;
alter table languages add column language_id  INTEGER PRIMARY KEY GENERATED ALWAYS AS IDENTITY
;
alter table countries add column created_on date not null default current_date
;

update countries 
set country_name = 
lower(
	trim(
		replace(
			replace(
				replace(
					replace(
						replace(
							country_name,
							'#',
							''
						),
						'!',
						''
					),
					'$',
					''
				),
				'?',
				''
			),
			'*',
			''
		)
	)
)

;

update languages 
set language = 
lower(
	trim(
		replace(
			replace(
				replace(
					replace(
						replace(
							language,
							'#',
							''
						),
						'!',
						''
					),
					'$',
					''
				),
				'?',
				''
			),
			'*',
			''
		)
	)
)
;

update city_name 
set language = 
lower(
	trim(
		replace(
			replace(
				replace(
					replace(
						replace(
							city_name,
							'#',
							''
						),
						'!',
						''
					),
					'$',
					''
				),
				'?',
				''
			),
			'*',
			''
		)
	)
)
;


with lowest_index as (
	select
		country_name, country_code_2, min(country_id) as country_id
	from countries
	group by 1,2
)
delete from countries as c
using lowest_index as li
where c.country_name = li.country_name
	and c.country_code_2 = li.country_code_2
	and li.country_id != c.country_id 
;
alter table countries drop column  country_id
;
alter table countries add column country_id  INTEGER PRIMARY KEY GENERATED ALWAYS AS IDENTITY
;

with lowest_index as (
	select
		language, country_code_2, min(language_id) as language_id
	from languages
	group by 1,2
)
delete from languages as l
using lowest_index as li
where l.language = li.language
	and l.country_code_2 = li.country_code_2
	and li.language_id != l.language_id 
;
alter table languages drop column  language_id
;
alter table languages add column language_id  INTEGER PRIMARY KEY GENERATED ALWAYS AS IDENTITY
;