drop table if exists cities;

create table cities (
	city_name varchar,
	latitude float,
	longitude float,
	country_code_2 varchar,
	capital bool,
	population int,
	insert_date date
)
;

drop table if exists languages;
create table languages (
language varchar,
country_code_2 varchar
)
;

drop table if exists currencies;
create table currencies (
country_code_2 varchar,
currency_name varchar,
currency_code varchar
);

drop table if exists countries;

create table countries (
country_name varchar,
country_code_2 varchar,
country_code_3 varchar,
region varchar,
sub_region varchar,
intermediate_region varchar
)
;

create table country_currency_map
