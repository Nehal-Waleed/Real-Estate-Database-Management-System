create database RealEstateCompany;
use RealEstateCompany;
show tables ;
select * from employee;
select * from customers;
select * from manager;
select * from property;
select * from appointments;
select * from followups;
select * from sales;

create table employee ( 
emp_id int(25) primary key,
emp_name varchar(35),
emp_email varchar(45),
emp_phone int(35),
emp_salary int(25),
emp_hire_date date,
target int(50)
);
ALTER TABLE employee 
ADD manager_id INT,
ADD FOREIGN KEY (manager_id) REFERENCES manager (mang_id);
UPDATE employee
SET manager_id = 11000
WHERE emp_id BETWEEN 201 AND 215;
UPDATE employee
SET manager_id = 12000
WHERE emp_id BETWEEN 216 AND 225;
UPDATE employee
SET manager_id = 13000
WHERE emp_id BETWEEN 226 AND 230;
UPDATE employee
SET manager_id = 14000
WHERE emp_id BETWEEN 231 AND 236 ;
INSERT INTO employee 
VALUES
(204,'Tamer Salah','tamer.salah@example.com',1022220004,63000,'2020-07-19',6),
(205,'Mona Saeed','mona.saeed@example.com',1022220005,5800,'2023-02-15',3),
(206,'Aya Khaled','aya.khaled@example.com',1022220006,6000,'2022-08-01',4),
(207,'Noha Adel','noha.adel@example.com',1022220007,5900,'2021-06-10',4),
(201,'Ali Mahmoud','ali.mahmoud@example.com',1022220001,6000,'2022-01-10',5),
(202,'Hossam Adel','hossam.adel@example.com',1022220002,6200,'2021-11-05',4),
(203,'Karim Nasser','karim.nasser@example.com',1022220003,6100,'2023-03-12',3),
(208,'Heba Magdy','heba.magdy@example.com',1022220008,6100,'2020-04-25',5),
(209,'Mostafa Amin','mostafa.amin@example.com',1022220009,7000,'2020-06-20',6),
(210,'Islam Farouk','islam.farouk@example.com',1022220010,6800,'2021-09-15',5),
(211,'Amr Zaki','amr.zaki@example.com',1022220011,7200,'2019-02-01',7),
(212,'Maher Adel','maher.adel@example.com',1022220012,6900,'2022-05-18',5),
(213,'Rehab Samy','rehab.samy@example.com',1022220013,5500,'2023-04-10',3),
(214,'Nada Fawzy','nada.fawzy@example.com',1022220014,5600,'2022-12-12',4),
(215,'Dina Ashraf','dina.ashraf@example.com',1022220015,5700,'2021-01-20',4),
(216,'Farah Nabil','farah.nabil@example.com',1022220016,5800,'2020-08-08',5),
(217,'Mahmoud Ashraf','mahmoud.ashraf@example.com',1022220017,6500,'2021-03-18',5),
(218,'Youssef Kamal','youssef.kamal@example.com',1022220018,6400,'2022-06-22',4),
(219,'Ayman Lotfy','ayman.lotfy@example.com',1022220019,6600,'2025-10-30',6),
(220,'Bassem Saad','bassem.saad@example.com',1022220020,6700,'2019-12-05',0),
(221,'Salma Nabil','salma.nabil@example.com',1022220021,6200,'2020-09-25',4),
(222,'Nour Adel','nour.adel@example.com',1022220022,6000,'2021-07-14',4),
(223,'Hany Mostafa','hany.mostafa@example.com',1022220023,6300,'2022-11-11',5),
(224,'Rana Saeed','rana.saeed@example.com',1022220024,6100,'2023-01-09',3),
(225,'Yassin Hany','yassin.hany@example.com',1022220025,8000,'2019-01-05',7),
(226,'Sherif Adel','sherif.adel@example.com',1022220026,7800,'2018-03-17',6),
(227,'Ola Samir','ola.samir@example.com',1022220027,7600,'2025-06-06',5),
(228,'Fady Rami','fady.rami@example.com',1022220028,7700,'2021-04-21',6),
(229,'Tarek Hamdy','tarek.hamdy@example.com',1022220029,6500,'2025-02-02',4),
(230,'Mariam Adel','mariam.adel@example.com',1022220030,6600,'2021-09-09',5),
(231,'Hassan Younes','hassan.younes@example.com',1022220031,6700,'2020-05-15',5),
(232,'Rasha Amin','rasha.amin@example.com',1022220032,6400,'2023-03-03',3),
(233, 'Khaled Saad','khaled.saad@example.com',1022220033,7000,'2019-08-18',6),
(234,'Mai Tamer','mai.tamer@example.com',1022220034,6900,'2025-12-12',5),
(235,'Nader Fathy','nader.fathy@example.com',1022220035,7200,'2018-11-01',1),
(236,'Rim Magdy','rim.magdy@example.com',1022220036,6800,'2025-04-04',4);

Alter table employee 
ADD Bounus int (30);

update employee
set emp_salary=40000
WHERE target >= 4;

SELECT emp_id, SUM(target)
FROM employee
GROUP BY emp_id;

SELECT e.emp_id, a.apt_date, a.apt_status
FROM employee e left JOIN appointments a
ON e.emp_id = a.employee_id AND a.apt_status = 'scheduled';

SELECT e.emp_name , SUM(s.commission_amount + (s.commission_amount * 0.10)) AS total_commission
FROM sales s JOIN employee e
ON s.employee_id = e.emp_id
WHERE s.sales_status = 'Completed'
GROUP BY e.emp_name
HAVING COUNT(s.sales_id) > 2;

create table customers ( 
c_id int(25) primary key ,
c_name varchar(35),
c_email varchar(45),
c_phone int(35),
c_status varchar(25));

INSERT INTO customers
 VALUES
