-- Seed data for dbo.Emirates
--This script will:
-- Insert the missing seed Data
-- Delete non-existing seed Data

PRINT 'Seeding data for dbo.Emirates'
GO
DECLARE @Emirates TABLE (
	EmirateId INT PRIMARY KEY
   ,EmirateName NVARCHAR(20) 
);

INSERT INTO @Emirates (EmirateId, EmirateName) VALUES
(1, 'ABU DHABI'),
(2, 'DUBAI'),
(3, 'SHARJAH'),
(4, 'AJMAN'),
(5, 'FUJAIRAH'),
(6, 'RAS AL KHAIMAH'),
(7, 'UMM AL QUWAIN');

--Start by removing any records that are no longer supported
DELETE dbo.[Emirates]
	FROM dbo.[Emirates] source 
	WHERE NOT EXISTS (
		SELECT 1 
		FROM @Emirates sd 
		WHERE sd.EmirateId = source.EmirateId
	);

-- Next, update any existing records that may have changed

UPDATE source
SET 
	source.EmirateName = target.EmirateName
FROM dbo.[Emirates] AS source
INNER JOIN @Emirates AS target 
	ON target.EmirateId = source.EmirateId
WHERE 
	source.EmirateName <> target.EmirateName;

--last , insert any new records that are not already in the table
INSERT INTO dbo.[Emirates] (
	EmirateId
   ,EmirateName)
SELECT 
	sd.EmirateId
   ,sd.EmirateName
FROM @Emirates AS sd
WHERE NOT EXISTS (
	SELECT 1 
	FROM dbo.[Emirates] AS source
	WHERE source.EmirateId = sd.EmirateId
);