-- SELECT demonstration
SELECT
    *
FROM
    athletes;

SELECT
    name,
    nationality,
    gender
FROM
    athletes
WHERE
    gender = 'female';

SELECT
    name,
    nationality,
    gender
FROM
    athletes
WHERE
    gender = 'female'
ORDER BY
    name;

-- INSERT demonstration
SELECT
    *
FROM
    results
WHERE
    comp_id = 5;

INSERT INTO
    results (athlete_id, comp_id, placement, score)
VALUES
    (2, 5, 1, 95.25), -- Sindre Ødegård
    (1, 5, 2, 92.00), -- Léa Dubois
    (7, 5, 3, 88.50), -- Liam O'Connor
    (5, 5, 4, 84.75), -- Pau Vilaró
    (8, 5, 5, 80.00); -- Chloé Renaud

SELECT
    *
FROM
    results
WHERE
    comp_id = 5;

-- UPDATE demonstration
SELECT
    *
FROM
    results
WHERE
    athlete_id = 1
    AND comp_id = 5;

UPDATE results
SET
    score = 93.00
WHERE
    athlete_id = 1
    AND comp_id = 5;

SELECT
    *
FROM
    results
WHERE
    athlete_id = 1
    AND comp_id = 5;

-- DELETE demonstration
SELECT
    name,
    sponsor_id
FROM
    athletes
WHERE
    athlete_id = 8;

DELETE FROM results
WHERE
    athlete_id = 8
    AND comp_id = 5;

SELECT
    name,
    sponsor_id
FROM
    athletes
WHERE
    athlete_id = 8;
