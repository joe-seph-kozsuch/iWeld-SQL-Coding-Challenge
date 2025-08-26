-- Modifications to tables
-- only to be performed once data has been loaded


alter table cities add column city_id  INTEGER PRIMARY KEY GENERATED ALWAYS AS IDENTITY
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

update countries 
set region = 
lower(
	trim(
		replace(
			replace(
				replace(
					replace(
						replace(
							region,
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


update countries 
set sub_region = 
lower(
	trim(
		replace(
			replace(
				replace(
					replace(
						replace(
							sub_region,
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
alter table countries add column country_id  INTEGER PRIMARY KEY GENERATED ALWAYS AS IDENTITY
;
alter table currencies add column currency_id  INTEGER PRIMARY KEY GENERATED ALWAYS AS IDENTITY
;
alter table languages add column language_id  INTEGER PRIMARY KEY GENERATED ALWAYS AS IDENTITY
;
alter table countries add column created_on date not null default current_date
;
