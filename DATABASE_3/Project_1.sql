-- ==============================
-- Database: MicrofinanceDB
-- ==============================
CREATE DATABASE MicrofinanceDB;
USE MicrofinanceDB;


-- ==============================
-- Superclass: Person
-- ==============================
CREATE TABLE Person (
    PersonID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Gender ENUM('Male','Female','Other'),
    DateOfBirth DATE,
    NationalID VARCHAR(20) UNIQUE,
    PhoneNumber VARCHAR(20),
    Address VARCHAR(100),
    Email VARCHAR(50)
);

-- ==============================
-- Subclasses of Person
-- ==============================
CREATE TABLE Client (
    ClientID INT PRIMARY KEY,
    JoinDate DATE,
    ClientType ENUM('Individual','Group'),
    BranchID INT,
    FOREIGN KEY (ClientID) REFERENCES Person(PersonID)
);

CREATE TABLE LoanOfficer (
    OfficerID INT PRIMARY KEY,
    Position VARCHAR(50),
    HireDate DATE,
    BranchID INT,
    FOREIGN KEY (OfficerID) REFERENCES Person(PersonID)
);

CREATE TABLE Guarantor (
    GuarantorID INT PRIMARY KEY,
    RelationshipToClient VARCHAR(50),
    FOREIGN KEY (GuarantorID) REFERENCES Person(PersonID)
);

-- ==============================
-- Branch
-- ==============================
CREATE TABLE Branch (
    BranchID INT AUTO_INCREMENT PRIMARY KEY,
    BranchName VARCHAR(50),
    Location VARCHAR(100),
    PhoneNumber VARCHAR(20),
    ManagerName VARCHAR(50)
);

ALTER TABLE Client
  ADD CONSTRAINT fk_client_branch FOREIGN KEY (BranchID) REFERENCES Branch(BranchID);

ALTER TABLE LoanOfficer
  ADD CONSTRAINT fk_officer_branch FOREIGN KEY (BranchID) REFERENCES Branch(BranchID);

-- ==============================
-- Account (Superclass)
-- ==============================
CREATE TABLE Account (
    AccountID INT AUTO_INCREMENT PRIMARY KEY,
    OpenDate DATE,
    Balance DECIMAL(12,2),
    Status ENUM('Active','Closed','Dormant'),
    ClientID INT,
    FOREIGN KEY (ClientID) REFERENCES Client(ClientID)
);

-- Subclasses of Account
CREATE TABLE SavingsAccount (
    AccountID INT PRIMARY KEY,
    InterestRate DECIMAL(5,2),
    MinBalance DECIMAL(10,2),
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID)
);

CREATE TABLE CurrentAccount (
    AccountID INT PRIMARY KEY,
    OverdraftLimit DECIMAL(10,2),
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID)
);

CREATE TABLE GroupAccount (
    AccountID INT PRIMARY KEY,
    GroupName VARCHAR(100),
    GroupSize INT,
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID)
);

-- ==============================
-- Loan
-- ==============================
CREATE TABLE Loan (
    LoanID INT AUTO_INCREMENT PRIMARY KEY,
    LoanType ENUM('Business','Education','Emergency','Personal'),
    PrincipalAmount DECIMAL(12,2),
    InterestRate DECIMAL(5,2),
    IssueDate DATE,
    DueDate DATE,
    Status ENUM('Pending','Approved','Active','Cleared','Defaulted'),
    ClientID INT,
    OfficerID INT,
    FOREIGN KEY (ClientID) REFERENCES Client(ClientID),
    FOREIGN KEY (OfficerID) REFERENCES LoanOfficer(OfficerID)
);

-- Collateral
CREATE TABLE Collateral (
    CollateralID INT AUTO_INCREMENT PRIMARY KEY,
    Type VARCHAR(50),
    Description VARCHAR(200),
    EstimatedValue DECIMAL(12,2),
    Status ENUM('Held','Released'),
    LoanID INT,
    FOREIGN KEY (LoanID) REFERENCES Loan(LoanID)
);

-- LoanRepayment (Weak Entity)
CREATE TABLE LoanRepayment (
    RepaymentID INT AUTO_INCREMENT PRIMARY KEY,
    RepaymentDate DATE,
    AmountPaid DECIMAL(12,2),
    ModeOfPayment ENUM('Cash','MobileMoney','BankTransfer'),
    RemainingBalance DECIMAL(12,2),
    LoanID INT,
    FOREIGN KEY (LoanID) REFERENCES Loan(LoanID)
);

-- Guarantor-Loan Relationship
CREATE TABLE LoanGuarantor (
    LoanID INT,
    GuarantorID INT,
    PRIMARY KEY (LoanID, GuarantorID),
    FOREIGN KEY (LoanID) REFERENCES Loan(LoanID),
    FOREIGN KEY (GuarantorID) REFERENCES Guarantor(GuarantorID)
);

-- ==============================
-- Transactions
-- ==============================
CREATE TABLE Transaction (
    TransactionID INT AUTO_INCREMENT PRIMARY KEY,
    TransactionType ENUM('Deposit','Withdrawal','Transfer','LoanRepayment'),
    Amount DECIMAL(12,2),
    TransactionDate DATE,
    ModeOfPayment ENUM('Cash','MobileMoney','Bank'),
    AccountID INT,
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID)
);