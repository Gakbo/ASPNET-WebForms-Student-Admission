-- Creates the Admissions table used by Admission.aspx and AllAdmissionData.aspx.
-- App_Data\AdmissionDB.mdf already contains it; run this only to rebuild the database by hand.
CREATE TABLE [dbo].[Admissions] (
    [AdmissionID]    INT            NOT NULL PRIMARY KEY,
    [StudentID]      NVARCHAR (20)  NOT NULL,
    [StudentName]    NVARCHAR (100) NOT NULL,
    [DateOfBirth]    DATE           NOT NULL,
    [MobileNumber]   NVARCHAR (15)  NOT NULL,
    [Semester]       NVARCHAR (30)  NOT NULL,
    [AcademicYear]   NVARCHAR (10)  NOT NULL,
    [Nationality]    NVARCHAR (30)  NOT NULL,
    [TranscriptFile] NVARCHAR (260) NULL,
    [Program]        NVARCHAR (10)  NOT NULL,
    [Note]           NVARCHAR (500) NOT NULL
);
GO

-- Demo rows (the same ones that are in App_Data\AdmissionDB.mdf)
INSERT INTO [dbo].[Admissions] VALUES
    (1, N'2011043', N'Test Student', '2003-01-10', N'0501052147',   N'Second Semester', N'2021', N'KSA', N'1_transcript.txt', N'CIT',  N'Test note'),
    (2, N'2011050', N'Sara O''Neil', '2003-01-10', N'966512345678', N'First Semester',  N'2024', N'UAE', NULL,               N'ACCT', N'Second test'),
    (3, N'2011061', N'Omar Hassan',  '2003-01-22', N'0551234567',   N'First Semester',  N'2024', N'KSA', N'3_transcript.txt', N'CIT',  N'Demo admission');
GO
