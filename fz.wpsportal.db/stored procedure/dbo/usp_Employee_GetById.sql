CREATE PROCEDURE [dbo].[usp_Employee_GetById]
    @Id INT
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        SELECT
            e.[Id], e.[EmployerId], emp.[NameEn] AS EmployerNameEn,
            e.[PersonalNo], e.[UnifiedNo], e.[NameEn], e.[NameAr],e.[NationalityCode], e.[DateOfBirth], e.[Gender],
            e.[EmiratesId], e.[EidExpiry], e.[PassportNo], e.[PassportExpiry],
            e.[VisaNo], e.[VisaStatus], e.[VisaExpiry], e.[LabourCardNo], e.[LabourCardExpiry],
            e.[Designation], e.[Department], e.[JoiningDate], e.[ContractType],
            e.[Mobile], e.[Salary], e.[BankName], e.[IBAN], e.[RoutingCode], e.[MohreCode],
            e.[IsInsideCountry], e.[IsActive], e.[ActivationDate],
            e.[CreatedDate], e.[CreatedBy], e.[UpdatedDate], e.[UpdatedBy]
        FROM [dbo].[Employee] e
        INNER JOIN [dbo].[Employer] emp ON e.[EmployerId] = emp.[Id]
        WHERE e.[Id] = @Id;
        RETURN 0;
    END TRY
    BEGIN CATCH
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        RAISERROR(@ErrorMessage, 16, 1);
        RETURN 1;
    END CATCH
END;
GO