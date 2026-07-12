-- Seed data for dbo.Users
--This script will:
-- Seed one admin user for initial setup
-- Password: Admin@123  (BCrypt hash — change immediately after first login)
-- Generate fresh hash: BCrypt.Net.BCrypt.HashPassword("Admin@123", workFactor: 12)

INSERT INTO dbo.Users (Username, PasswordHash, FullName, Email, Role)
VALUES (
    'admin',
    '$2a$12$WObeh5/EpCszmcBO2QrWee03DvKAfx2DKIRsuGiuof7fa51UOB/EC',  -- Admin@123
    'System Administrator',
    'admin@finwaps.ae',
    'Admin'
);
GO