(1,'Ahmed Salah','ahmed1@example.com',1010000001,'new customer'),
(2,'Mona Ali','mona2@example.com',1010000002,'previous customer'),
(3,'Khaled Hassan','khaled3@example.com',1010000003,'new customer'),
(4,'Sara Mahmoud','sara4@example.com',1010000004,'new customer'),
(5,'Omar Fathy','omar5@example.com',1010000005,'previous customer'),
(6,'Nour Adel','nour6@example.com',1010000006,'new customer'),
(7,'Hany Samir','hany7@example.com',1010000007,'new customer'),
(8,'Mai Tamer','mai8@example.com',1010000008,'previous customer'),
(9,'Youssef Kamal','youssef9@example.com',1010000009,'new customer'),
(10,'Dina Ashraf','dina10@example.com',1010000010,'new customer'),
(11,'Mostafa Amin','mostafa11@example.com',1010000011,'previous customer'),
(12,'Aya Khaled','aya12@example.com',1010000012,'new customer'),
(13,'Tarek Hamdy','tarek13@example.com',1010000013,'new customer'),
(14,'Salma Nabil','salma14@example.com',1010000014,'previous customer'),
(15,'Islam Farouk','islam15@example.com',1010000015,'new customer'),
(16,'Rana Saeed','rana16@example.com',1010000016,'new customer'),
(17,'Sherif Adel','sherif17@example.com',1010000017,'previous customer'),
(18,'Farah Nabil','farah18@example.com',1010000018,'new customer'),
(19,'Hossam Adel','hossam19@example.com',1010000019,'new customer'),
(20,'Nada Fawzy','nada20@example.com',1010000020,'previous customer'),
(21,'Amr Zaki','amr21@example.com',1010000021,'new customer'),
(22,'Heba Magdy','heba22@example.com',1010000022,'new customer'),
(23,'Karim Nasser','karim23@example.com',1010000023,'previous customer'),
(24,'Noha Adel','noha24@example.com',1010000024,'new customer'),
(25,'Maher Adel','maher25@example.com',1010000025,'new customer'),
(26,'Rasha Amin','rasha26@example.com',1010000026,'previous customer'),
(27,'Ayman Lotfy','ayman27@example.com',1010000027,'new customer'),
(28,'Bassem Saad','bassem28@example.com',1010000028,'new customer'),
(29,'Rim Magdy','rim29@example.com',1010000029,'previous customer'),
(30,'Fady Rami','fady30@example.com',1010000030,'new customer'),
(31,'Hassan Younes','hassan31@example.com',1010000031,'new customer'),
(32,'Mai Adel','mai32@example.com',1010000032,'previous customer'),
(33,'Nader Fathy','nader33@example.com',1010000033,'new customer'),
(34,'Ola Samir','ola34@example.com',1010000034,'new customer'),
(35,'Tamer Salah','tamer35@example.com',1010000035,'previous customer'),
(36,'Rehab Samy','rehab36@example.com',1010000036,'new customer'),
(37,'Mahmoud Ashraf','mahmoud37@example.com',1010000037,'new customer'),
(38,'Yara Mostafa','yara38@example.com',1010000038,'previous customer'),
(39,'Adel Saeed','adel39@example.com',1010000039,'new customer'),
(40,'Menna Hossam','menna40@example.com',1010000040,'new customer'),
(41,'Ibrahim Kamel','ibrahim41@example.com',1010000041,'previous customer'),
(42,'Tasneem Adel','tasneem42@example.com',1010000042,'new customer'),
(43,'Ehab Nabil','ehab43@example.com',1010000043,'new customer'),
(44,'Nermine Salah','nermine44@example.com',1010000044,'previous customer'),
(45,'Sameh Lotfy','sameh45@example.com',1010000045,'new customer'),
(46,'Huda Kamal','huda46@example.com',1010000046,'new customer'),
(47,'Belal Fawzy','belal47@example.com',1010000047,'previous customer'),
(48,'Ghada Youssef','ghada48@example.com',1010000048,'new customer'),
(49,'Wael Magdy','wael49@example.com',1010000049,'new customer'),
(50,'Rania Youssef','rania50@example.com',1010000050,'previous customer'),
(51,'Sayed Ali','sayed51@example.com',1010000051,'new customer'),
(52,'Marwa Adel','marwa52@example.com',1010000052,'previous customer'),
(53,'Hatem Samy','hatem53@example.com',1010000053,'new customer'),
(54,'Dalia Hassan','dalia54@example.com',1010000054,'new customer'),
(55,'Maged Shawky','maged55@example.com',1010000055,'previous customer'),
(56,'Asmaa Farouk','asmaa56@example.com',1010000056,'new customer'),
(57,'Nabil Roshdy','nabil57@example.com',1010000057,'new customer'),
(58,'Hagar Tamer','hagar58@example.com',1010000058,'previous customer'),
(59,'Mohab Salah','mohab59@example.com',1010000059,'new customer'),
(60,'Laila Ahmed','laila60@example.com',1010000060,'new customer'),
(61,'Fares Nabil','fares61@example.com',1010000061,'previous customer'),
(62,'Nada Younes','nada62@example.com',1010000062,'new customer'),
(63,'Ziad Kamal','ziad63@example.com',1010000063,'new customer'),
(64,'Hala Mahmoud','hala64@example.com',1010000064,'previous customer'),
(65,'Eslam Nasser','eslam65@example.com',1010000065,'new customer'),
(66,'Menna Tarek','menna66@example.com',1010000066,'new customer'),
(67,'Osama Ashraf','osama67@example.com',1010000067,'previous customer'),
(68,'Hend Mostafa','hend68@example.com',1010000068,'new customer'),
(69,'Yassin Magdy','yassin69@example.com',1010000069,'new customer'),
(70,'Hossam Kamel','hossam70@example.com',1010000070,'previous customer'),
(71,'Rola Sami','rola71@example.com',1010000071,'new customer'),
(72,'Alaa Fathy','alaa72@example.com',1010000072,'new customer'),
(73,'Mahmoud Zaki','mahmoud73@example.com',1010000073,'previous customer'),
(74,'Ingy Salah','ingy74@example.com',1010000074,'new customer'),
(75,'Mostafa Karam','mostafa75@example.com',1010000075,'new customer'),
(76,'Shaimaa Adel','shaimaa76@example.com',1010000076,'previous customer'),
(77,'Hany Youssef','hany77@example.com',1010000077,'new customer'),
(78,'Mervat Samir','mervat78@example.com',1010000078,'new customer'),
(79,'Badr Nabil','badr79@example.com',1010000079,'previous customer'),
(80,'Riham Hassan','riham80@example.com',1010000080,'new customer'),
(81,'Talaat Amin','talaat81@example.com',1010000081,'new customer'),
(82,'Dania Fathy','dania82@example.com',1010000082,'previous customer'),
(83,'Youssef Lotfy','youssef83@example.com',1010000083,'new customer'),
(84,'Rawan Adel','rawan84@example.com',1010000084,'new customer'),
(85,'Samer Roshdy','samer85@example.com',1010000085,'previous customer'),
(86,'Nesma Kamal','nesma86@example.com',1010000086,'new customer'),
(87,'Atef Saad','atef87@example.com',1010000087,'new customer'),
(88,'Mai Farid','mai88@example.com',1010000088,'previous customer'),
(89,'Hisham Younes','hisham89@example.com',1010000089,'new customer'),
(90,'Doaa Mahmoud','doaa90@example.com',1010000090,'new customer'),
(91,'Eman Salah','eman91@example.com',1010000091,'previous customer'),
(92,'Tariq Samir','tariq92@example.com',1010000092,'new customer'),
(93,'Sondos Adel','sondos93@example.com',1010000093,'new customer'),
(94,'Fouad Kamel','fouad94@example.com',1010000094,'previous customer'),
(95,'Hala Nasser','hala95@example.com',1010000095,'new customer'),
(96,'Amina Zaki','amina96@example.com',1010000096,'new customer'),
(97,'Sameer Hassan','sameer97@example.com',1010000097,'previous customer'),
(98,'Menna Saeed','menna98@example.com',1010000098,'new customer'),
(99,'Yehia Fathy','yehia99@example.com',1010000099,'new customer'),
(100,'Rasha Kamal','rasha100@example.com',1010000100,'previous customer'),
(101,'Adham Reda','adham101@example.com',1010000101,'new customer'),
(102,'Huda Adel','huda102@example.com',1010000102,'new customer'),
(103,'Basel Amin','basel103@example.com',1010000103,'previous customer'),
(104,'Gihan Salah','gihan104@example.com',1010000104,'new customer'),
(105,'Karam Samy','karam105@example.com',1010000105,'new customer'),
(106,'Nihad Mostafa','nihad106@example.com',1010000106,'previous customer'),
(107,'Tala Kamal','tala107@example.com',1010000107,'new customer'),
(108,'Ramy Ashraf','ramy108@example.com',1010000108,'new customer'),
(109,'Hany Fawzy','hany109@example.com',1010000109,'previous customer'),
(110,'Mariam Adel','mariam110@example.com',1010000110,'new customer'),
(111,'Ihab Saeed','ihab111@example.com',1010000111,'new customer'),
(112,'Yasmin Hassan','yasmin112@example.com',1010000112,'previous customer'),
(113,'Hatem Adel','hatem113@example.com',1010000113,'new customer'),
(114,'Dalia Samir','dalia114@example.com',1010000114,'new customer'),
(115,'Sherif Nabil','sherif115@example.com',1010000115,'previous customer'),
(116,'Rola Fathy','rola116@example.com',1010000116,'new customer'),
(117,'Ayman Kamal','ayman117@example.com',1010000117,'new customer'),
(118,'Hend Youssef','hend118@example.com',1010000118,'previous customer'),
(119,'Sameera Adel','sameera119@example.com',1010000119,'new customer'),
(120,'Fadi Rami','fadi120@example.com',1010000120,'new customer');

Alter table customers 
Add customers_feedback varchar(80);

SELECT c_id, c_name, c_phone, c_status
FROM customers
WHERE c_status = 'previous customer';

SELECT c.c_id, s.sales_status , s.sales_id
FROM customers c JOIN sales s
ON c.c_id = s.customer_id
WHERE s.sales_status = 'Not Completed';

SELECT c_status, COUNT(*) AS total_customers
FROM customers
GROUP BY c_status;

SELECT  c.c_id,  c.c_name, SUM(s.sales_price) AS total_paid
FROM customers c
JOIN sales s
ON c.c_id = s.customer_id
WHERE s.sales_status = 'completed'
GROUP BY c.c_id, c.c_name
HAVING SUM(s.sales_price) > 1000000;

create table manager ( 
mang_id int (25) primary key ,
mang_name varchar (35),
mang_email varchar (45),
mang_phone int (35),
mang_salary int (25) ,
mang_hire_date date,
position varchar (45));

INSERT INTO manager 
VALUES
(11000, 'Ahmed Hassan', 'ahmed.hassan@example.com', 01011110000, 20000, '2020-01-10', 'Sales Manager'),
(12000, 'Sara Ali', 'sara.ali@example.com', 01011110001, 22000, '2019-05-20', 'HR Manager'),
(13000, 'Mohamed Samir', 'mohamed.samir@example.com', 01011110002, 25000, '2018-09-15', 'Finance Manager'),
(14000, 'Nour Tarek', 'nour.tarek@example.com', 01011110003, 18000, '2021-02-10', 'Marketing Manager'),
(15000, 'Omar Fathy', 'omar.fathy@example.com', 01011110005, 19500, '2022-07-01', 'Project Manager'),
(16000, 'Rania Youssef', 'rania.youssef@example.com', 01011110006, 21000, '2020-11-11', 'Property Manager'),
(17000, 'Kareem Salah', 'kareem.salah@example.com', 01011110007, 26000, '2016-03-22', 'General Manager'),
(18000, 'Adham Reda', 'adham.reda@example.com', 01011110009, 20000, '2019-06-30', 'Sales Manager'),
(19000, 'Majed Shawky', 'majed.shawky@example.com', 01011110013, 25500, '2017-10-10', 'Senior Sales Manager'),
(120000, 'Youssef Adel', 'youssef.adel@example.com', 01011110015, 23000, '2019-03-03', 'CEO Manager');

ALTER TABLE manager
ADD assistant_name VARCHAR(50);

update manager
set mang_salary= 55000
WHERE mang_hire_date >= '2019-01-01' ;

SELECT max(mang_salary), position
FROM manager
GROUP BY position;

SELECT m.mang_id, m.mang_name AS manager_name, e.emp_id, e.emp_name AS employee_name
FROM manager m left JOIN employee e
ON m.mang_id = e.manager_id;

SELECT  m.mang_name AS manager_name, COUNT(e.emp_id) AS total_employees
FROM manager m JOIN employee e
ON m.mang_id = e.manager_id
GROUP BY m.mang_name
HAVING COUNT(e.emp_id) >= 3;
 
CREATE TABLE property (
    Pro_Id INT (20) primary key,
    Pro_Location VARCHAR (20),
    Pro_Description VARCHAR (20),
    Pro_type VARCHAR (20),
    Pro_Price INT (20),
    Pro_Status VARCHAR (20),
    Pro_Finishing_type VARCHAR (20),
    Pro_Delivery_date DATE
);

