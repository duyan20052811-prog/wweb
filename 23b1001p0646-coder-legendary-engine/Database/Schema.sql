SET ANSI_NULLS ON;
SET ANSI_PADDING ON;
SET ANSI_WARNINGS ON;
SET ARITHABORT ON;
SET CONCAT_NULL_YIELDS_NULL ON;
SET QUOTED_IDENTIFIER ON;
SET NUMERIC_ROUNDABORT OFF;
GO

IF DB_ID(N'InternalEvents') IS NULL
BEGIN
    CREATE DATABASE InternalEvents;
END;
GO

USE InternalEvents;
GO

IF OBJECT_ID(N'dbo.Events', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Events
    (
        EventId INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Events PRIMARY KEY,
        Title NVARCHAR(150) NOT NULL,
        Description NVARCHAR(MAX) NOT NULL,
        Location NVARCHAR(200) NOT NULL,
        StartAt DATETIME2(0) NOT NULL,
        EndAt DATETIME2(0) NOT NULL,
        IsPublished BIT NOT NULL CONSTRAINT DF_Events_IsPublished DEFAULT (0),
        CreatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Events_CreatedAt DEFAULT (GETDATE()),
        UpdatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Events_UpdatedAt DEFAULT (GETDATE()),
        CONSTRAINT CK_Events_DateRange CHECK (EndAt > StartAt)
    );

    CREATE INDEX IX_Events_PublicSchedule ON dbo.Events (IsPublished, StartAt);
END;
GO

IF OBJECT_ID(N'dbo.Registrations', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Registrations
    (
        RegistrationId INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Registrations PRIMARY KEY,
        EventId INT NOT NULL,
        FullName NVARCHAR(150) NOT NULL,
        Email NVARCHAR(254) NOT NULL,
        CreatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Registrations_CreatedAt DEFAULT (GETDATE()),
        CONSTRAINT FK_Registrations_Events FOREIGN KEY (EventId) REFERENCES dbo.Events(EventId)
    );

    CREATE UNIQUE INDEX UX_Registrations_Event_Email ON dbo.Registrations (EventId, Email);
    CREATE INDEX IX_Registrations_Event ON dbo.Registrations (EventId, CreatedAt);
END;
GO

IF OBJECT_ID(N'dbo.Attendees', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Attendees
    (
        AttendeeId INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Attendees PRIMARY KEY,
        FullName NVARCHAR(150) NOT NULL,
        Email NVARCHAR(254) NOT NULL,
        PasswordSalt VARCHAR(64) NOT NULL,
        PasswordHash VARCHAR(128) NOT NULL,
        CreatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Attendees_CreatedAt DEFAULT (GETDATE()),
        CONSTRAINT UQ_Attendees_Email UNIQUE (Email)
    );
END;
GO

IF COL_LENGTH(N'dbo.Registrations', N'AttendeeId') IS NULL
BEGIN
    ALTER TABLE dbo.Registrations ADD AttendeeId INT NULL;
END;
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FK_Registrations_Attendees')
BEGIN
    ALTER TABLE dbo.Registrations
        ADD CONSTRAINT FK_Registrations_Attendees
        FOREIGN KEY (AttendeeId) REFERENCES dbo.Attendees(AttendeeId);
END;
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID(N'dbo.Registrations') AND name = N'UX_Registrations_Event_Attendee')
BEGIN
    CREATE UNIQUE INDEX UX_Registrations_Event_Attendee
        ON dbo.Registrations (EventId, AttendeeId)
        WHERE AttendeeId IS NOT NULL;
END;
GO

IF OBJECT_ID(N'dbo.Admins', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Admins
    (
        AdminId INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Admins PRIMARY KEY,
        Username NVARCHAR(100) NOT NULL,
        PasswordSalt VARCHAR(64) NOT NULL,
        PasswordHash VARCHAR(128) NOT NULL,
        CreatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Admins_CreatedAt DEFAULT (GETDATE()),
        CONSTRAINT UQ_Admins_Username UNIQUE (Username)
    );
END;
GO
