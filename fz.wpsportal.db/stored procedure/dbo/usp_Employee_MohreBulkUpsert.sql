GO
-- ===============================================================================
-- Author:          [Nandagopan]
-- Create date:     [2026-07-12]
-- Description:     Bulk upserts employee records from MOHRE using standard 
--                  UPDATE and INSERT statements. Handles existing record 
--                  updates and new employee insertions.
--
-- Update History:
-- Date         Updated By          Change Description
-- ----------   ----------------    ----------------------------------------------
-- 2026-07-12   [Nandagopan]        [Initial commit usp_Employee_MohreBulkUpsert]
-- ===============================================================================

CREATE PROCEDURE [dbo].[usp_Employee_MohreBulkUpsert]
    @EmployerId     INT,
    @CreatedBy     NVARCHAR(100),
    @CreatedAt     DATETIME2,
    @Employee      dbo.MohreEmployeeImportType READONLY
AS

BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRANSACTION;

    UPDATE target
    SET 
        target.NameEn           = source.EmployeeName,
        target.NameAr           = ISNULL(source.EmployeeNameAr, target.NameAr),
        target.PassportNo       = source.PassportNo,
        target.EmiratesId       = ISNULL(source.EmiratesId, target.EmiratesId),
        target.LabourCardNo     = CAST(source.CardNumber AS NVARCHAR(30)),
        target.UnifiedNo        = ISNULL(source.UnifiedNumber, target.UnifiedNo),
        target.Salary           = source.TotalSalary,
        target.IsActive         = source.IsActive,
        target.MohreCode        = source.PersonCode,
        target.UpdatedBy        = @CreatedBy,
        target.UpdatedDate      = @CreatedAt
    FROM dbo.Employee target
    INNER JOIN @Employee source 
        ON target.EmployerId = source.EmployerId
       AND target.PersonalNo = source.PersonCode;


    INSERT INTO dbo.Employee
    (
        EmployerId
       ,PersonalNo
       ,UnifiedNo
       ,NameEn
       ,NameAr
       ,NationalityCode
       ,DateOfBirth
       ,Gender
       ,EmiratesId
       ,EidExpiry
       ,PassportNo
       ,PassportExpiry
       ,VisaNo
       ,VisaStatus
       ,VisaExpiry
       ,LabourCardNo
       ,LabourCardExpiry
       ,Designation
       ,Department
       ,JoiningDate
       ,ContractType
       ,Mobile
       ,Salary
       ,BankName
       ,IBAN
       ,RoutingCode
       ,MohreCode
       ,IsInsideCountry
       ,IsActive
       ,ActivationDate
       ,CreatedDate
       ,CreatedBy
       ,UpdatedDate
       ,UpdatedBy
    )
    SELECT 
        source.EmployerId, 
        source.PersonCode,
        source.UnifiedNumber,
        source.EmployeeName, 
        source.EmployeeNameAr,
        N'',                            
        '1900-01-01',                  
        0,
        ISNULL(source.EmiratesId, N''), 
        '9999-12-31',                   
        source.PassportNo, 
        '9999-12-31',                   
        N'', 1, '9999-12-31',          
        CAST(source.CardNumber AS NVARCHAR(30)), 
        '9999-12-31',                  
        N'', N'', 
        ISNULL(source.StatusDated, @CreatedAt),
        1,  
        N'',                            
        source.TotalSalary,
        N'', N'', N'',
        source.PersonCode,
        1,
        source.IsActive,
        source.StatusDated,
        @CreatedAt,
        @CreatedBy,
        @CreatedAt,
        @CreatedBy
    FROM @Employee source
    WHERE NOT EXISTS (
        SELECT 1 
        FROM dbo.Employee target
        WHERE target.EmployerId = source.EmployerId
          AND target.PersonalNo = source.PersonCode
    );

    COMMIT TRANSACTION;

    SELECT 
        SUM(CASE WHEN CreatedDate = @CreatedAt THEN 1 ELSE 0 END)          AS Inserted,
        SUM(CASE WHEN UpdatedDate = @CreatedAt 
                  AND ISNULL(CreatedDate, '1900-01-01') <> @CreatedAt 
                 THEN 1 ELSE 0 END)                                         AS Updated
    FROM dbo.Employee
    WHERE EmployerId = @EmployerId;

END;
GO