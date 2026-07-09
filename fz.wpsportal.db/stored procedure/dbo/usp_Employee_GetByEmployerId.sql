CREATE PROCEDURE [dbo].[usp_Employee_GetByEmployer]
    @EmployerId INT,
    @PageNumber INT = 1,
    @PageSize INT = 10,
    @TotalRecords INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF @PageNumber < 1 SET @PageNumber = 1;
        IF @PageSize < 1 SET @PageSize = 10;
        IF @PageSize > 1000 SET @PageSize = 1000;

        SELECT @TotalRecords = COUNT(*)
        FROM [dbo].[Employee]
        WHERE [EmployerId] = @EmployerId;

        SELECT
            e.[Id], e.[EmployerId], e.[PersonalNo], e.[UnifiedNo],
            e.[NameEn], e.[NameAr], e.[NationalityCode],
            e.[DateOfBirth], e.[Gender], e.[EmiratesId], e.[EidExpiry],
            e.[PassportNo], e.[PassportExpiry], e.[VisaNo], e.[VisaStatus],
            e.[VisaExpiry], e.[LabourCardNo], e.[LabourCardExpiry],
            e.[Designation], e.[Department], e.[JoiningDate], e.[ContractType],
            e.[Mobile], e.[Salary], e.[BankName], e.[IBAN], e.[RoutingCode],
            e.[MohreCode], e.[IsInsideCountry], e.[IsActive], e.[ActivationDate],
            e.[CreatedDate], e.[CreatedBy], e.[UpdatedDate], e.[UpdatedBy]
        FROM [dbo].[Employee] e
        WHERE e.[EmployerId] = @EmployerId
        ORDER BY e.[Id]
        OFFSET (@PageNumber - 1) * @PageSize ROWS
        FETCH NEXT @PageSize ROWS ONLY;

        RETURN 0;
    END TRY
    BEGIN CATCH
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        RAISERROR(@ErrorMessage, 16, 1);
        RETURN 1;
    END CATCH
END;
GO