INSERT INTO property 
VALUES
(1,'Cairo','Nice apartment','apartment',500000,'available','lux','2024-01-10'),
(2,'Giza','Luxury villa','villa',2500000,'sold','super_lux','2023-12-15'),
(3,'Alex','Sea view unit','unit',800000,'rented','finished','2024-03-01'),
(4,'Cairo','Office space','commercial',1200000,'available','core','2024-06-20'),
(5,'Giza','Residential building','building',5000000,'sold','semi_finished','2023-11-30'),
(6,'Cairo','Modern apartment','apartment',600000,'rented','finished','2024-02-12'),
(7,'Alex','Small villa','villa',1800000,'available','lux','2024-07-05'),
(8,'Giza','Shop unit','commercial',900000,'sold','core','2023-10-18'),
(9,'Cairo','Family unit','unit',750000,'available','semi_finished','2024-05-14'),
(10,'Alex','Apartment near sea','apartment',700000,'rented','lux','2024-01-25'),
(11,'Cairo','Business building','building',6200000,'available','super_lux','2024-09-01'),
(12,'Giza','Luxury apartment','apartment',950000,'sold','lux','2023-12-01'),
(13,'Alex','Commercial store','commercial',1100000,'rented','finished','2024-04-08'),
(14,'Cairo','Independent villa','villa',3000000,'available','super_lux','2024-08-19'),
(15,'Giza','Studio unit','unit',400000,'sold','core','2023-09-10'),
(16,'Cairo','Apartment','apartment',520000,'available','finished','2024-03-17'),
(17,'Alex','Villa compound','villa',2800000,'rented','lux','2024-02-22'),
(18,'Giza','Office unit','commercial',1000000,'available','semi_finished','2024-06-30'),
(19,'Cairo','Residential unit','unit',680000,'sold','finished','2023-11-05'),
(20,'Alex','Apartment','apartment',720000,'available','lux','2024-07-12'),
(21,'Cairo','Apartment','apartment',530000,'rented','core','2024-02-01'),
(22,'Giza','Building','building',5400000,'available','semi_finished','2024-10-10'),
(23,'Alex','Villa','villa',2600000,'sold','super_lux','2023-12-20'),
(24,'Cairo','Commercial','commercial',1300000,'available','finished','2024-08-01'),
(25,'Giza','Unit','unit',620000,'rented','lux','2024-04-14'),
(26,'Cairo','Apartment','apartment',580000,'sold','finished','2023-10-30'),
(27,'Alex','Building','building',4900000,'available','core','2024-11-01'),
(28,'Giza','Villa','villa',3100000,'available','lux','2024-09-22'),
(29,'Cairo','Commercial','commercial',1400000,'rented','semi_finished','2024-06-10'),
(30,'Alex','Unit','unit',710000,'sold','finished','2023-11-18'),
(31,'Cairo','Apartment','apartment',610000,'available','lux','2024-06-01'),
(32,'Giza','Villa','villa',2700000,'sold','super_lux','2023-12-05'),
(33,'Alex','Unit','unit',730000,'rented','finished','2024-03-03'),
(34,'Cairo','Building','building',5800000,'available','semi_finished','2024-12-01'),
(35,'Giza','Commercial','commercial',1250000,'sold','core','2023-09-22'),
(36,'Cairo','Apartment','apartment',550000,'rented','finished','2024-01-18'),
(37,'Alex','Villa','villa',2950000,'available','lux','2024-10-12'),
(38,'Giza','Unit','unit',690000,'sold','semi_finished','2023-10-01'),
(39,'Cairo','Commercial','commercial',1350000,'available','core','2024-07-07'),
(40,'Alex','Building','building',5100000,'rented','finished','2024-02-14'),
(41,'Cairo','Apartment','apartment',620000,'available','lux','2024-06-15'),
(42,'Giza','Villa','villa',3200000,'sold','super_lux','2023-11-15'),
(43,'Alex','Unit','unit',740000,'available','finished','2024-09-01'),
(44,'Cairo','Commercial','commercial',1500000,'rented','semi_finished','2024-05-20'),
(45,'Giza','Building','building',6000000,'available','core','2024-12-15'),
(46,'Cairo','Apartment','apartment',570000,'sold','finished','2023-10-10'),
(47,'Alex','Villa','villa',2850000,'available','lux','2024-08-08'),
(48,'Giza','Unit','unit',650000,'rented','semi_finished','2024-04-05'),
(49,'Cairo','Commercial','commercial',1450000,'sold','core','2023-09-01'),
(50,'Alex','Building','building',5300000,'available','finished','2024-11-20'),
(51,'Cairo','Apartment','apartment',630000,'available','lux','2024-07-01'),
(52,'Giza','Villa','villa',3400000,'sold','super_lux','2023-12-18'),
(53,'Alex','Unit','unit',770000,'rented','finished','2024-02-20'),
(54,'Cairo','Commercial','commercial',1600000,'available','core','2024-10-01'),
(55,'Giza','Building','building',6200000,'available','semi_finished','2024-12-30'),
(56,'Cairo','Apartment','apartment',590000,'rented','finished','2024-03-10'),
(57,'Alex','Villa','villa',3050000,'available','lux','2024-09-15'),
(58,'Giza','Unit','unit',680000,'sold','semi_finished','2023-10-25'),
(59,'Cairo','Commercial','commercial',1550000,'available','core','2024-08-11'),
(60,'Alex','Building','building',5450000,'rented','finished','2024-01-30'),
(61,'Cairo','Apartment','apartment',640000,'available','lux','2024-07-20'),
(62,'Giza','Villa','villa',3500000,'sold','super_lux','2023-12-28'),
(63,'Alex','Unit','unit',780000,'rented','finished','2024-03-15'),
(64,'Cairo','Commercial','commercial',1650000,'available','core','2024-10-18'),
(65,'Giza','Building','building',6300000,'available','semi_finished','2025-01-05'),
(66,'Cairo','Apartment','apartment',600000,'sold','finished','2023-11-02'),
(67,'Alex','Villa','villa',3150000,'available','lux','2024-11-01'),
(68,'Giza','Unit','unit',700000,'rented','semi_finished','2024-04-20'),
(69,'Cairo','Commercial','commercial',1700000,'available','core','2024-09-01'),
(70,'Alex','Building','building',5600000,'available','finished','2024-12-01'),
(71,'Cairo','Apartment','apartment',650000,'available','lux','2024-08-05'),
(72,'Giza','Villa','villa',3600000,'sold','super_lux','2023-12-31'),
(73,'Alex','Unit','unit',790000,'rented','finished','2024-02-28'),
(74,'Cairo','Commercial','commercial',1750000,'available','core','2024-11-10'),
(75,'Giza','Building','building',6400000,'available','semi_finished','2025-01-20'),
(76,'Cairo','Apartment','apartment',610000,'rented','finished','2024-03-25'),
(77,'Alex','Villa','villa',3250000,'available','lux','2024-10-05'),
(78,'Giza','Unit','unit',710000,'sold','semi_finished','2023-11-20'),
(79,'Cairo','Commercial','commercial',1800000,'available','core','2024-09-25'),
(80,'Alex','Building','building',5700000,'rented','finished','2024-02-10'),
(81,'Cairo','Apartment','apartment',660000,'available','lux','2024-08-20'),
(82,'Giza','Villa','villa',3700000,'sold','super_lux','2024-01-05'),
(83,'Alex','Unit','unit',800000,'rented','finished','2024-04-10'),
(84,'Cairo','Commercial','commercial',1850000,'available','core','2024-11-30'),
(85,'Giza','Building','building',6500000,'available','semi_finished','2025-02-01'),
(86,'Cairo','Apartment','apartment',620000,'sold','finished','2023-11-18'),
(87,'Alex','Villa','villa',3350000,'available','lux','2024-11-15'),
(88,'Giza','Unit','unit',720000,'rented','semi_finished','2024-05-05'),
(89,'Cairo','Commercial','commercial',1900000,'available','core','2024-10-10'),
(90,'Alex','Building','building',5800000,'available','finished','2024-12-20'),
(91,'Cairo','Apartment','apartment',670000,'available','lux','2024-09-01'),
(92,'Giza','Villa','villa',3800000,'sold','super_lux','2024-01-15'),
(93,'Alex','Unit','unit',810000,'rented','finished','2024-05-20'),
(94,'Cairo','Commercial','commercial',1950000,'available','core','2024-12-05'),
(95,'Giza','Building','building',6600000,'available','semi_finished','2025-02-15'),
(96,'Cairo','Apartment','apartment',630000,'rented','finished','2024-04-01'),
(97,'Alex','Villa','villa',3450000,'available','lux','2024-12-01'),
(98,'Giza','Unit','unit',730000,'sold','semi_finished','2023-12-01'),
(99,'Cairo','Commercial','commercial',2000000,'available','core','2024-11-01'),
(100,'Alex','Building','building',5900000,'rented','finished','2024-03-01'),
(101,'Cairo','Apartment','apartment',680000,'available','lux','2024-09-15'),
(102,'Giza','Villa','villa',3900000,'sold','super_lux','2024-02-01'),
(103,'Alex','Unit','unit',820000,'rented','finished','2024-06-01'),
(104,'Cairo','Commercial','commercial',2050000,'available','core','2024-12-20'),
(105,'Giza','Building','building',6700000,'available','semi_finished','2025-03-01'),
(106,'Cairo','Apartment','apartment',640000,'sold','finished','2023-12-10'),
(107,'Alex','Villa','villa',3550000,'available','lux','2025-01-01'),
(108,'Giza','Unit','unit',740000,'rented','semi_finished','2024-06-15'),
(109,'Cairo','Commercial','commercial',2100000,'available','core','2025-01-10'),
(110,'Alex','Building','building',6000000,'available','finished','2025-02-01'),
(111,'Cairo','Apartment','apartment',690000,'available','lux','2024-10-01'),
(112,'Giza','Villa','villa',4000000,'sold','super_lux','2024-02-20'),
(113,'Alex','Unit','unit',830000,'rented','finished','2024-07-01'),
(114,'Cairo','Commercial','commercial',2150000,'available','core','2025-02-15'),
(115,'Giza','Building','building',6800000,'available','semi_finished','2025-03-20'),
(116,'Cairo','Apartment','apartment',650000,'rented','finished','2024-05-01'),
(117,'Alex','Villa','villa',3650000,'available','lux','2025-01-20'),
(118,'Giza','Unit','unit',750000,'sold','semi_finished','2024-01-10'),
(119,'Cairo','Commercial','commercial',2200000,'available','core','2025-03-01'),
(120,'Alex','Building','building',6100000,'available','finished','2025-04-01');

