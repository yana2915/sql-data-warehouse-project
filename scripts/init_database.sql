/*
======================================================
Create database and schemas
========================================================
Script purpose:
This script creates a new database named "DataWarehouse" after checking if it already exists.
If the database exists, it is dropped and recreated. Additionally, the script sets up 3 schemas within the database: 'bronze', 'silver' and  'gold'.





*/

use master;
go

if exists(select 1 from sys.database where name='DataWarehouse')
begin
  alter database DataWarehouse set single_user with rollback immediate;
  drop database DataWarehouse;
end;
go
  
create database DataWarehouse;

use DataWarehouse;


create schema bronze;
go
create schema silver;
go
create schema gold;
