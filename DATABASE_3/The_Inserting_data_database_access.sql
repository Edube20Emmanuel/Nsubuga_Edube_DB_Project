-- CHECKING THE DATABASES I HAVE
SHOW DATABASES;

-- Choose the microfinance database
USE microfinancedb;

-- Checking the table sin the databases
SHOW TABLES;

/* ========================================================
SELECTING THE DATA FROM THE TABLES
=========================================================*/
-- Select all the data from the persons table
SELECT * 
FROM person;

/*==============================================================
INSERTING THE DATA INTO THE TABLES
==============================================================*/
-- ==============================
-- Branches across Uganda
-- ==============================
INSERT INTO Branch (BranchName, Location, PhoneNumber, ManagerName) VALUES
('Kampala Central Branch', 'Kampala, Central Region', '+256701111111', 'James Ssemanda'),
('Mbale Branch', 'Mbale, Eastern Region', '+256702222222', 'Sarah Nabirye'),
('Gulu Branch', 'Gulu, Northern Region', '+256703333333', 'Okello Richard'),
('Mbarara Branch', 'Mbarara, Western Region', '+256704444444', 'Katushabe Agnes'),
('Arua Branch', 'Arua, West Nile Region', '+256705555555', 'Drateru Patrick');

-- ==============================
-- Persons (Clients, LoanOfficers, Guarantors)
-- ==============================
INSERT INTO Person (FirstName, LastName, Gender, DateOfBirth, NationalID, PhoneNumber, Address, Email) VALUES
-- Clients
('John', 'Kagimu', 'Male', '1990-03-15', 'CF12345678', '+256771111111', 'Mukono Town', 'john.kagimu@ucu.ac.ug'),
('Amina', 'Namusoke', 'Female', '1988-07-22', 'CF87654321', '+256772222222', 'Kampala - Kawempe', 'amina.namusoke@gmail.com'),
('Okello', 'Simon', 'Male', '1995-11-05', 'CF11223344', '+256773333333', 'Gulu Town', 'okello.simon@yahoo.com'),
('Akello', 'Janet', 'Female', '1992-06-30', 'CF55667788', '+256774444444', 'Lira Town', 'akello.janet@outlook.com'),
('Tumusiime', 'Brian', 'Male', '1998-09-17', 'CF99887766', '+256775555555', 'Mbarara Town', 'brian.tumusiime@gmail.com'),

-- Loan Officers
('Nabirye', 'Gloria', 'Female', '1985-01-20', 'LO12345678', '+256776666666', 'Mbale Town', 'gloria.nabirye@bank.ug'),
('Ssewanyana', 'David', 'Male', '1983-05-25', 'LO22334455', '+256777777777', 'Kampala - Makindye', 'david.ssewanyana@bank.ug'),

-- Guarantors
('Adong', 'Peter', 'Male', '1975-12-12', 'GT33445566', '+256778888888', 'Kitgum Town', 'adong.peter@gmail.com'),
('Ninsiima', 'Catherine', 'Female', '1980-04-18', 'GT44556677', '+256779999999', 'Kabale Town', 'catherine.ninsiima@gmail.com');

-- ==============================
-- Clients (link to Person)
-- ==============================
INSERT INTO Client (ClientID, JoinDate, ClientType, BranchID) VALUES
(1, '2020-01-10', 'Individual', 1),
(2, '2019-05-12', 'Individual', 1),
(3, '2021-03-22', 'Individual', 3),
(4, '2020-08-19', 'Individual', 3),
(5, '2022-02-15', 'Individual', 4);

-- ==============================
-- Loan Officers
-- ==============================
INSERT INTO LoanOfficer (OfficerID, Position, HireDate, BranchID) VALUES
(6, 'Senior Loan Officer', '2015-06-01', 2),
(7, 'Loan Manager', '2014-09-15', 1);

-- ==============================
-- Guarantors
-- ==============================
INSERT INTO Guarantor (GuarantorID, RelationshipToClient) VALUES
(8, 'Uncle'),
(9, 'Sister');

-- ==============================
-- Accounts
-- ==============================
INSERT INTO Account (OpenDate, Balance, Status, ClientID) VALUES
('2020-02-01', 1500000, 'Active', 1),
('2019-06-01', 800000, 'Active', 2),
('2021-04-01', 200000, 'Dormant', 3),
('2020-09-01', 500000, 'Active', 4),
('2022-03-01', 1200000, 'Active', 5);

-- Savings Accounts
INSERT INTO SavingsAccount (AccountID, InterestRate, MinBalance) VALUES
(1, 5.5, 50000),
(2, 5.0, 30000);

-- Current Accounts
INSERT INTO CurrentAccount (AccountID, OverdraftLimit) VALUES
(3, 100000);

-- Group Accounts
INSERT INTO GroupAccount (AccountID, GroupName, GroupSize) VALUES
(4, 'Lira Women Savings Group', 20),
(5, 'Mbarara Youth SACCO', 15);

-- ==============================
-- Loans
-- ==============================
INSERT INTO Loan (LoanType, PrincipalAmount, InterestRate, IssueDate, DueDate, Status, ClientID, OfficerID) VALUES
('Business', 2000000, 10.0, '2021-05-01', '2022-05-01', 'Cleared', 1, 6),
('Education', 1500000, 8.0, '2021-08-15', '2022-08-15', 'Cleared', 2, 7),
('Emergency', 500000, 12.0, '2022-01-10', '2022-07-10', 'Defaulted', 3, 6),
('Business', 3000000, 9.5, '2022-04-12', '2023-04-12', 'Active', 4, 7),
('Personal', 1000000, 11.0, '2022-06-20', '2023-06-20', 'Pending', 5, 6);

-- ==============================
-- Collateral
-- ==============================
INSERT INTO Collateral (Type, Description, EstimatedValue, Status, LoanID) VALUES
('Land', '50x100 plot in Mukono', 7000000, 'Held', 1),
('Vehicle', 'Toyota Premio 2002 Model', 12000000, 'Held', 2),
('Assets', 'Shop stock in Mbale Market', 2000000, 'Held', 3),
('Agreement', 'Guarantor signed agreement', 0, 'Held', 4);

-- ==============================
-- Loan Repayments
-- ==============================
INSERT INTO LoanRepayment (RepaymentDate, AmountPaid, ModeOfPayment, RemainingBalance, LoanID) VALUES
('2021-06-01', 500000, 'Cash', 1500000, 1),
('2021-07-01', 500000, 'MobileMoney', 1000000, 1),
('2021-08-01', 1000000, 'BankTransfer', 0, 1),

('2021-09-01', 500000, 'Cash', 1000000, 2),
('2022-02-01', 1000000, 'BankTransfer', 0, 2);

-- ==============================
-- Loan Guarantors
-- ==============================
INSERT INTO LoanGuarantor (LoanID, GuarantorID) VALUES
(4, 8),
(5, 9);

-- ==============================
-- Transactions
-- ==============================
INSERT INTO Transaction (TransactionType, Amount, TransactionDate, ModeOfPayment, AccountID) VALUES
('Deposit', 200000, '2020-03-01', 'Cash', 1),
('Withdrawal', 50000, '2020-04-01', 'MobileMoney', 1),
('LoanRepayment', 500000, '2021-06-01', 'Cash', 1),
('Deposit', 100000, '2019-07-10', 'Bank', 2),
('Transfer', 200000, '2021-05-01', 'MobileMoney', 3),
('Deposit', 150000, '2020-10-05', 'Cash', 4),
('Withdrawal', 50000, '2021-01-15', 'Bank', 5);