ALTER TABLE property
ADD pro_installment_status INT;

UPDATE property
SET Pro_Price = Pro_Price + (Pro_Price * 0.5)
WHERE Pro_Finishing_type = 'super_lux';

SELECT p.Pro_Location, p.Pro_Price, c.c_name, s.sales_status
FROM sales s JOIN property p
ON s.property_id = p.Pro_Id
JOIN customers c ON s.customer_id = c.c_id;

SELECT Pro_Location, COUNT(Pro_id) AS total_properties
FROM property
GROUP BY Pro_Location;

SELECT c.c_name AS customer_name, 
SUM(p.Pro_Price - (p.Pro_Price * 0.5)) AS total_value_after_discount
FROM sales s JOIN property p 
ON s.property_id = p.Pro_Id
JOIN customers c ON s.customer_id = c.c_id
WHERE s.sales_status = 'Completed'
GROUP BY c.c_name
HAVING COUNT(p.Pro_Id) > 0;

CREATE TABLE followups (
    foll_id INT(25) PRIMARY KEY,
    customer_id INT(30),
    FOREIGN KEY (customer_id) REFERENCES customers(c_id),
    employee_id INT(20),
    FOREIGN KEY (employee_id) REFERENCES employee(emp_id),
    foll_date DATE,
    foll_type VARCHAR(30),
    notes VARCHAR(30),
    next_followup_date DATE,
    foll_status VARCHAR(25)
);

