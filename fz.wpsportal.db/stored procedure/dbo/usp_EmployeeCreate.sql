CREATE PROCEDURE [dbo].[usp_Employee_Create]
    @EmployerId INT,
    @PersonalNo VARCHAR(50) = NULL,
    @UnifiedNo VARCHAR(50) = NULL,
    @NameEn NVARCHAR(255),
    @NameAr NVARCHAR(255),
    @NationalityCode VARCHAR(10) = NULL,
    @DateOfBirth DATE = NULL,
    @Gender INT = NULL,
    @EmiratesId VARCHAR(20) = NULL,
    @EidExpiry DATE = NULL,
    @PassportNo VARCHAR(50) = NULL,
    @PassportExpiry DATE = NULL,
    @VisaNo VARCHAR(50) = NULL,
    @VisaStatus INT = NULL,
    @VisaExpiry DATE = NULL,
    @LabourCardNo VARCHAR(50) = NULL,
    @LabourCardExpiry DATE = NULL,
    @Designation NVARCHAR(100) = NULL,
    @Department NVARCHAR(100) = NULL,
    @JoiningDate DATE = NULL,
    @ContractType INT = NULL,
    @Mobile VARCHAR(20) = NULL,
    @Salary DECIMAL(12,2) = NULL,
    @BankName NVARCHAR(100) = NULL,
    @IBAN VARCHAR(50) = NULL,
    @RoutingCode VARCHAR(50) = NULL,
    @MohreCode VARCHAR(50) = NULL,
    @IsInsideCountry BIT = 0,
    @IsActive BIT = 0,
    @ActivationDate DATETIME2 = NULL,
    @CreatedBy NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Now DATETIME2(7) = GETUTCDATE();
    DECLARE @NewId INT;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM [dbo].[Employer] WHERE [Id] = @EmployerId)
        BEGIN
            RAISERROR('Employer not found with Id: %d', 16, 1, @EmployerId);
            RETURN 1;
        END

        INSERT INTO [dbo].[Employee] (
            [EmployerId]
           ,[PersonalNo]
           ,[UnifiedNo]
           ,[NameEn]
           ,[NameAr]
           ,[NationalityCode]
           ,[DateOfBirth]
           ,[Gender]
           ,[EmiratesId]
           ,[EidExpiry]
           ,[PassportNo]
           ,[PassportExpiry]
           ,[VisaNo]
           ,[VisaStatus]
           ,[VisaExpiry]
           ,[LabourCardNo]
           ,[LabourCardExpiry]
           ,[Designation]
           ,[Department]
           ,[JoiningDate]
           ,[ContractType]
           ,[Mobile]
           ,[Salary]
           ,[BankName]
           ,[IBAN]
           ,[RoutingCode]
           ,[MohreCode]
           ,[IsInsideCountry]
           ,[IsActive]
           ,[ActivationDate]
           ,[CreatedDate]
           ,[CreatedBy]
        )
        VALUES (
            @EmployerId
           ,@PersonalNo
           ,@UnifiedNo
           ,@NameEn
           ,@NameAr
           ,@NationalityCode
           ,@DateOfBirth
           ,@Gender
           ,@EmiratesId
           ,@EidExpiry
           ,@PassportNo
           ,@PassportExpiry
           ,@VisaNo
           ,@VisaStatus
           ,@VisaExpiry
           ,@LabourCardNo
           ,@LabourCardExpiry
           ,@Designation
           ,@Department
           ,@JoiningDate
           ,@ContractType
           ,@Mobile
           ,@Salary
           ,@BankName
           ,@IBAN
           ,@RoutingCode
           ,@MohreCode
           ,@IsInsideCountry
           ,@IsActive
           ,@ActivationDate
           ,@Now
           ,@CreatedBy
        );

        SET @NewId = SCOPE_IDENTITY();
        SELECT @NewId AS EmployeeId;
        RETURN 0;
    END TRY
    BEGIN CATCH
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        RAISERROR(@ErrorMessage, 16, 1);
        RETURN 1;
    END CATCH
END;
GO