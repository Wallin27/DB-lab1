-- Test 1: ON DELETE SET NULL (athletes.sponsor_id -> sponsors)
-- before
SELECT
    athlete_id,
    name,
    sponsor_id
FROM
    athletes
WHERE
    sponsor_id = 1;

DELETE FROM sponsors
WHERE
    sponsor_id = 1;

-- after
SELECT
    athlete_id,
    name,
    sponsor_id
FROM
    athletes
WHERE
    athlete_id IN (1, 2, 7);

-- Test 2: ON DELETE CASCADE (results.athlete_id -> athletes)
-- before
SELECT
    *
FROM
    results
WHERE
    athlete_id = 1;

DELETE FROM athletes
WHERE
    athlete_id = 1;

-- after
SELECT
    *
FROM
    results
WHERE
    athlete_id = 1;
