GO
-- ============================================================================
-- Author:          [Nandagopan]
-- Create date:     [2026-07-12]
-- Description:     Update the last login timestamp for a user in the Users table based on their unique identifier.
--
-- Update History:
-- Date         Updated By          Change Description
-- ----------   ----------------    -------------------------------------------
-- 2026-07-12   [Nandagopan]        [Update the last login of a user]
-- ============================================================================

CREATE PROCEDURE [dbo].[usp_User_UpdateLastLogin]
    @UserId      INT,
    @LastLoginAt DATETIME2
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE [dbo].[Users]
    SET LastLoginAt = @LastLoginAt
    WHERE Id = @UserId;
END;
GO
