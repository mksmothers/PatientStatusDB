-- 1. Delete all patients
DELETE FROM patient;
GO

-- Reset patient identity seed
DBCC CHECKIDENT ('patient', RESEED, 0);
GO

-- 2. Delete all statuses
DELETE FROM status;
GO

-- Reset status identity seed
DBCC CHECKIDENT ('status', RESEED, 0);
GO

-- 3. Insert status values
INSERT INTO status (status)
VALUES
    ('backlog'),
    ('screening'),
    ('scheduled'),
    ('started_treatment');

-- 4. Insert 12 MLB players into patient
INSERT INTO patient (LastName, FirstName, StatusId)
VALUES
    ('Judge', 'Aaron', 1),
    ('Ohtani', 'Shohei', 2),
    ('Olson', 'Matt', 3),
    ('Alonso', 'Pete', 4),
    ('Tatis Jr.', 'Fernando', 1),
    ('Acuña Jr.', 'Ronald', 2),
    ('Soto', 'Juan', 3),
    ('Alvarez', 'Yordan', 4),
    ('Trout', 'Mike', 1),
    ('Betts', 'Mookie', 2),
    ('Seager', 'Corey', 3),
    ('Devers', 'Rafael', 4);
GO