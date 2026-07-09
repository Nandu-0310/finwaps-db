CREATE TABLE [dbo].[Employee](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[EmployerId] [int] NOT NULL,
	[PersonalNo] [varchar](50) NULL, 
	[UnifiedNo] [varchar](50) NULL,         
	[NameEn] [nvarchar](255) NOT NULL,
	[NameAr] [nvarchar](255) NOT NULL,
	[NationalityCode] [varchar](10) NULL,  
	[DateOfBirth] [date] NULL,
	[Gender] [int] NULL,
	[EmiratesId] [varchar](20) NULL,       
	[EidExpiry] [date] NULL,
	[PassportNo] [varchar](50) NULL,       
	[PassportExpiry] [date] NULL,
	[VisaNo] [varchar](50) NULL,           
	[VisaStatus] [int] NULL,
	[VisaExpiry] [date] NULL,
	[LabourCardNo] [varchar](50) NULL,     
	[LabourCardExpiry] [date] NULL,
	[Designation] [nvarchar](100) NULL,
	[Department] [nvarchar](100) NULL,
	[JoiningDate] [date] NULL,
	[ContractType] [int] NULL,
	[Mobile] [varchar](20) NULL,           
	[Salary] [decimal](12, 2) NULL,
	[BankName] [nvarchar](100) NULL,
	[IBAN] [varchar](50) NULL,             
	[RoutingCode] [varchar](50) NULL,      
	[MohreCode] [varchar](50) NULL,        
	[IsInsideCountry] [bit] NOT NULL,
	[IsActive] [bit] NOT NULL,
	[ActivationDate] [datetime2](7) NULL,
	[CreatedDate] [datetime2](7) NOT NULL,
	[CreatedBy] [nvarchar](100) NOT NULL,
	[UpdatedDate] [datetime2](7) NULL,
	[UpdatedBy] [nvarchar](100) NULL,
    CONSTRAINT [PK_Employee] PRIMARY KEY CLUSTERED ([Id] ASC)
) ON [PRIMARY]
GO

-- Default Constraints
ALTER TABLE [dbo].[Employee] ADD DEFAULT ((0)) FOR [IsInsideCountry]
GO
ALTER TABLE [dbo].[Employee] ADD DEFAULT ((0)) FOR [IsActive]
GO
ALTER TABLE [dbo].[Employee] ADD DEFAULT (getutcdate()) FOR [CreatedDate]
GO

-- Foreign Key Constraint
--ALTER TABLE [dbo].[Employee] WITH CHECK ADD CONSTRAINT [FK_Employee_Employer] 
--FOREIGN KEY([EmployerId]) REFERENCES [dbo].[Employer] ([Id]) ON DELETE CASCADE
--GO
--ALTER TABLE [dbo].[Employee] CHECK CONSTRAINT [FK_Employee_Employer]
--GO

--Non-Clustered Index for the Foreign Key
CREATE NONCLUSTERED INDEX [IX_Employee_EmployerId] 
ON [dbo].[Employee] ([EmployerId] ASC)
GO