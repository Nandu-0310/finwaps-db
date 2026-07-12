-- IF TYPE_ID(N'dbo.MohreEmployeeImportType') IS NOT NULL
--    DROP TYPE dbo.MohreEmployeeImportType;
GO

CREATE TYPE [dbo].[MohreEmployeeImportType] AS TABLE
(
    EmployerId      INT    NOT NULL,
    PersonCode      NVARCHAR(30)        NOT NULL,   -- PersonCode - PersonalNo
    EmployeeName    NVARCHAR(200)       NOT NULL,   -- employeeName - NameEn
    EmployeeNameAr  NVARCHAR(200)       NULL,       -- employeeNameAr - NameAr
    PassportNo      NVARCHAR(20)        NOT NULL,   -- passportNumber
    EmiratesId      NVARCHAR(20)        NULL,       -- employeeEmiratesID 
    CardNumber      BIGINT              NOT NULL,   -- cardNumber - LabourCardNo
    TotalSalary     DECIMAL(18,2)       NOT NULL,   -- totalSalary - Salary
    IsActive        BIT                 NOT NULL,
    StatusDated     DATETIME2           NULL,       -- statusDated - ActivationDate
    UnifiedNumber   NVARCHAR(30)        NULL        -- unifiedNumber - UnifiedNo
);
GO