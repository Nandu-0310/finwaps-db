CREATE PROCEDURE [dbo].[usp_Employee_GetAll]
    @SearchText     NVARCHAR(100)       = NULL,
    @PageNumber     INT                 = 1,
    @PageSize       INT                 = 10,
    @SortBy         NVARCHAR(20)        = N'CreatedDate',
    @SortDirection  NVARCHAR(4)         = N'DESC',
    @CompanyIds     [dbo].[DataList]    READONLY,
    @Status         NVARCHAR(20)        = NULL,
    @StartDate      DATE                = NULL,
    @EndDate        DATE                = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF @PageNumber < 1  SET @PageNumber = 1;
        IF @PageSize < 1    SET @PageSize = 10;
        IF @PageSize > 1000 SET @PageSize = 1000;

        IF @SortBy NOT IN (N'CreatedDate', N'UpdatedDate', N'CreatedBy', N'UpdatedBy')
            SET @SortBy = N'CreatedDate';
        IF UPPER(@SortDirection) NOT IN (N'ASC', N'DESC')
            SET @SortDirection = N'DESC';

        SET @SearchText = NULLIF(LTRIM(RTRIM(@SearchText)), N'');
        SET @Status     = NULLIF(LTRIM(RTRIM(@Status)), N'');

        DECLARE @TotalCount INT;

        SELECT @TotalCount = COUNT(1)
        FROM [dbo].[Employee] AS e
        WHERE
            (
                @SearchText IS NULL
                OR e.[NameEn]     LIKE N'%' + @SearchText + N'%'
                OR e.[NameAr]     LIKE N'%' + @SearchText + N'%'
                OR e.[EmiratesId] LIKE N'%' + @SearchText + N'%'
            )
            AND (@Status    IS NULL OR e.[VisaStatus]  = @Status)
            AND (@StartDate IS NULL OR e.[JoiningDate] >= @StartDate)
            AND (@EndDate   IS NULL OR e.[JoiningDate] <= @EndDate)
            AND (
                NOT EXISTS (SELECT 1 FROM @CompanyIds)
                OR e.[EmployerId] IN (SELECT Value FROM @CompanyIds)
            );

        SELECT @TotalCount AS TotalCount;

        SELECT
            e.[Id],               e.[EmployerId],        e.[PersonalNo],        e.[UnifiedNo],
            e.[NameEn],           e.[NameAr],      e.[NationalityCode],
            e.[DateOfBirth],      e.[Gender],            e.[EmiratesId],        e.[EidExpiry],
            e.[PassportNo],       e.[PassportExpiry],    e.[VisaNo],            e.[VisaStatus],
            e.[VisaExpiry],       e.[LabourCardNo],      e.[LabourCardExpiry],
            e.[Designation],      e.[Department],        e.[JoiningDate],       e.[ContractType],
            e.[Mobile],           e.[Salary],            e.[BankName],          e.[IBAN],              e.[RoutingCode],
            e.[MohreCode],        e.[IsInsideCountry],   e.[IsActive],          e.[ActivationDate],
            e.[CreatedDate],      e.[CreatedBy],         e.[UpdatedDate],       e.[UpdatedBy]
        FROM [dbo].[Employee] AS e
        WHERE
            (
                @SearchText IS NULL
                OR e.[NameEn]     LIKE N'%' + @SearchText + N'%'
                OR e.[NameAr]     LIKE N'%' + @SearchText + N'%'
                OR e.[EmiratesId] LIKE N'%' + @SearchText + N'%'
            )
            AND (@Status    IS NULL OR e.[VisaStatus]  = @Status)
            AND (@StartDate IS NULL OR e.[JoiningDate] >= @StartDate)
            AND (@EndDate   IS NULL OR e.[JoiningDate] <= @EndDate)
            AND (
                NOT EXISTS (SELECT 1 FROM @CompanyIds)
                OR e.[EmployerId] IN (SELECT Value FROM @CompanyIds)
            )
        ORDER BY
            CASE WHEN @SortBy = N'CreatedDate' AND @SortDirection = N'ASC'  THEN e.[CreatedDate] END ASC,
            CASE WHEN @SortBy = N'CreatedDate' AND @SortDirection = N'DESC' THEN e.[CreatedDate] END DESC,
            CASE WHEN @SortBy = N'UpdatedDate' AND @SortDirection = N'ASC'  THEN e.[UpdatedDate] END ASC,
            CASE WHEN @SortBy = N'UpdatedDate' AND @SortDirection = N'DESC' THEN e.[UpdatedDate] END DESC,
            CASE WHEN @SortBy = N'CreatedBy'   AND @SortDirection = N'ASC'  THEN e.[CreatedBy]   END ASC,
            CASE WHEN @SortBy = N'CreatedBy'   AND @SortDirection = N'DESC' THEN e.[CreatedBy]   END DESC,
            CASE WHEN @SortBy = N'UpdatedBy'   AND @SortDirection = N'ASC'  THEN e.[UpdatedBy]   END ASC,
            CASE WHEN @SortBy = N'UpdatedBy'   AND @SortDirection = N'DESC' THEN e.[UpdatedBy]   END DESC,
            e.[Id] DESC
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