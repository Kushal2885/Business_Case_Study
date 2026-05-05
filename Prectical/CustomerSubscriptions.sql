DROP DATABASE IF EXISTS churn_analysis;

CREATE DATABASE churn_analysis;
USE churn_analysis;

CREATE TABLE customersubscriptions (
    CustomerID TEXT,
    Name TEXT,
    Age INT,
    Gender TEXT,
    SubscriptionType TEXT,
    SubscriptionDate TEXT,
    LastLoginDate TEXT,
    TotalSessions INT,
    FeedbackScore INT,
    IsChurned INT
);
INSERT INTO customersubscriptions VALUES
('C001','Rahul Sharma',28,'Male','Monthly','2024-01-10','2024-03-01',12,8,0),
('C002','Priya Patel',34,'Female','Quarterly','2023-11-15','2024-02-20',20,9,0),
('C003','Amit Verma',45,'Male','Yearly','2023-05-05','2023-12-10',30,6,1),
('C004','Neha Shah',26,'Female','Monthly','2024-02-01','2024-02-25',8,7,0),
('C005','Rohan Mehta',31,'Male','Quarterly','2023-10-20','2024-01-15',15,5,1),
('C006','Kavya Nair',29,'Female','Yearly','2023-06-18','2024-02-28',25,9,0),
('C007','Arjun Singh',38,'Male','Monthly','2024-01-25','2024-03-02',10,6,1),
('C008','Simran Kaur',27,'Female','Quarterly','2023-12-05','2024-02-10',18,8,0),
('C009','Vikram Joshi',42,'Male','Yearly','2023-04-12','2023-11-30',22,4,1),
('C010','Ananya Desai',24,'Female','Monthly','2024-02-10','2024-03-01',6,9,0),
('C011','Manish Gupta',36,'Male','Quarterly','2023-09-15','2024-01-20',14,7,1),
('C012','Pooja Iyer',30,'Female','Yearly','2023-07-01','2024-02-22',28,9,0),
('C013','Deepak Yadav',40,'Male','Monthly','2024-01-12','2024-02-28',9,6,1),
('C014','Sneha Joshi',25,'Female','Quarterly','2023-11-01','2024-02-15',16,8,0),
('C015','Karan Malhotra',33,'Male','Yearly','2023-06-10','2023-12-20',21,5,1),
('C016','Meera Kapoor',28,'Female','Monthly','2024-02-05','2024-03-03',7,9,0),
('C017','Aditya Roy',37,'Male','Quarterly','2023-10-01','2024-01-25',13,6,1),
('C018','Ritika Sen',32,'Female','Yearly','2023-08-12','2024-02-18',24,8,0),
('C019','Nikhil Jain',41,'Male','Monthly','2024-01-18','2024-02-27',11,5,1),
('C020','Shreya Das',27,'Female','Quarterly','2023-12-01','2024-02-12',17,9,0),
('C021','Varun Khanna',35,'Male','Yearly','2023-05-20','2023-12-15',26,6,1),
('C022','Divya Menon',29,'Female','Monthly','2024-02-08','2024-03-01',8,8,0),
('C023','Sachin Patil',39,'Male','Quarterly','2023-09-25','2024-01-18',15,7,1),
('C024','Aisha Khan',26,'Female','Yearly','2023-07-15','2024-02-20',23,9,0),
('C025','Ritesh Agarwal',44,'Male','Monthly','2024-01-05','2024-02-26',10,4,1),
('C026','Nisha Reddy',31,'Female','Quarterly','2023-11-10','2024-02-14',19,8,0),
('C027','Anil Kumar',38,'Male','Yearly','2023-06-25','2023-12-05',20,5,1),
('C028','Payal Jain',24,'Female','Monthly','2024-02-12','2024-03-02',6,9,0),
('C029','Hemant Soni',42,'Male','Quarterly','2023-10-05','2024-01-22',14,6,1),
('C030','Riya Mehta',28,'Female','Yearly','2023-08-05','2024-02-25',25,9,0),
('C031','Akash Mishra',36,'Male','Monthly','2024-01-14','2024-02-28',9,5,1),
('C032','Komal Shah',27,'Female','Quarterly','2023-12-08','2024-02-11',18,8,0),
('C033','Raj Patel',40,'Male','Yearly','2023-04-22','2023-11-28',21,4,1),
('C034','Priya Nair',25,'Female','Monthly','2024-02-11','2024-03-01',7,9,0),
('C035','Ashish Verma',33,'Male','Quarterly','2023-10-15','2024-01-17',13,6,1),
('C036','Neha Gupta',29,'Female','Yearly','2023-07-22','2024-02-23',26,8,0),
('C037','Sandeep Yadav',41,'Male','Monthly','2024-01-20','2024-02-27',10,5,1),
('C038','Anjali Singh',28,'Female','Quarterly','2023-11-28','2024-02-16',17,9,0),
('C039','Ravi Kumar',45,'Male','Yearly','2023-05-18','2023-12-08',22,4,1),
('C040','Kritika Sharma',26,'Female','Monthly','2024-02-06','2024-03-02',8,9,0),
('C041','Mohit Jain',34,'Male','Quarterly','2023-09-30','2024-01-21',14,6,1),
('C042','Pallavi Das',30,'Female','Yearly','2023-06-30','2024-02-24',24,8,0),
('C043','Sunil Patel',39,'Male','Monthly','2024-01-09','2024-02-28',11,5,1),
('C044','Ritu Kapoor',27,'Female','Quarterly','2023-12-03','2024-02-13',18,9,0),
('C045','Amit Shah',43,'Male','Yearly','2023-04-30','2023-11-25',23,4,1),
('C046','Neha Reddy',25,'Female','Monthly','2024-02-09','2024-03-03',7,8,0),
('C047','Kunal Verma',35,'Male','Quarterly','2023-10-10','2024-01-19',15,6,1),
('C048','Sonia Mehta',29,'Female','Yearly','2023-08-18','2024-02-21',25,9,0),
('C049','Rahul Singh',38,'Male','Monthly','2024-01-22','2024-02-26',10,5,1),
('C050','Pooja Sharma',28,'Female','Quarterly','2023-11-18','2024-02-17',19,8,0);