INSERT INTO followups 
VALUES
(1, 12, 203, '2025-01-01', 'Phone Call', 'Follow up note', '2025-01-05', 'Pending'),
(2, 45, 210, '2025-01-02', 'Email', 'Follow up note', '2025-01-06', 'Completed'),
(3, 7, 218, '2025-01-03', 'Meeting', 'Follow up note', '2025-01-07', 'Pending'),
(4, 89, 225, '2025-01-04', 'Phone Call', 'Follow up note', '2025-01-08', 'Completed'),
(5, 3, 212, '2025-01-05', 'Email', 'Follow up note', '2025-01-09', 'Pending'),
(6, 67, 236, '2025-01-06', 'Meeting', 'Follow up note', '2025-01-10', 'Completed'),
(7, 21, 203, '2025-01-07', 'Phone Call', 'Follow up note', '2025-01-11', 'Pending'),
(8, 104, 210, '2025-01-08', 'Email', 'Follow up note', '2025-01-12', 'Completed'),
(9, 9, 218, '2025-01-09', 'Meeting', 'Follow up note', '2025-01-13', 'Pending'),
(10, 56, 225, '2025-01-10', 'Phone Call', 'Follow up note', '2025-01-14', 'Completed'),
(11, 18, 212, '2025-01-11', 'Email', 'Follow up note', '2025-01-15', 'Pending'),
(12, 92, 236, '2025-01-12', 'Meeting', 'Follow up note', '2025-01-16', 'Completed'),
(13, 41, 203, '2025-01-13', 'Phone Call', 'Follow up note', '2025-01-17', 'Pending'),
(14, 6, 210, '2025-01-14', 'Email', 'Follow up note', '2025-01-18', 'Completed'),
(15, 73, 218, '2025-01-15', 'Meeting', 'Follow up note', '2025-01-19', 'Pending'),
(16, 27, 225, '2025-01-16', 'Phone Call', 'Follow up note', '2025-01-20', 'Completed'),
(17, 110, 212, '2025-01-17', 'Email', 'Follow up note', '2025-01-21', 'Pending'),
(18, 14, 236, '2025-01-18', 'Meeting', 'Follow up note', '2025-01-22', 'Completed'),
(19, 65, 203, '2025-01-19', 'Phone Call', 'Follow up note', '2025-01-23', 'Pending'),
(20, 98, 210, '2025-01-20', 'Email', 'Follow up note', '2025-01-24', 'Completed'),
(21, 31, 218, '2025-01-21', 'Meeting', 'Follow up note', '2025-01-25', 'Pending'),
(22, 2, 225, '2025-01-22', 'Phone Call', 'Follow up note', '2025-01-26', 'Completed'),
(23, 84, 212, '2025-01-23', 'Email', 'Follow up note', '2025-01-27', 'Pending'),
(24, 53, 236, '2025-01-24', 'Meeting', 'Follow up note', '2025-01-28', 'Completed'),
(25, 117, 203, '2025-01-25', 'Phone Call', 'Follow up note', '2025-01-29', 'Pending'),
(26, 24, 210, '2025-01-26', 'Email', 'Follow up note', '2025-01-30', 'Completed'),
(27, 69, 218, '2025-01-27', 'Meeting', 'Follow up note', '2025-01-31', 'Pending'),
(28, 8, 225, '2025-01-28', 'Phone Call', 'Follow up note', '2025-02-01', 'Completed'),
(29, 96, 212, '2025-01-29', 'Email', 'Follow up note', '2025-02-02', 'Pending'),
(30, 36, 236, '2025-01-30', 'Meeting', 'Follow up note', '2025-02-03', 'Completed'),
(31, 59, 203, '2025-01-31', 'Phone Call', 'Follow up note', '2025-02-04', 'Pending'),
(32, 101, 210, '2025-02-01', 'Email', 'Follow up note', '2025-02-05', 'Completed'),
(33, 11, 218, '2025-02-02', 'Meeting', 'Follow up note', '2025-02-06', 'Pending'),
(34, 78, 225, '2025-02-03', 'Phone Call', 'Follow up note', '2025-02-07', 'Completed'),
(35, 44, 212, '2025-02-04', 'Email', 'Follow up note', '2025-02-08', 'Pending'),
(36, 90, 236, '2025-02-05', 'Meeting', 'Follow up note', '2025-02-09', 'Completed'),
(37, 22, 205, '2025-02-06', 'Phone Call', 'Follow up note', '2025-02-10', 'Pending'),
(38, 74, 219, '2025-02-07', 'Email', 'Follow up note', '2025-02-11', 'Completed'),
(39, 5, 233, '2025-02-08', 'Meeting', 'Follow up note', '2025-02-12', 'Pending'),
(40, 88, 211, '2025-02-09', 'Phone Call', 'Follow up note', '2025-02-13', 'Completed'),
(41, 16, 224, '2025-02-10', 'Email', 'Follow up note', '2025-02-14', 'Pending'),
(42, 101, 236, '2025-02-11', 'Meeting', 'Follow up note', '2025-02-15', 'Completed'),
(43, 39, 208, '2025-02-12', 'Phone Call', 'Follow up note', '2025-02-16', 'Pending'),
(44, 67, 217, '2025-02-13', 'Email', 'Follow up note', '2025-02-17', 'Completed'),
(45, 12, 230, '2025-02-14', 'Meeting', 'Follow up note', '2025-02-18', 'Pending'),
(46, 95, 202, '2025-02-15', 'Phone Call', 'Follow up note', '2025-02-19', 'Completed'),
(47, 58, 214, '2025-02-16', 'Email', 'Follow up note', '2025-02-20', 'Pending'),
(48, 3, 229, '2025-02-17', 'Meeting', 'Follow up note', '2025-02-21', 'Completed'),
(49, 120, 235, '2025-02-18', 'Phone Call', 'Follow up note', '2025-02-22', 'Pending'),
(50, 44, 207, '2025-02-19', 'Email', 'Follow up note', '2025-02-23', 'Completed'),
(51, 9, 221, '2025-02-20', 'Meeting', 'Follow up note', '2025-02-24', 'Pending'),
(52, 83, 232, '2025-02-21', 'Phone Call', 'Follow up note', '2025-02-25', 'Completed'),
(53, 27, 204, '2025-02-22', 'Email', 'Follow up note', '2025-02-26', 'Pending'),
(54, 111, 216, '2025-02-23', 'Meeting', 'Follow up note', '2025-02-27', 'Completed'),
(55, 36, 228, '2025-02-24', 'Phone Call', 'Follow up note', '2025-02-28', 'Pending'),
(56, 70, 234, '2025-02-25', 'Email', 'Follow up note', '2025-03-01', 'Completed'),
(57, 18, 209, '2025-02-26', 'Meeting', 'Follow up note', '2025-03-02', 'Pending'),
(58, 92, 223, '2025-02-27', 'Phone Call', 'Follow up note', '2025-03-03', 'Completed'),
(59, 61, 231, '2025-02-28', 'Email', 'Follow up note', '2025-03-04', 'Pending'),
(60, 7, 206, '2025-03-01', 'Meeting', 'Follow up note', '2025-03-05', 'Completed'),
(61, 48, 218, '2025-03-02', 'Phone Call', 'Follow up note', '2025-03-06', 'Pending'),
(62, 105, 226, '2025-03-03', 'Email', 'Follow up note', '2025-03-07', 'Completed'),
(63, 33, 235, '2025-03-04', 'Meeting', 'Follow up note', '2025-03-08', 'Pending'),
(64, 79, 213, '2025-03-05', 'Phone Call', 'Follow up note', '2025-03-09', 'Completed'),
(65, 14, 220, '2025-03-06', 'Email', 'Follow up note', '2025-03-10', 'Pending'),
(66, 97, 227, '2025-03-07', 'Meeting', 'Follow up note', '2025-03-11', 'Completed'),
(67, 52, 203, '2025-03-08', 'Phone Call', 'Follow up note', '2025-03-12', 'Pending'),
(68, 6, 215, '2025-03-09', 'Email', 'Follow up note', '2025-03-13', 'Completed'),
(69, 86, 229, '2025-03-10', 'Meeting', 'Follow up note', '2025-03-14', 'Pending'),
(70, 24, 234, '2025-03-11', 'Phone Call', 'Follow up note', '2025-03-15', 'Completed'),
(71, 110, 208, '2025-03-12', 'Email', 'Follow up note', '2025-03-16', 'Pending'),
(72, 41, 222, '2025-03-13', 'Meeting', 'Follow up note', '2025-03-17', 'Completed'),
(73, 66, 230, '2025-03-14', 'Phone Call', 'Follow up note', '2025-03-18', 'Pending'),
(74, 2, 204, '2025-03-15', 'Email', 'Follow up note', '2025-03-19', 'Completed'),
(75, 118, 217, '2025-03-16', 'Meeting', 'Follow up note', '2025-03-20', 'Pending'),
(76, 55, 236, '2025-03-17', 'Phone Call', 'Follow up note', '2025-03-21', 'Completed'),
(77, 31, 210, '2025-03-18', 'Email', 'Follow up note', '2025-03-22', 'Pending'),
(78, 90, 224, '2025-03-19', 'Meeting', 'Follow up note', '2025-03-23', 'Completed'),
(79, 10, 231, '2025-03-20', 'Phone Call', 'Follow up note', '2025-03-24', 'Pending'),
(80, 73, 205, '2025-03-21', 'Email', 'Follow up note', '2025-03-25', 'Completed'),
(81, 46, 219, '2025-03-22', 'Meeting', 'Follow up note', '2025-03-26', 'Pending'),
(82, 115, 232, '2025-03-23', 'Phone Call', 'Follow up note', '2025-03-27', 'Completed'),
(83, 20, 207, '2025-03-24', 'Email', 'Follow up note', '2025-03-28', 'Pending'),
(84, 68, 221, '2025-03-25', 'Meeting', 'Follow up note', '2025-03-29', 'Completed'),
(85, 99, 234, '2025-03-26', 'Phone Call', 'Follow up note', '2025-03-30', 'Pending'),
(86, 35, 211, '2025-03-27', 'Email', 'Follow up note', '2025-03-31', 'Completed'),
(87, 81, 225, '2025-03-28', 'Meeting', 'Follow up note', '2025-04-01', 'Pending'),
(88, 4, 236, '2025-03-29', 'Phone Call', 'Follow up note', '2025-04-02', 'Completed'),
(89, 57, 206, '2025-03-30', 'Email', 'Follow up note', '2025-04-03', 'Pending'),
(90, 102, 218, '2025-03-31', 'Meeting', 'Follow up note', '2025-04-04', 'Completed'),
(91, 14, 203, '2025-04-01', 'Phone Call', 'Follow up note', '2025-04-05', 'Pending'),
(92, 77, 214, '2025-04-02', 'Email', 'Follow up note', '2025-04-06', 'Completed'),
(93, 32, 229, '2025-04-03', 'Meeting', 'Follow up note', '2025-04-07', 'Pending'),
(94, 109, 221, '2025-04-04', 'Phone Call', 'Follow up note', '2025-04-08', 'Completed'),
(95, 6, 235, '2025-04-05', 'Email', 'Follow up note', '2025-04-09', 'Pending'),
(96, 91, 210, '2025-04-06', 'Meeting', 'Follow up note', '2025-04-10', 'Completed'),
(97, 45, 224, '2025-04-07', 'Phone Call', 'Follow up note', '2025-04-11', 'Pending'),
(98, 118, 233, '2025-04-08', 'Email', 'Follow up note', '2025-04-12', 'Completed'),
(99, 21, 205, '2025-04-09', 'Meeting', 'Follow up note', '2025-04-13', 'Pending'),
(100, 63, 217, '2025-04-10', 'Phone Call', 'Follow up note', '2025-04-14', 'Completed'),
(101, 8, 231, '2025-04-11', 'Email', 'Follow up note', '2025-04-15', 'Pending'),
(102, 96, 208, '2025-04-12', 'Meeting', 'Follow up note', '2025-04-16', 'Completed'),
(103, 37, 226, '2025-04-13', 'Phone Call', 'Follow up note', '2025-04-17', 'Pending'),
(104, 112, 236, '2025-04-14', 'Email', 'Follow up note', '2025-04-18', 'Completed'),
(105, 54, 212, '2025-04-15', 'Meeting', 'Follow up note', '2025-04-19', 'Pending'),
(106, 17, 219, '2025-04-16', 'Phone Call', 'Follow up note', '2025-04-20', 'Completed'),
(107, 88, 234, '2025-04-17', 'Email', 'Follow up note', '2025-04-21', 'Pending'),
(108, 25, 206, '2025-04-18', 'Meeting', 'Follow up note', '2025-04-22', 'Completed'),
(109, 70, 223, '2025-04-19', 'Phone Call', 'Follow up note', '2025-04-23', 'Pending'),
(110, 4, 215, '2025-04-20', 'Email', 'Follow up note', '2025-04-24', 'Completed'),
(111, 101, 228, '2025-04-21', 'Meeting', 'Follow up note', '2025-04-25', 'Pending'),
(112, 48, 211, '2025-04-22', 'Phone Call', 'Follow up note', '2025-04-26', 'Completed'),
(113, 13, 235, '2025-04-23', 'Email', 'Follow up note', '2025-04-27', 'Pending'),
(114, 92, 202, '2025-04-24', 'Meeting', 'Follow up note', '2025-04-28', 'Completed'),
(115, 66, 218, '2025-04-25', 'Phone Call', 'Follow up note', '2025-04-29', 'Pending'),
(116, 29, 227, '2025-04-26', 'Email', 'Follow up note', '2025-04-30', 'Completed'),
(117, 115, 231, '2025-04-27', 'Meeting', 'Follow up note', '2025-05-01', 'Pending'),
(118, 52, 209, '2025-04-28', 'Phone Call', 'Follow up note', '2025-05-02', 'Completed'),
(119, 9, 222, '2025-04-29', 'Email', 'Follow up note', '2025-05-03', 'Pending'),
(120, 84, 236, '2025-04-30', 'Meeting', 'Follow up note', '2025-05-04', 'Completed'),
(121, 34, 204, '2025-05-01', 'Phone Call', 'Follow up note', '2025-05-05', 'Pending'),
(122, 119, 213, '2025-05-02', 'Email', 'Follow up note', '2025-05-06', 'Completed'),
(123, 58, 229, '2025-05-03', 'Meeting', 'Follow up note', '2025-05-07', 'Pending'),
(124, 2, 216, '2025-05-04', 'Phone Call', 'Follow up note', '2025-05-08', 'Completed'),
(125, 97, 234, '2025-05-05', 'Email', 'Follow up note', '2025-05-09', 'Pending'),
(126, 41, 207, '2025-05-06', 'Meeting', 'Follow up note', '2025-05-10', 'Completed'),
(127, 76, 221, '2025-05-07', 'Phone Call', 'Follow up note', '2025-05-11', 'Pending'),
(128, 19, 232, '2025-05-08', 'Email', 'Follow up note', '2025-05-12', 'Completed'),
(129, 108, 210, '2025-05-09', 'Meeting', 'Follow up note', '2025-05-13', 'Pending'),
(130, 61, 225, '2025-05-10', 'Phone Call', 'Follow up note', '2025-05-14', 'Completed'),
(131, 12, 206, '2025-05-11', 'Email', 'Follow up note', '2025-05-15', 'Pending'),
(132, 89, 219, '2025-05-12', 'Meeting', 'Follow up note', '2025-05-16', 'Completed'),
(133, 46, 233, '2025-05-13', 'Phone Call', 'Follow up note', '2025-05-17', 'Pending'),
(134, 104, 211, '2025-05-14', 'Email', 'Follow up note', '2025-05-18', 'Completed'),
(135, 27, 226, '2025-05-15', 'Meeting', 'Follow up note', '2025-05-19', 'Pending'),
(136, 72, 235, '2025-05-16', 'Phone Call', 'Follow up note', '2025-05-20', 'Completed'),
(137, 6, 208, '2025-05-17', 'Email', 'Follow up note', '2025-05-21', 'Pending'),
(138, 83, 222, '2025-05-18', 'Meeting', 'Follow up note', '2025-05-22', 'Completed'),
(139, 117, 231, '2025-05-19', 'Phone Call', 'Follow up note', '2025-05-23', 'Pending'),
(140, 51, 204, '2025-05-20', 'Email', 'Follow up note', '2025-05-24', 'Completed'),
(141, 94, 217, '2025-05-21', 'Meeting', 'Follow up note', '2025-05-25', 'Pending'),
(142, 30, 236, '2025-05-22', 'Phone Call', 'Follow up note', '2025-05-26', 'Completed'),
(143, 69, 212, '2025-05-23', 'Email', 'Follow up note', '2025-05-27', 'Pending'),
(144, 1, 224, '2025-05-24', 'Meeting', 'Follow up note', '2025-05-28', 'Completed'),
(145, 110, 229, '2025-05-25', 'Phone Call', 'Follow up note', '2025-05-29', 'Pending'),
(146, 57, 205, '2025-05-26', 'Email', 'Follow up note', '2025-05-30', 'Completed'),
(147, 23, 218, '2025-05-27', 'Meeting', 'Follow up note', '2025-05-31', 'Pending'),
(148, 86, 233, '2025-05-28', 'Phone Call', 'Follow up note', '2025-06-01', 'Completed'),
(149, 15, 209, '2025-05-29', 'Email', 'Follow up note', '2025-06-02', 'Pending'),
(150, 100, 221, '2025-05-30', 'Meeting', 'Follow up note', '2025-06-03', 'Completed'),
(151, 64, 230, '2025-05-31', 'Phone Call', 'Follow up note', '2025-06-04', 'Pending'),
(152, 11, 214, '2025-06-01', 'Email', 'Follow up note', '2025-06-05', 'Completed'),
(153, 79, 235, '2025-06-02', 'Meeting', 'Follow up note', '2025-06-06', 'Pending'),
(154, 120, 207, '2025-06-03', 'Phone Call', 'Follow up note', '2025-06-07', 'Completed'),
(155, 35, 223, '2025-06-04', 'Email', 'Follow up note', '2025-06-08', 'Pending'),
(156, 93, 236, '2025-06-05', 'Meeting', 'Follow up note', '2025-06-09', 'Completed'),
(157, 47, 210, '2025-06-06', 'Phone Call', 'Follow up note', '2025-06-10', 'Pending'),
(158, 18, 225, '2025-06-07', 'Email', 'Follow up note', '2025-06-11', 'Completed'),
(159, 102, 232, '2025-06-08', 'Meeting', 'Follow up note', '2025-06-12', 'Pending'),
(160, 55, 204, '2025-06-09', 'Phone Call', 'Follow up note', '2025-06-13', 'Completed'),
(161, 90, 217, '2025-06-10', 'Email', 'Follow up note', '2025-06-14', 'Pending'),
(162, 26, 229, '2025-06-11', 'Meeting', 'Follow up note', '2025-06-15', 'Completed'),
(163, 71, 211, '2025-06-12', 'Phone Call', 'Follow up note', '2025-06-16', 'Pending'),
(164, 7, 236, '2025-06-13', 'Email', 'Follow up note', '2025-06-17', 'Completed'),
(165, 113, 218, '2025-06-14', 'Meeting', 'Follow up note', '2025-06-18', 'Pending'),
(166, 60, 230, '2025-06-15', 'Phone Call', 'Follow up note', '2025-06-19', 'Completed'),
(167, 38, 205, '2025-06-16', 'Email', 'Follow up note', '2025-06-20', 'Pending'),
(168, 98, 224, '2025-06-17', 'Meeting', 'Follow up note', '2025-06-21', 'Completed'),
(169, 19, 212, '2025-06-18', 'Phone Call', 'Follow up note', '2025-06-22', 'Pending'),
(170, 85, 231, '2025-06-19', 'Email', 'Follow up note', '2025-06-23', 'Completed'),
(171, 44, 206, '2025-06-20', 'Meeting', 'Follow up note', '2025-06-24', 'Pending'),
(172, 116, 219, '2025-06-21', 'Phone Call', 'Follow up note', '2025-06-25', 'Completed'),
(173, 67, 233, '2025-06-22', 'Email', 'Follow up note', '2025-06-26', 'Pending'),
(174, 3, 210, '2025-06-23', 'Meeting', 'Follow up note', '2025-06-27', 'Completed'),
(175, 92, 225, '2025-06-24', 'Phone Call', 'Follow up note', '2025-06-28', 'Pending'),
(176, 29, 236, '2025-06-25', 'Email', 'Follow up note', '2025-06-29', 'Completed'),
(177, 108, 218, '2025-06-26', 'Meeting', 'Follow up note', '2025-06-30', 'Pending'),
(178, 50, 204, '2025-06-27', 'Phone Call', 'Follow up note', '2025-07-01', 'Completed'),
(179, 16, 232, '2025-06-28', 'Email', 'Follow up note', '2025-07-02', 'Pending'),
(180, 74, 211, '2025-06-29', 'Meeting', 'Follow up note', '2025-07-03', 'Completed');

