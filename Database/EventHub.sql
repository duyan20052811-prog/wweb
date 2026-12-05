CREATE DATABASE EventHub;
GO
USE EventHub;
GO
CREATE TABLE Events (
  Id INT IDENTITY PRIMARY KEY,
  Title NVARCHAR(200) NOT NULL,
  Location NVARCHAR(200) NOT NULL,
  StartTime DATETIME NOT NULL,
  Capacity INT NOT NULL CHECK (Capacity > 0)
);
CREATE TABLE Registrations (
  Id INT IDENTITY PRIMARY KEY,
  EventId INT NOT NULL REFERENCES Events(Id),
  FullName NVARCHAR(100) NOT NULL,
  Email NVARCHAR(150) NOT NULL,
  CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
  UNIQUE (EventId, Email)
);
INSERT INTO Events (Title, Location, StartTime, Capacity) VALUES
 (N'Workshop ASP.NET', N'Phòng A101', '2027-01-15T08:00:00', 50),
 (N'Ngày hội việc làm', N'Hội trường lớn', '2027-02-20T09:00:00', 200);
