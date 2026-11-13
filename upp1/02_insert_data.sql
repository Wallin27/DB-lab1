INSERT INTO
    sponsors (name)
VALUES
    ('Red Bull'),
    ('Salomon'),
    ('Völkl'),
    ('The North Face'),
    ('Peak Performance');

INSERT INTO
    competitions (name, location, comp_date)
VALUES
    (
        'FWT Baqueira Beret',
        'Baqueira, Spain',
        '2026-01-20'
    ),
    (
        'FWT Ordino Arcalís',
        'Ordino, Andorra',
        '2026-02-02'
    ),
    (
        'FWT Kicking Horse',
        'Golden, Canada',
        '2026-02-14'
    ),
    (
        'FWT Fieberbrunn',
        'Fieberbrunn, Austria',
        '2026-03-10'
    ),
    (
        'Xtreme Verbier',
        'Verbier, Switzerland',
        '2026-03-28'
    );

INSERT INTO
    athletes (name, birth_date, gender, nationality, sponsor_id)
VALUES
    ('Léa Dubois', '1998-04-12', 'female', 'FRA', 1),
    ('Sindre Ødegård', '1996-09-03', 'male', 'NOR', 1),
    ('Elin Sjöström', '2000-01-25', 'female', 'SWE', 2),
    ('Jakob Müller', '1995-06-30', 'male', 'AUT', 3),
    ('Pau Vilaró', '1999-11-08', 'male', 'ESP', 2),
    ('Hanna Kowalczyk', '1997-02-14', 'female', 'POL', 4),
    ('Liam O''Connor', '2001-07-19', 'male', 'CAN', 1),
    ('Chloé Renaud', '1994-12-02', 'female', 'SUI', 3),
    ('Takumi Satō', '1998-05-21', 'male', 'JPN', NULL),
    ('Freja Næss', '2002-03-11', 'female', 'NOR', NULL);

INSERT INTO
    results (athlete_id, comp_id, placement, score)
VALUES
    -- Competition 1: Baqueira Beret
    (1, 1, 1, 91.50),
    (4, 1, 2, 88.25),
    (3, 1, 3, 85.00),
    (7, 1, 4, 79.75),
    (9, 1, 5, 72.00),
    -- Competition 2: Ordino Arcalís
    (2, 2, 1, 93.00),
    (1, 2, 2, 89.50),
    (6, 2, 3, 84.25),
    (5, 2, 4, 80.00),
    (10, 2, 5, 68.50),
    -- Competition 3: Kicking Horse
    (7, 3, 1, 90.25),
    (8, 3, 2, 87.75),
    (2, 3, 3, 86.00),
    (3, 3, 4, 81.50),
    (4, 3, 5, 77.00),
    -- Competition 4: Fieberbrunn
    (1, 4, 1, 94.75),
    (5, 4, 2, 88.00),
    (9, 4, 3, 83.50),
    (6, 4, 4, 79.00),
    (8, 4, 5, 74.25);