alter table followups
add next_followup_type int (20);

SELECT foll_date , employee_id
FROM followups
WHERE next_followup_date >= '2025-06-01';

SELECT 
    foll_status,
    COUNT(*) AS total_followups
FROM followups
GROUP BY foll_status;

SELECT f.foll_id, e.emp_name AS employee_name, f.foll_status
FROM followups f JOIN employee e
ON f.employee_id = e.emp_id
WHERE f.foll_status = 'Pending'
ORDER BY f.foll_id;

SELECT c.c_name,
       COUNT(f.foll_id) AS total_followups
FROM followups f JOIN customers c 
ON f.customer_id = c.c_id
WHERE f.foll_status = 'Completed'
GROUP BY c.c_name
HAVING COUNT(f.foll_id) >= 2;

create table sales(
sales_id int (20) Primary Key,
customer_id int (20),
FOREIGN KEY (customer_id) REFERENCES customers (c_id),
employee_id int(20),
FOREIGN KEY (employee_id) REFERENCES employee (emp_id),
property_id int(20),
FOREIGN KEY (property_id) REFERENCES property (pro_id),
sales_date date ,
sales_price int(30),
commission_amount int(30),
sales_status varchar(50),
appointments_id int (30),
FOREIGN KEY (appointments_id) REFERENCES appointments(apt_id)
);

INSERT INTO sales
VALUES
(1,2,201,1,'2024-01-01',1500000,30000,'Completed',5),
(2,2,202,2,'2024-01-02',1800000,36000,'Not Completed',12),
(3,3,203,3,'2024-01-03',1200000,24000,'Not Completed',3),
(4,4,204,4,'2024-01-04',2000000,40000,'Completed',20),
(5,5,205,5,'2024-01-05',1700000,34000,'Not Completed',7),
(6,6,206,6,'2024-01-06',1600000,32000,'Completed',7),
(7,7,207,7,'2024-01-07',1900000,38000,'Not Completed',15),
(8,8,208,8,'2024-01-08',2100000,42000,'Completed',2),
(9,9,209,9,'2024-01-09',1400000,28000,'Not Completed',20),
(10,10,210,10,'2024-01-10',1550000,31000,'Completed',9),
(11,11,211,11,'2024-01-11',1750000,35000,'Not Completed',25),
(12,12,212,12,'2024-01-12',1650000,33000,'Completed',18),
(13,13,213,13,'2024-01-13',1850000,37000,'Not Completed',30),
(14,14,214,14,'2024-01-14',1950000,39000,'Not Completed',22),
(15,15,215,15,'2024-01-15',2200000,44000,'Not Completed',40),
(16,16,216,16,'2024-01-16',1300000,26000,'Completed',33),
(17,17,217,17,'2024-01-17',1450000,29000,'Not Completed',12),
(18,18,218,18,'2024-01-18',1580000,31600,'Completed',55),
(19,19,219,19,'2024-01-19',1680000,33600,'Not Completed',41),
(20,20,220,20,'2024-01-20',2000000,40000,'Completed',60),
(21,1,221,21,'2024-01-21',1500000,30000,'Not Completed',18),
(22,2,222,22,'2024-01-22',1800000,36000,'Completed',70),
(23,3,223,23,'2024-01-23',1600000,32000,'Not Completed',25),
(24,4,224,24,'2024-01-24',2000000,40000,'Completed',44),
(25,5,225,25,'2024-01-25',1700000,34000,'Not Completed',33),
(26,6,226,26,'2024-01-26',1550000,31000,'Completed',80),
(27,7,227,27,'2024-01-27',1900000,38000,'Not Completed',21),
(28,8,228,28,'2024-01-28',2100000,42000,'Completed',90),
(29,9,229,29,'2024-01-29',1450000,29000,'Not Completed',55),
(31,11,230,1,'2024-02-01',1500000,30000,'Not Completed',22),
(32,12,231,2,'2024-02-02',1800000,36000,'Completed',35),
(33,13,232,3,'2024-02-03',1200000,24000,'Not Completed',18),
(34,14,233,4,'2024-02-04',2000000,40000,'Completed',44),
(35,15,234,5,'2024-02-05',1700000,34000,'Not Completed',30),
(36,16,235,6,'2024-02-06',1600000,32000,'Completed',55),
(37,17,236,7,'2024-02-07',1900000,38000,'Not Completed',21),
(38,18,201,8,'2024-02-08',2100000,42000,'Completed',90),
(39,19,202,9,'2024-02-09',1400000,28000,'Not Completed',41),
(40,20,203,10,'2024-02-10',1550000,31000,'Completed',18),
(41,1,204,11,'2024-02-11',1500000,30000,'Not Completed',60),
(42,2,205,12,'2024-02-12',1800000,36000,'Completed',70),
(43,3,206,13,'2024-02-13',1200000,24000,'Not Completed',33),
(44,4,207,14,'2024-02-14',2000000,40000,'Completed',80),
(45,5,208,15,'2024-02-15',1700000,34000,'Not Completed',55),
(46,6,209,16,'2024-02-16',1600000,32000,'Completed',99),
(47,7,210,17,'2024-02-17',1900000,38000,'Not Completed',25),
(48,8,211,18,'2024-02-18',2100000,42000,'Completed',88),
(49,9,212,19,'2024-02-19',1400000,28000,'Not Completed',41),
(50,10,213,20,'2024-02-20',1550000,31000,'Completed',61),
(51,11,214,21,'2024-02-21',1750000,35000,'Not Completed',72),
(52,12,215,22,'2024-02-22',1650000,33000,'Completed',33),
(53,13,216,23,'2024-02-23',1850000,37000,'Not Completed',55),
(54,14,217,24,'2024-02-24',1950000,39000,'Completed',100),
(55,15,218,25,'2024-02-25',2200000,44000,'Not Completed',40),
(56,16,219,26,'2024-02-26',1300000,26000,'Completed',88),
(57,17,220,27,'2024-02-27',1450000,29000,'Not Completed',65),
(58,18,221,28,'2024-02-28',1580000,31600,'Completed',120),
(59,19,222,29,'2024-03-01',1680000,33600,'Not Completed',90),
(60,20,223,30,'2024-03-02',2000000,40000,'Completed',99),
(61,1,224,1,'2024-03-03',1500000,30000,'Not Completed',101),
(62,2,225,2,'2024-03-04',1800000,36000,'Completed',110),
(63,3,226,3,'2024-03-05',1200000,24000,'Not Completed',88),
(64,4,227,4,'2024-03-06',2000000,40000,'Completed',95),
(65,5,228,5,'2024-03-07',1700000,34000,'Not Completed',72),
(66,6,229,6,'2024-03-08',1600000,32000,'Completed',120),
(67,7,230,7,'2024-03-09',1900000,38000,'Not Completed',90),
(68,8,231,8,'2024-03-10',2100000,42000,'Completed',130),
(69,9,232,9,'2024-03-11',1400000,28000,'Not Completed',99),
(70,10,233,10,'2024-03-12',1550000,31000,'Completed',111),
(71,11,234,11,'2024-03-13',1750000,35000,'Not Completed',122),
(72,12,235,12,'2024-03-14',1650000,33000,'Completed',88),
(73,13,236,13,'2024-03-15',1850000,37000,'Not Completed',100),
(74,14,201,14,'2024-03-16',1950000,39000,'Completed',135),
(75,15,202,15,'2024-03-17',2200000,44000,'Not Completed',120),
(76,16,203,16,'2024-03-18',1300000,26000,'Completed',90),
(77,17,204,17,'2024-03-19',1450000,29000,'Not Completed',130),
(78,18,205,18,'2024-03-20',1580000,31600,'Completed',111),
(79,19,206,19,'2024-03-21',1680000,33600,'Not Completed',100),
(80,20,207,20,'2024-03-22',2000000,40000,'Completed',120),
(81,1,208,21,'2024-03-23',1500000,30000,'Not Completed',135),
(82,2,209,22,'2024-03-24',1800000,36000,'Completed',120),
(83,3,210,23,'2024-03-25',1200000,24000,'Not Completed',99),
(84,4,211,24,'2024-03-26',2000000,40000,'Completed',130),
(85,5,212,25,'2024-03-27',1700000,34000,'Not Completed',140),
(86,6,213,26,'2024-03-28',1600000,32000,'Completed',111),
(87,7,214,27,'2024-03-29',1900000,38000,'Not Completed',120),
(88,8,215,28,'2024-03-30',2100000,42000,'Completed',130),
(89,9,216,29,'2024-03-31',1400000,28000,'Not Completed',99),
(90,10,217,30,'2024-04-01',1550000,31000,'Completed',135),
(91,11,218,1,'2024-04-02',1750000,35000,'Not Completed',120),
(92,12,219,2,'2024-04-03',1650000,33000,'Completed',130),
(93,13,220,3,'2024-04-04',1850000,37000,'Not Completed',99),
(94,14,221,4,'2024-04-05',1950000,39000,'Completed',140),
(95,15,222,5,'2024-04-06',2200000,44000,'Not Completed',120),
(96,16,223,6,'2024-04-07',1300000,26000,'Completed',130),
(97,17,224,7,'2024-04-08',1450000,29000,'Not Completed',111),
(98,18,225,8,'2024-04-09',1580000,31600,'Completed',135),
(99,19,226,9,'2024-04-10',1680000,33600,'Not Completed',120),
(100,20,227,10,'2024-04-11',2000000,40000,'Completed',130),
(101,1,228,11,'2024-04-12',1500000,30000,'Not Completed',140),
(102,2,229,12,'2024-04-13',1800000,36000,'Completed',120),
(103,3,230,13,'2024-04-14',1200000,24000,'Not Completed',130),
(104,4,231,14,'2024-04-15',2000000,40000,'Completed',135),
(105,5,232,15,'2024-04-16',1700000,34000,'Not Completed',111),
(106,6,233,16,'2024-04-17',1600000,32000,'Completed',120),
(107,7,234,17,'2024-04-18',1900000,38000,'Not Completed',140),
(108,8,235,18,'2024-04-19',2100000,42000,'Completed',130),
(109,9,236,19,'2024-04-20',1400000,28000,'Not Completed',120),
(110,10,201,20,'2024-04-21',1550000,31000,'Completed',135),
(111,11,202,21,'2024-04-22',1750000,35000,'Not Completed',120),
(112,12,203,22,'2024-04-23',1650000,33000,'Completed',130),
(113,13,204,23,'2024-04-24',1850000,37000,'Not Completed',140),
(114,14,205,24,'2024-04-25',1950000,39000,'Completed',120),
(115,15,206,25,'2024-04-26',2200000,44000,'Not Completed',130),
(116,16,207,26,'2024-04-27',1300000,26000,'Completed',135),
(117,17,208,27,'2024-04-28',1450000,29000,'Not Completed',120),
(118,18,209,28,'2024-04-29',1580000,31600,'Completed',130),
(119,19,210,29,'2024-04-30',1680000,33600,'Not Completed',135),
(120,20,211,30,'2024-04-30',2000000,40000,'Completed',140);

