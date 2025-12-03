--Tasks:
--1) Shop (Magaza) ucun dbdesigner ile databaza qurmaq.
--2) Company adinda database yaradirsiz. 3 eded table olur: 
-- Employees(columns: Id, Name, Surname,Age, Salary, Position, IsDeleted), Cities(Id,Name), Countries(Id,Name). Relationlarini qurursuz. 

create database Companies
use Companies

CREATE TABLE Countries(
Id INT PRIMARY KEY IDENTITY(1,1),
Name NVARCHAR(50) UNIQUE)
----------------------------
CREATE TABLE Cities(
Id INT PRIMARY KEY IDENTITY(1,1),
Name NVARCHAR(50),
CountryId INT,
FOREIGN KEY (CountryId) REFERENCES Countries(Id))
----------------------------------------------------
CREATE TABLE Employees(
Id INT PRIMARY KEY IDENTITY(1,1),
Name NVARCHAR(50),
Surname NVARCHAR(50),
Age INT,
Salary DECIMAL(10,2),
Position NVARCHAR(50),
IsDeleted BIT,
CityId INT,
FOREIGN KEY (CityId) REFERENCES Cities(Id))
-----------------------------------------------------------------
insert into Countries
values
('Azerbaycan'),('Turkiye'),('Gurcustan'),('Rusiya'),('Amerika')

insert into Cities values
('Baku',1),('Istanbul',2),('Tbilisi',3),('Moskva',4),('Ankara',5),('New York',2),
('St-Peterburg',4),('Batumi',3),('Florida',5),('Gence',1)

insert into Employees values
('Elcan','Atasov',19,1800,'Reseption',0,2),
('Cebrayil','Atakisiyev',20,2500,'Data scientist',0,1),
('Nermin','Aliyeva',24,3200,'UI/UX designer',0,3),
('Ramil','Huseynov',30,4500,'Backend developer',1,4),
('Aysel','Mammadova',27,2900,'Reseption',0,5),
('Murad','Suleymanov',35,5200,'Project manager',1,6),
('Zahra','Karimova',22,2100,'QA engineer',0,7),
('Elnur','Iskenderov',28,3800,'Reseption',1,8),
('Lamiya','Rahimova',26,2600,'Mobile developer',0,9),
('Kamran','Tagiyev',32,4800,'Reseption',1,10)
-----------------------------------------------------------------
--     *  Ishcilerin ozlerini, yashadiqi sheherlerini ve olkelerini gosterin.
SELECT e.Name, e.Surname, c.Name AS City, co.Name AS Country
FROM Employees e
JOIN Cities c ON e.CityId = c.Id
JOIN Countries co ON c.CountryId = co.Id;


--*  Maashi 2000-den yuxari olan ishcilerin adlari ve yashadiqi olkeleri gosterin.
select e.Name as Name,e.Surname as Surname , co.Name as Country from Employees e
JOIN Cities c ON e.CityId = c.Id
JOIN Countries co ON c.CountryId = co.Id
where e.Salary > 2000

--*  Hansi sheherin hansi olkeye aid olduqunu gosterin.
select ci.Name,c.Name as CityName from Cities ci
Join Countries c
on c.Id = ci.CountryId

-- Positioni "Reseption" olan ishcilerin table-larin id-leri daxil olmamaq sherti ile daxil olmamaq sherti ile butun melumatlarini gostermek.
select Name , Surname , Age , Salary , Position , IsDeleted , CityId from Employees where Position = 'Reseption'

--- * ishden cixan ishcilerin yashadiqi sheher ve olkeleri, hemcinin ishcilerin oz ad ve soyadlarini gosteren query yazin.
select e.Name as Name , e.Surname as Surname,c.Name as CityName , co.Name as CountryName from Employees e
JOIN Cities c ON e.CityId = c.Id
JOIN Countries co ON c.CountryId = co.Id
where e.IsDeleted = 1
