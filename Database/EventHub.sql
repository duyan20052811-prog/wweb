IF DB_ID(N'EventHub') IS NULL
BEGIN
    EXEC(N'CREATE DATABASE [EventHub]');
END
GO

USE [EventHub];
GO

IF OBJECT_ID(N'dbo.Users', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Users
    (
        Id INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Users PRIMARY KEY,
        Code NVARCHAR(20) NOT NULL,
        Name NVARCHAR(100) NOT NULL,
        Department NVARCHAR(100) NOT NULL,
        Email NVARCHAR(150) NOT NULL,
        PasswordHash VARBINARY(32) NOT NULL,
        PasswordSalt VARBINARY(16) NOT NULL,
        Role NVARCHAR(20) NOT NULL CONSTRAINT DF_Users_Role DEFAULT N'Member',
        IsActive BIT NOT NULL CONSTRAINT DF_Users_IsActive DEFAULT 1,
        CreatedAt DATETIME NOT NULL CONSTRAINT DF_Users_CreatedAt DEFAULT GETDATE(),
        CONSTRAINT UQ_Users_Code UNIQUE (Code),
        CONSTRAINT UQ_Users_Email UNIQUE (Email),
        CONSTRAINT CK_Users_Role CHECK (Role IN (N'Admin', N'Member'))
    );
END
GO

IF OBJECT_ID(N'dbo.Events', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Events
    (
        Id INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Events PRIMARY KEY,
        Title NVARCHAR(200) NOT NULL,
        Location NVARCHAR(200) NOT NULL,
        StartTime DATETIME NOT NULL,
        Capacity INT NOT NULL,
        Description NVARCHAR(MAX) NOT NULL CONSTRAINT DF_Events_Description DEFAULT N'',
        CONSTRAINT CK_Events_Capacity CHECK (Capacity > 0)
    );
END
ELSE IF COL_LENGTH(N'dbo.Events', N'Description') IS NULL
BEGIN
    ALTER TABLE dbo.Events
        ADD Description NVARCHAR(MAX) NOT NULL
            CONSTRAINT DF_Events_Description DEFAULT N'';
END
GO

IF OBJECT_ID(N'dbo.Registrations', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Registrations
    (
        Id INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Registrations PRIMARY KEY,
        EventId INT NOT NULL,
        UserId INT NULL,
        FullName NVARCHAR(100) NOT NULL,
        Email NVARCHAR(150) NOT NULL,
        CreatedAt DATETIME NOT NULL CONSTRAINT DF_Registrations_CreatedAt DEFAULT GETDATE(),
        CONSTRAINT FK_Registrations_Events FOREIGN KEY (EventId) REFERENCES dbo.Events(Id),
        CONSTRAINT FK_Registrations_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(Id) ON DELETE SET NULL,
        CONSTRAINT UQ_Registrations_Event_Email UNIQUE (EventId, Email)
    );
END
ELSE IF COL_LENGTH(N'dbo.Registrations', N'UserId') IS NULL
BEGIN
    ALTER TABLE dbo.Registrations ADD UserId INT NULL;
END
GO

IF OBJECT_ID(N'dbo.FK_Registrations_Users', N'F') IS NULL
BEGIN
    ALTER TABLE dbo.Registrations
        ADD CONSTRAINT FK_Registrations_Users
        FOREIGN KEY (UserId) REFERENCES dbo.Users(Id) ON DELETE SET NULL;
END
GO

IF OBJECT_ID(N'dbo.Attendance', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Attendance
    (
        RegistrationId INT NOT NULL CONSTRAINT PK_Attendance PRIMARY KEY,
        IsPresent BIT NOT NULL CONSTRAINT DF_Attendance_IsPresent DEFAULT 0,
        MarkedAt DATETIME NULL,
        CONSTRAINT FK_Attendance_Registrations
            FOREIGN KEY (RegistrationId) REFERENCES dbo.Registrations(Id) ON DELETE CASCADE
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id=OBJECT_ID(N'dbo.Registrations') AND name=N'IX_Registrations_EventId')
    CREATE INDEX IX_Registrations_EventId ON dbo.Registrations(EventId);
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id=OBJECT_ID(N'dbo.Registrations') AND name=N'IX_Registrations_UserId')
    CREATE INDEX IX_Registrations_UserId ON dbo.Registrations(UserId);
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Events)
BEGIN
    INSERT INTO dbo.Events (Title, Location, StartTime, Capacity, Description)
    VALUES
        (N'Workshop ASP.NET', N'Phòng A101', '2027-01-15T08:00:00', 50,
         N'Buổi thực hành xây dựng website với ASP.NET Web Forms.'),
        (N'Ngày hội việc làm', N'Hội trường lớn', '2027-02-20T09:00:00', 200,
         N'Gặp gỡ các phòng ban và tìm hiểu cơ hội phát triển nội bộ.');
END
GO

-- Tạo tài khoản tại Register.aspx, sau đó cấp quyền quản trị cho tài khoản đó:
-- UPDATE dbo.Users SET Role = N'Admin' WHERE Code = N'MA_NHAN_VIEN';