ALTER TABLE sales
ADD sales_Discount INT;

UPDATE sales 
SET commission_amount = commission_amount + 15000
WHERE sales_status = 'completed';

SELECT employee_id, SUM(sales_price)
FROM sales 
GROUP BY employee_id;

SELECT sales.sales_id, sales.sales_price, emp.emp_name 
FROM sales LEFT JOIN employee emp
ON sales.employee_id = emp.emp_id;

SELECT count(emp.emp_name) As no_of_employee , sales.sales_price AS total_sales_price
FROM sales JOIN employee emp 
ON sales.employee_id = emp.emp_id
WHERE sales.sales_status = 'completed'
GROUP BY sales.sales_price
HAVING sales.sales_price >= 500000;

create table appointments ( 
apt_id int (25)primary key,
customer_id int (30),
FOREIGN KEY (customer_id) REFERENCES customers(c_id), 
employee_id int (20),
FOREIGN KEY (employee_id) REFERENCES employee(emp_id),
Properties_id int (30),
FOREIGN KEY (Properties_id) REFERENCES Property(Pro_id),
apt_date date,
apt_status varchar(25), 
apt_notes varchar(50)
); 

INSERT INTO appointments
VALUES
(1, 1, 210, 45, '2025-01-01', 'Scheduled', 'Initial visit'),
(2, 5, 225, 12, '2025-01-02', 'Completed', 'Follow-up'),
(3, 8, 203, 78, '2025-01-03', 'Scheduled', 'Second visit'),
(4, 10,218,34, '2025-01-04','Completed', 'Final decision'),
(5, 1, 210, 45, '2025-01-05', 'Scheduled', 'Initial visit'),
(6, 5, 232, 90, '2025-01-06', 'Completed', 'Follow-up'),
(7, 8, 203, 12, '2025-01-07', 'Scheduled', 'Second visit'),
(8, 10, 221, 67, '2025-01-08', 'Scheduled', 'Initial visit'),
(9, 1, 210, 34, '2025-01-09', 'Completed', 'Follow-up'),
(10, 5, 225, 78, '2025-01-10', 'Scheduled', 'Second visit'),
(11, 8, 203, 56, '2025-01-11', 'Scheduled', 'Initial visit'),
(12, 10, 218, 90, '2025-01-12', 'Completed', 'Follow-up'),
(13, 1, 230, 23, '2025-01-13', 'Scheduled', 'Second visit'),
(14, 5, 225, 67, '2025-01-14', 'Scheduled', 'Initial visit'),
(15, 8, 203, 45, '2025-01-15', 'Completed', 'Follow-up'),
(16, 10, 218, 12, '2025-01-16', 'Scheduled', 'Second visit'),
(17, 1, 210, 78, '2025-01-17', 'Scheduled', 'Initial visit'),
(18, 5, 232, 34, '2025-01-18', 'Completed', 'Follow-up'),
(19, 8, 203, 90, '2025-01-19', 'Scheduled', 'Second visit'),
(20, 10, 221, 56, '2025-01-20', 'Scheduled', 'Initial visit'),
(21, 1, 210, 23, '2025-01-21', 'Completed', 'Follow-up'),
(22, 5, 225, 67, '2025-01-22', 'Scheduled', 'Second visit'),
(23, 8, 203, 12, '2025-01-23', 'Completed', 'Follow-up'),
(24, 10, 218, 45, '2025-01-24', 'Scheduled', 'Initial visit'),
(25, 7, 231, 18, '2025-01-25', 'Scheduled', 'Initial visit'),
(26, 45, 220, 77, '2025-01-26', 'Completed', 'Follow-up'),
(27, 12, 205, 34, '2025-01-27', 'Scheduled', 'Second visit'),
(28, 89, 236, 91, '2025-01-28', 'Cancelled', 'Client busy'),
(29, 3, 212, 18, '2025-01-29', 'Completed', 'Follow-up'),
(30, 67, 225, 56, '2025-01-30', 'Scheduled', 'Initial visit'),
(31, 21, 210, 12, '2025-01-31', 'Completed', 'Follow-up'),
(32, 104, 234, 99, '2025-02-01', 'Scheduled', 'Second visit'),
(33, 9, 203, 34, '2025-02-02', 'Completed', 'Final decision'),
(34, 56, 218, 77, '2025-02-03', 'Scheduled', 'Initial visit'),
(35, 18, 221, 5, '2025-02-04', 'Completed', 'Follow-up'),
(36, 92, 229, 63, '2025-02-05', 'Scheduled', 'Second visit'),
(37, 41, 236, 91, '2025-02-06', 'Cancelled', 'Client busy'),
(38, 6, 210, 12, '2025-02-07', 'Completed', 'Follow-up'),
(39, 73, 225, 56, '2025-02-08', 'Scheduled', 'Initial visit'),
(40, 27, 203, 34, '2025-02-09', 'Completed', 'Follow-up'),
(41, 110, 234, 88, '2025-02-10', 'Scheduled', 'Second visit'),
(42, 14, 212, 18, '2025-02-11', 'Completed', 'Follow-up'),
(43, 65, 218, 77, '2025-02-12', 'Scheduled', 'Initial visit'),
(44, 98, 236, 91, '2025-02-13', 'Cancelled', 'Client busy'),
(45, 31, 221, 5, '2025-02-14', 'Completed', 'Follow-up'),
(46, 2, 229, 63, '2025-02-15', 'Scheduled', 'Second visit'),
(47, 84, 203, 34, '2025-02-16', 'Completed', 'Follow-up'),
(48, 53, 210, 12, '2025-02-17', 'Scheduled', 'Initial visit'),
(49, 117, 218, 77, '2025-02-18', 'Completed', 'Follow-up'),
(50, 24, 225, 56, '2025-02-19', 'Scheduled', 'Second visit'),
(51, 69, 236, 91, '2025-02-20', 'Cancelled', 'Client busy'),
(52, 8, 212, 18, '2025-02-21', 'Completed', 'Follow-up'),
(53, 96, 203, 34, '2025-02-22', 'Scheduled', 'Initial visit'),
(54, 36, 221, 5, '2025-02-23', 'Completed', 'Follow-up'),
(55, 59, 229, 63, '2025-02-24', 'Scheduled', 'Second visit'),
(56, 101, 210, 12, '2025-02-25', 'Completed', 'Follow-up'),
(57, 11, 236, 91, '2025-02-26', 'Cancelled', 'Client busy'),
(58, 78, 218, 77, '2025-02-27', 'Scheduled', 'Initial visit'),
(59, 44, 212, 18, '2025-02-28', 'Completed', 'Follow-up'),
(60, 90, 203, 34, '2025-03-01', 'Scheduled', 'Second visit'),
(61, 5, 225, 56, '2025-03-02', 'Completed', 'Follow-up'),
(62, 66, 210, 12, '2025-03-03', 'Scheduled', 'Initial visit'),
(63, 109, 236, 91, '2025-03-04', 'Cancelled', 'Client busy'),
(64, 19, 221, 5, '2025-03-05', 'Completed', 'Follow-up'),
(65, 72, 229, 63, '2025-03-06', 'Scheduled', 'Second visit'),
(66, 33, 212, 18, '2025-03-07', 'Completed', 'Follow-up'),
(67, 118, 218, 77, '2025-03-08', 'Scheduled', 'Initial visit'),
(68, 48, 203, 34, '2025-03-09', 'Completed', 'Follow-up'),
(69, 82, 236, 91, '2025-03-10', 'Cancelled', 'Client busy'),
(70, 15, 210, 12, '2025-03-11', 'Scheduled', 'Second visit'),
(71, 61, 225, 56, '2025-03-12', 'Completed', 'Follow-up'),
(72, 106, 221, 5, '2025-03-13', 'Scheduled', 'Initial visit'),
(73, 29, 218, 77, '2025-03-14', 'Completed', 'Follow-up'),
(74, 94, 203, 34, '2025-03-15', 'Scheduled', 'Second visit'),
(75, 52, 236, 91, '2025-03-16', 'Cancelled', 'Client busy'),
(76, 4, 212, 18, '2025-03-17', 'Completed', 'Follow-up'),
(77, 87, 229, 63, '2025-03-18', 'Scheduled', 'Initial visit'),
(78, 38, 210, 12, '2025-03-19', 'Completed', 'Follow-up'),
(79, 112, 225, 56, '2025-03-20', 'Scheduled', 'Second visit'),
(80, 70, 203, 34, '2025-03-21', 'Completed', 'Follow-up'),
(81, 22, 218, 77, '2025-03-22', 'Scheduled', 'Initial visit'),
(82, 99, 212, 18, '2025-03-23', 'Completed', 'Follow-up'),
(83, 46, 236, 91, '2025-03-24', 'Cancelled', 'Client busy'),
(84, 120, 210, 12, '2025-03-25', 'Scheduled', 'Second visit'),
(85, 63, 225, 56, '2025-03-26', 'Completed', 'Follow-up'),
(86, 16, 203, 34, '2025-03-27', 'Scheduled', 'Initial visit'),
(87, 107, 218, 77, '2025-03-28', 'Completed', 'Follow-up'),
(88, 35, 221, 5, '2025-03-29', 'Scheduled', 'Second visit'),
(89, 91, 212, 18, '2025-03-30', 'Completed', 'Follow-up'),
(90, 58, 236, 34, '2025-03-31', 'Cancelled', 'Client busy'),
(91, 13, 218, 77, '2025-04-01', 'Scheduled', 'Initial visit'),
(92, 77, 210, 12, '2025-04-02', 'Completed', 'Follow-up'),
(93, 34, 225, 56, '2025-04-03', 'Scheduled', 'Second visit'),
(94, 101, 236, 91, '2025-04-04', 'Completed', 'Follow-up'),
(95, 6, 212, 18, '2025-04-05', 'Cancelled', 'Client busy'),
(96, 89, 229, 63, '2025-04-06', 'Scheduled', 'Initial visit'),
(97, 25, 203, 34, '2025-04-07', 'Completed', 'Follow-up'),
(98, 114, 218, 77, '2025-04-08', 'Scheduled', 'Second visit'),
(99, 41, 210, 12, '2025-04-09', 'Completed', 'Follow-up'),
(100, 9, 225, 56, '2025-04-10', 'Scheduled', 'Initial visit'),
(101, 56, 236, 91, '2025-04-11', 'Cancelled', 'Client busy'),
(102, 72, 212, 18, '2025-04-12', 'Completed', 'Follow-up'),
(103, 18, 203, 34, '2025-04-13', 'Scheduled', 'Initial visit'),
(104, 94, 229, 63, '2025-04-14', 'Completed', 'Follow-up'),
(105, 37, 218, 77, '2025-04-15', 'Scheduled', 'Second visit'),
(106, 61, 210, 12, '2025-04-16', 'Completed', 'Follow-up'),
(107, 109, 236, 91, '2025-04-17', 'Cancelled', 'Client busy'),
(108, 44, 212, 18, '2025-04-18', 'Scheduled', 'Initial visit'),
(109, 83, 225, 56, '2025-04-19', 'Completed', 'Follow-up'),
(110, 12, 203, 34, '2025-04-20', 'Scheduled', 'Second visit'),
(111, 98, 218, 77, '2025-04-21', 'Completed', 'Follow-up'),
(112, 66, 210, 12, '2025-04-22', 'Scheduled', 'Initial visit'),
(113, 21, 236, 91, '2025-04-23', 'Cancelled', 'Client busy'),
(114, 105, 229, 63, '2025-04-24', 'Completed', 'Follow-up'),
(115, 48, 212, 18, '2025-04-25', 'Scheduled', 'Second visit'),
(116, 90, 203, 34, '2025-04-26', 'Completed', 'Follow-up'),
(117, 7, 218, 77, '2025-04-27', 'Scheduled', 'Initial visit'),
(118, 116, 210, 12, '2025-04-28', 'Completed', 'Follow-up'),
(119, 53, 225, 56, '2025-04-29', 'Scheduled', 'Second visit'),
(120, 28, 236, 91, '2025-04-30', 'Cancelled', 'Client busy'),
(121, 100, 212, 18, '2025-05-01', 'Completed', 'Follow-up'),
(122, 64, 203, 34, '2025-05-02', 'Scheduled', 'Initial visit'),
(123, 15, 229, 63, '2025-05-03', 'Completed', 'Follow-up'),
(124, 111, 218, 77, '2025-05-04', 'Scheduled', 'Second visit'),
(125, 39, 210, 12, '2025-05-05', 'Completed', 'Follow-up'),
(126, 88, 236, 91, '2025-05-06', 'Cancelled', 'Client busy'),
(127, 24, 212, 18, '2025-05-07', 'Scheduled', 'Initial visit'),
(128, 97, 225, 56, '2025-05-08', 'Completed', 'Follow-up'),
(129, 50, 203, 34, '2025-05-09', 'Scheduled', 'Second visit'),
(130, 118, 218, 77, '2025-05-10', 'Completed', 'Follow-up'),
(131, 32, 210, 12, '2025-05-11', 'Scheduled', 'Initial visit'),
(132, 102, 236, 91, '2025-05-12', 'Cancelled', 'Client busy'),
(133, 69, 212, 18, '2025-05-13', 'Completed', 'Follow-up'),
(134, 17, 229, 63, '2025-05-14', 'Scheduled', 'Second visit'),
(135, 115, 203, 34, '2025-05-15', 'Completed', 'Follow-up'),
(136, 54, 218, 77, '2025-05-16', 'Scheduled', 'Initial visit'),
(137, 86, 210, 12, '2025-05-17', 'Completed', 'Follow-up'),
(138, 20, 225, 56, '2025-05-18', 'Scheduled', 'Second visit'),
(139, 108, 236, 91, '2025-05-19', 'Cancelled', 'Client busy'),
(140, 42, 212, 18, '2025-05-20', 'Completed', 'Follow-up');

ALTER TABLE appointments
ADD attendance_status VARCHAR(20);

UPDATE appointments
SET attendance_status = 'Attended'
WHERE apt_status = 'Completed';

SELECT a.apt_id, c.c_name AS customer_name, e.emp_name AS employee_name, a.apt_date, 
a.apt_status
FROM appointments a
JOIN customers c ON a.customer_id = c.c_id
JOIN employee e ON a.employee_id = e.emp_id;

SELECT apt_status, COUNT(*) AS total_appointments
FROM appointments
GROUP BY apt_status;

SELECT 
    c.c_name AS customer_name,
    COUNT(a.apt_id) AS total_completed_appointments
FROM appointments a JOIN customers c 
ON a.customer_id = c.c_id
WHERE a.apt_status = 'Completed'
GROUP BY c.c_name
HAVING COUNT(a.apt_id) >= 2;