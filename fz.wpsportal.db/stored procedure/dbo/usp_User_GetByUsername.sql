GO
-- ============================================================================
-- Author:          [Nandagopan]
-- Create date:     [2026-07-12]
-- Description:     Get user details by username
--
-- Update History:
-- Date         Updated By          Reason for Update
-- ----------   ----------------    -------------------------------------------
-- 2026-07-12   [Nandagopan]              [Get user details by username ]
-- ============================================================================

CREATE PROCEDURE dbo.usp_User_GetByUsername
    @Username NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        Id, Username, PasswordHash, FullName,
        Email, Role, IsActive, CreatedAt, LastLoginAt
    FROM dbo.Users
    WHERE Username = @Username;
END;
GO
