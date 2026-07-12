GO
-- ============================================================================
-- Author:          [Nandagopan]
-- Create date:     [2026-07-12]
-- Description:     Create user 
--
-- Update History:
-- Date         Updated By          Change Description
-- ----------   ----------------    -------------------------------------------
-- 2026-07-12   [Nandagopan]        [ Create user ]
-- ============================================================================

CREATE PROCEDURE [dbo].[usp_User_Create]
    @Id           INT,
    @Username     NVARCHAR(50),
    @PasswordHash NVARCHAR(256),
    @FullName     NVARCHAR(150),
    @Email        NVARCHAR(150),
    @Role         NVARCHAR(30)
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO [dbo].[Users] (Id, Username, PasswordHash, FullName, Email, Role)
    VALUES (@Id, @Username, @PasswordHash, @FullName, @Email, @Role);
END;