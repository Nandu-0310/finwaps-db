CREATE TABLE [dbo].[Users]
(
    Id            INT  IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Username      NVARCHAR(50)        NOT NULL,
    PasswordHash  NVARCHAR(256)       NOT NULL, 
    FullName      NVARCHAR(150)       NOT NULL,
    Email         NVARCHAR(150)       NOT NULL,
    Role          NVARCHAR(30)        NOT NULL,
    IsActive      BIT                 NOT NULL DEFAULT 1,
    CreatedAt     DATETIME2           NOT NULL DEFAULT GETUTCDATE(),
    LastLoginAt   DATETIME2           NULL,

    CONSTRAINT UQ_Users_Username UNIQUE (Username),
    CONSTRAINT UQ_Users_Email    UNIQUE (Email),
    CONSTRAINT CK_Users_Role     CHECK  (Role IN ('XAdmin', 'Admin', 'User'))
);
GO

CREATE INDEX IX_Users_Username ON dbo.Users (Username) WHERE IsActive = 1;
GO
