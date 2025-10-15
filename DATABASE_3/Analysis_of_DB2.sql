/*=================================================================================
ANALYSISNG THE DATABASE AND THE TABLES
================================================================================*/
-- Checking the databases
SHOW DATABASES;

-- Checking the tables available
SHOW TABLES;
/* ===============================================
ANALYZING THE DATA IN THE DATABASE
=================================================*/
-- account table
SELECT * FROM account;

-- Find the number of active and domant accounts
SELECT Status, COUNT(AccountID) AS number_of_accounts
FROM account
GROUP BY Status; 

-- branch table
SELECT * FROM branch;


-- client table
SELECT * FROM client;

-- Carring out the groupby on the client table
-- Find the number of clients in each client type
SELECT ClientType, COUNT(ClientID) AS number_of_clients
FROM client
GROUP BY ClientType;

-- person table
SELECT * 
FROM person;

-- Find the number of males and females in the table person
SELECT Gender, COUNT(Gender) AS no_of_people
FROM person
GROUP BY Gender;

-- Find the number of people by address
SELECT Address, COUNT(Address)
FROM person
GROUP BY  Address;


/* =================================================================
            TEAM---------------------7
	 NSUBUGA EMMANUEL & EMMANUEL EDUBE GULOBA
		       MULTIPLE QUERIES
==================================================================*/
-- Checking the available databases
SHOW DATABASES;

-- Choose the database
USE microfinancedb2;

-- Check for the tables in the database
SHOW TABLES;

-- 1 Retrieve All Active Clients in the Kampala Central Branch
SELECT
    P.FirstName,
    P.LastName,
    P.PhoneNumber,
    C.JoinDate
FROM
    Person AS P
JOIN
    Client AS C ON P.PersonID = C.ClientID
JOIN
    Branch AS B ON C.BranchID = B.BranchID
WHERE
    B.BranchName = 'Kampala Central Branch';
    

-- 2 Find All Loan Officers Hired Before 2017
SELECT
    P.FirstName,
    P.LastName,
    LO.Position,
    LO.HireDate
FROM
    Person AS P
JOIN
    LoanOfficer AS LO ON P.PersonID = LO.OfficerID
WHERE
    LO.HireDate < '2017-01-01'
ORDER BY
    LO.HireDate DESC;
    
-- Calculate the Total Principal Amount for Loans by Type
SELECT
    LoanType,
    COUNT(LoanID) AS NumberOfLoans,
    SUM(PrincipalAmount) AS TotalPrincipalAmount
FROM
    Loan
GROUP BY
    LoanType
ORDER BY
    TotalPrincipalAmount DESC;
    
-- 4 Determine the Average Account Balance for Each Branch
SELECT
    B.BranchName,
    AVG(A.Balance) AS AverageAccountBalance
FROM
    Account AS A
JOIN
    Client C ON A.ClientID = C.ClientID
JOIN
    Branch AS B ON C.BranchID = B.BranchID
GROUP BY
    B.BranchName
ORDER BY
    AverageAccountBalance DESC;
    
    
SELECT
	B.BranchName,
    COUNT(C.ClientID) AS number_of_clients,
	AVG(A.Balance) AS averageBalance
FROM 
	Account AS A
JOIN
	Client C ON A.CLientID = C.ClientID
JOIN
	Branch AS B ON C.BranchID = B.BranchID
GROUP BY B.BranchName;






