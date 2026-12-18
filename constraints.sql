CREATE TABLE Members (
MemberID INT AUTO_INCREMENT PRIMARY KEY,
Name VARCHAR(100) NOT NULL,
ContactEmail VARCHAR(100) UNIQUE,
MembershipDate DATETIME DEFAULT NOW(),
Age INT CHECK (Age >= 18)
);

insert into members(Name, ContactEmail, Age)
VALUES ("Qasim","Qasim.m@fctraining.org",16);

select * from members;