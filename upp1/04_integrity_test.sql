-- Test 1: athlete with a sponsor that doesn't exist -> FK error
SELECT
    sponsor_id,
    name
FROM
    sponsors;

INSERT INTO
    athletes (name, birth_date, gender, nationality, sponsor_id)
VALUES
    ('Test Test', '2000-01-01', 'male', 'SWE', 6);

SELECT
    *
FROM
    athletes
WHERE
    name = 'Test Test';

-- Test 2: result for a competition that doesn't exist -> FK error
SELECT
    comp_id,
    name
FROM
    competitions;

INSERT INTO
    results (athlete_id, comp_id, placement, score)
VALUES
    (1, 99, 1, 90.00);

SELECT
    *
FROM
    results
WHERE
    comp_id = 99; -- 0 rows

-- Test 3: UPDATE to a sponsor that doesn't exist -> FK error
SELECT
    name,
    sponsor_id
FROM
    athletes
WHERE
    athlete_id = 3; -- sponsor_id = 2

UPDATE athletes
SET
    sponsor_id = 99
WHERE
    athlete_id = 3;

SELECT
    name,
    sponsor_id
FROM
    athletes
WHERE
    athlete_id = 3; -- still 2

-- Test 4: same athlete twice in one competition -> PK error
SELECT
    *
FROM
    results
WHERE
    athlete_id = 1
    AND comp_id = 1; -- 1 row

INSERT INTO
    results (athlete_id, comp_id, placement, score)
VALUES
    (1, 1, 6, 70.00);

SELECT
    *
FROM
    results
WHERE
    athlete_id = 1
    AND comp_id = 1; -- still 1 row

-- Test 5: negative placement -> CHECK error
INSERT INTO
    results (athlete_id, comp_id, placement, score)
VALUES
    (10, 1, -3, 70.00);

-- Test 6: score over 100 -> CHECK error
INSERT INTO
    results (athlete_id, comp_id, placement, score)
VALUES
    (10, 3, 6, 150.00);

-- Test 7: invalid gender -> CHECK error
INSERT INTO
    athletes (name, birth_date, gender, nationality, sponsor_id)
VALUES
    ('Test Test', '2000-01-01', 'unknown', 'SWE', 1);

-- Test 8: NULL in primary key -> NOT NULL error
INSERT INTO
    results (athlete_id, comp_id, placement, score)
VALUES
    (NULL, 1, 6, 70.00);