select * from customersubscriptions;


-- Quary 1 --

SELECT 
    SubscriptionType,
    IsChurned,
    COUNT(*) AS TotalCustomers
FROM customersubscriptions
GROUP BY SubscriptionType, IsChurned;


-- Quary 2 -- 

SELECT 
    SubscriptionType,
    Gender,
    AVG(FeedbackScore) AS AvgFeedback
FROM customersubscriptions
GROUP BY SubscriptionType, Gender;

-- Quary 3 --

SELECT *
FROM customersubscriptions
WHERE TotalSessions < 5 AND FeedbackScore < 5;

-- Quary 4 -- 
SELECT *
FROM customersubscriptions
WHERE DATEDIFF(CURDATE(), STR_TO_DATE(LastLoginDate, '%Y-%m-%d')) > 60;

-- Quary 5 -- 

SELECT 
    SubscriptionType,
    COUNT(*) AS TotalCustomers,
    SUM(IsChurned) AS ChurnedCustomers,
    (SUM(IsChurned) / COUNT(*)) * 100 AS ChurnRate
FROM customersubscriptions
GROUP BY SubscriptionType;

-- Quary 6 -- 
SELECT *
FROM customersubscriptions
ORDER BY SubscriptionDate ASC
LIMIT 10;

-- Quary 7 --
SELECT 
    CASE 
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        ELSE '45+'
    END AS AgeGroup,
    COUNT(*) AS TotalCustomers,
    SUM(IsChurned) AS ChurnedCustomers
FROM customersubscriptions
GROUP BY AgeGroup;