DROP TABLE IF EXISTS results;

DROP TABLE IF EXISTS athletes;

DROP TABLE IF EXISTS competitions;

DROP TABLE IF EXISTS sponsors;

CREATE TABLE sponsors (
	sponsor_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	name VARCHAR(100) NOT NULL
);

CREATE TABLE competitions (
	comp_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	location VARCHAR(100) NOT NULL,
	comp_date DATE
);

CREATE TABLE athletes (
	athlete_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	birth_date DATE,
	gender VARCHAR(10),
	nationality CHAR(3),
	sponsor_id INT,
	FOREIGN KEY (sponsor_id) REFERENCES sponsors (sponsor_id) ON DELETE SET NULL,
	CHECK (gender IN ('male', 'female', 'other'))
);

CREATE TABLE results (
	athlete_id INT,
	comp_id INT,
	placement INT NOT NULL,
	score NUMERIC(5, 2) NOT NULL,
	PRIMARY KEY (athlete_id, comp_id),
	FOREIGN KEY (athlete_id) REFERENCES athletes (athlete_id) ON DELETE CASCADE,
	FOREIGN KEY (comp_id) REFERENCES competitions (comp_id) ON DELETE CASCADE,
	CHECK (placement > 0),
	CHECK (score BETWEEN 0 AND 100)
);