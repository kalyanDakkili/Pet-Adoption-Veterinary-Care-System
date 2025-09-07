create database Pet_adoption;
use pet_adoption;
create table owners (owner_id int,
name text,
email text,
phone text,
address text,
primary key(owner_id));
desc owners; -- pk owner_id

create table pets (pet_id int,
owner_id int,
name text,
species text,
breed text,
age int,
gender text,
adoption_status text,
primary key(pet_id),
foreign key(owner_id) references owners(owner_id));
desc pets; -- pk pet_id ,fk owner_id

create table adoption_requests (request_id int,
pet_id int,
owner_id int,
request_date date,
adoption_status text,
primary key(request_id),
foreign key(pet_id) references pets(pet_id),
foreign key(owner_id) references owners(owner_id));
desc adoption_requests; -- pk request_id, fk pet_id & owners_id

create table veterinarians (vet_id int,
name text,
specialization text,
phone text,
email text,
primary key(vet_id));
desc veterinarians; -- pk vet_id

create table  clinics (clinic_id int,
clinic_name text,
address text,
phone text,
primary key(clinic_id));
desc clinics; -- pk clinic_id

create table appointments (appointment_id int,
pet_id int,
vet_id int,
clinic_id int,
appointment_date date,
reason text,
primary key(appointment_id),
foreign key(pet_id) references pets(pet_id),
foreign key(vet_id) references veterinarians(vet_id),
foreign key (clinic_id) references clinics(clinic_id));
desc appointments; -- pk appointment_id,fk pet_id & vet_id & clinic_id

create table treatments (treatment_id int,
appointment_id int,
description text,
cost int,
primary key(treatment_id),
foreign key(appointment_id) references appointments(appointment_id));
desc treatments; -- pk treatment_id,fk appointment_id

create table vaccinations (vaccination_id int,
pet_id int,
vaccine_name text,
date_given date,
next_due_date date,
primary key(vaccination_id),
foreign key(pet_id) references pets(pet_id));
desc vaccinations; -- pk vaccination_id,fk pet_id

create table payments (payment_id int,
appointment_id int,
amount int,
payment_date date,
payment_method text,
primary key(payment_id),
foreign key(appointment_id) references appointments(appointment_id));
desc payments; -- pk payment_id , fk appointment_id

create table medical_records (record_id int,
pet_id int,
vet_id int,
diagnosis text,
prescription text,
record_date date,
primary key(record_id),
foreign key(pet_id) references pets(pet_id),
foreign key(vet_id) references veterinarians(vet_id));
desc medical_records; -- pk record_id, fk pet_id & vet_id