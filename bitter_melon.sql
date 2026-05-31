-- Table of contents:
-- 1. CREATE DATABASE AND TABLES (line 10 - line 220)
-- 2. POPULATE THE TABLES (line 205 - line 6105)
-- 3. VIEWS (line 6110 - line 6320)
-- 4. QUERIES (line 6325 - line 6418)
-- 5. PROCEDURES (line 6425 - 6603)


-- ##########################################################
-- 1. Create the database BitterMelon
-- ##########################################################

DROP DATABASE IF EXISTS BitterMelon;

CREATE DATABASE IF NOT EXISTS BitterMelon;

USE BitterMelon;


CREATE TABLE  features (
	feature_id int NOT NULL AUTO_INCREMENT,
	title varchar(255) NOT NULL,
    year int NOT NULL,
    type varchar(255) NOT NULL,
    PRIMARY KEY (feature_id)
);

CREATE TABLE  feature_work (
	job_id int NOT NULL AUTO_INCREMENT,
	feature_id int NOT NULL,
	person varchar(255) NOT NULL,
	job varchar(255) NOT NULL,
	gender varchar(12) NOT NULL,
	ethnicity varchar(24) NOT NULL,
	PRIMARY KEY (job_id),
	FOREIGN KEY (feature_id) REFERENCES features(feature_id) ON DELETE CASCADE
);


CREATE TABLE feature_role (
	role_id int NOT NULL AUTO_INCREMENT,
	feature_id int NOT NULL,
	person varchar(255) NOT NULL,
	role varchar(255) NOT NULL,
	gender varchar(12) NOT NULL,
	ethnicity varchar(24) NOT NULL,
	PRIMARY KEY (role_id),
	FOREIGN KEY (feature_id) REFERENCES features(feature_id) ON DELETE CASCADE
);


CREATE TABLE role_type (
	role_id int NOT NULL,
	role_type varchar(255) NOT NULL,
	PRIMARY KEY (role_id, role_type),
	FOREIGN KEY (role_id) REFERENCES feature_role(role_id) ON DELETE CASCADE
);


CREATE TABLE franchises (
	franchise_id int NOT NULL AUTO_INCREMENT,
	name varchar(255) NOT NULL,
	studio varchar(255) NOT NULL,
	PRIMARY KEY (franchise_id)
);


CREATE TABLE  franchise_features (
	feature_id int NOT NULL,
	franchise_id int NOT NULL,
	franchise_number int NOT NULL,
	PRIMARY KEY (feature_id, franchise_id),
	FOREIGN KEY (feature_id) REFERENCES features(feature_id) ON DELETE CASCADE,
	FOREIGN KEY (franchise_id) REFERENCES franchises(franchise_id) ON DELETE CASCADE
);


CREATE TABLE currencies (
	currency_id int NOT NULL AUTO_INCREMENT,
	currency_name varchar(255) NOT NULL,
	currency_symbol varchar(255) NOT NULL,
	PRIMARY KEY (currency_id)
);


CREATE TABLE budget (
	feature_id int NOT NULL,
	currency_id int NOT NULL,
	amount int NOT NULL,
	PRIMARY KEY (feature_id, currency_id), -- added currency_id to PRIMARY KEY normalize
    -- Problem was: primary key allows only one currency per feature).
	FOREIGN KEY (feature_id) REFERENCES features(feature_id) ON DELETE CASCADE,
	FOREIGN KEY (currency_id) REFERENCES currencies(currency_id) ON DELETE CASCADE
);


CREATE TABLE domestic_gross (
	feature_id int NOT NULL,
	currency_id int NOT NULL,
	amount int NOT NULL,
	PRIMARY KEY (feature_id, currency_id),-- added currency_id to PRIMARY KEY normalize
    -- Problem was: primary key allows only one currency per feature).
	FOREIGN KEY (feature_id) REFERENCES features(feature_id) ON DELETE CASCADE,
	FOREIGN KEY (currency_id) REFERENCES currencies(currency_id) ON DELETE CASCADE
);


CREATE TABLE international_gross (
	feature_id int NOT NULL,
	currency_id int NOT NULL,
	amount int NOT NULL,
	PRIMARY KEY (feature_id, currency_id),-- added currency_id to PRIMARY KEY normalize
    -- Problem was: primary key allows only one currency per feature).
	FOREIGN KEY (feature_id) REFERENCES features(feature_id) ON DELETE CASCADE,
	FOREIGN KEY (currency_id) REFERENCES currencies(currency_id) ON DELETE CASCADE
);

CREATE TABLE genres (
  feature_id int NOT NULL,
  comedy int default 0,
  romance int default 0,
  action int default 0,
  fantasy int default 0,
  horror int default 0,
  mystery int default 0,
  science_fiction int default 0,
  historical int default 0,
  espionage int default 0,
  crime int default 0,
  drama int default 0,
  youth int default 0,
  biography int default 0,
  political int default 0,
  PRIMARY KEY (feature_id),
  FOREIGN KEY (feature_id) REFERENCES features(feature_id) ON DELETE CASCADE
 );
 
 CREATE TABLE outlets (
	outlet_id int NOT NULL AUTO_INCREMENT,
	name varchar(255) UNIQUE NOT NULL,
	description text NOT NULL,
	PRIMARY KEY (outlet_id)
);

CREATE TABLE critic_authors (
	critic_author_id int NOT NULL AUTO_INCREMENT,
	name varchar(255) NOT NULL,
	classification enum('Top', 'Other') NOT NULL,
	outlet_id int NOT NULL,
	joined_date date NOT NULL,
	PRIMARY KEY (critic_author_id),
	FOREIGN KEY (outlet_id) REFERENCES outlets(outlet_id) ON DELETE CASCADE
);


CREATE TABLE critic_reviews (
	feature_id int NOT NULL,
	critic_author_id int NOT NULL,
	critic_review_text text NOT NULL,
	is_positive boolean NOT NULL,
	original_score VARCHAR(5) NULL,
	critic_date date NOT NULL,
	url varchar(255) NOT NULL,
  	PRIMARY KEY (critic_author_id, feature_id),
	FOREIGN KEY (feature_id) REFERENCES features(feature_id) ON DELETE CASCADE,
	FOREIGN KEY (critic_author_id) REFERENCES critic_authors(critic_author_id) ON DELETE CASCADE
);

Create TABLE users (
	user_id int NOT NULL AUTO_INCREMENT,
	name varchar(255) NOT NULL,
	registration_date date NOT NULL,
	PRIMARY KEY (user_id)
);

CREATE TABLE user_reviews (
	feature_id int NOT NULL,
	user_id int NOT NULL,
	review_text TEXT NOT NULL,
	score decimal(2,1) NOT NULL,
	review_date date NOT NULL,
    is_verified boolean NOT NULL,
  	PRIMARY KEY (user_id, feature_id),
	FOREIGN KEY (feature_id) REFERENCES features(feature_id) ON DELETE CASCADE,
	FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE feature_releases (
	feature_id int NOT NULL,
	release_date date NOT NULL,
	is_limited_release boolean NOT NULL,
	is_streaming_release boolean NOT NULL,
	PRIMARY KEY (feature_id),
	FOREIGN KEY (feature_id) REFERENCES features(feature_id) ON DELETE CASCADE
);

CREATE TABLE platforms (
    platform_id int NOT NULL AUTO_INCREMENT,
    platform_name varchar(255) NOT NULL UNIQUE,
	PRIMARY KEY (platform_id)
);

CREATE TABLE feature_platforms (
    feature_id int NOT NULL,
    platform_id int NOT NULL,
    PRIMARY KEY (feature_id, platform_id),
    FOREIGN KEY (feature_id) REFERENCES features(feature_id) ON DELETE CASCADE,
	FOREIGN KEY (platform_id) REFERENCES platforms(platform_id) ON DELETE CASCADE
);





-- ##########################################################
-- 2. Populate the database with data
-- ##########################################################

# Really long to accommodate the same review thresholds as Rotten Tomatoas, skip to around line 6100

-- features
INSERT INTO features(title, year, type) values ("Dr. No", 1962, "movie");
INSERT INTO features(title, year, type) values ("From Russia with Love", 1963, "movie");
INSERT INTO features(title, year, type) values ("Goldfinger", 1964, "movie");
INSERT INTO features(title, year, type) values ("Thunderball", 1965, "movie");
INSERT INTO features(title, year, type) values ("You Only Live Twice", 1967, "movie");
INSERT INTO features(title, year, type) values ("On Her Majesty's Secret Service", 1969, "movie");
INSERT INTO features(title, year, type) values ("Diamonds Are Forever", 1971, "movie");
INSERT INTO features(title, year, type) values ("Live and Let Die", 1973, "movie");
INSERT INTO features(title, year, type) values ("The Man with the Golden Gun", 1974, "movie");
INSERT INTO features(title, year, type) values ("The Spy Who Loved Me", 1977, "movie");
INSERT INTO features(title, year, type) values ("Moonraker", 1979, "movie");
INSERT INTO features(title, year, type) values ("For Your Eyes Only", 1981, "movie");
INSERT INTO features(title, year, type) values ("Octopussy", 1983, "movie");
INSERT INTO features(title, year, type) values ("A View to a Kill", 1985, "movie");
INSERT INTO features(title, year, type) values ("The Living Daylights", 1987, "movie");
INSERT INTO features(title, year, type) values ("Licence to Kill", 1989, "movie");
INSERT INTO features(title, year, type) values ("GoldenEye", 1995, "movie");
INSERT INTO features(title, year, type) values ("Tomorrow Never Dies", 1997, "movie");
INSERT INTO features(title, year, type) values ("The World Is Not Enough", 1999, "movie");
INSERT INTO features(title, year, type) values ("Die Another Day", 2002, "movie");
INSERT INTO features(title, year, type) values ("Casino Royale", 2006, "movie");
INSERT INTO features(title, year, type) values ("Quantum of Solace", 2008, "movie");
INSERT INTO features(title, year, type) values ("Skyfall", 2012, "movie");
INSERT INTO features(title, year, type) values ("Spectre", 2015, "movie");
INSERT INTO features(title, year, type) values ("No Time to Die", 2021, "movie");

INSERT INTO features(title, year, type) values ("Sherlock", 2010, "TV show");
INSERT INTO features(title, year, type) values ("Sherlock Holmes", 2009, "movie");
INSERT INTO features(title, year, type) values ("Enola Holmes", 2020, "movie");
INSERT INTO features(title, year, type) values ("Sherlock Gnomes", 2018, "movie");
INSERT INTO features(title, year, type) values ("Mr. Holmes", 2018, "movie");
INSERT INTO features(title, year, type) values ("Man of Steel", 2013, "movie");
INSERT INTO features(title, year, type) values ("Iron Man", 2008, "movie");

INSERT INTO features(title, year, type) values ("The Adventures of Robin Hood", 1938, "movie");
INSERT INTO features(title, year, type) values ("Robin Hood", 2010, "movie");
INSERT INTO features(title, year, type) values ("Robin Hood: Prince of Thieves", 1991, "movie");
INSERT INTO features(title, year, type) values ("Robin and Marian", 1976, "movie");
INSERT INTO features(title, year, type) values ("Doctor Strange", 2016, "movie");
INSERT INTO features(title, year, type) values ("Superman Returns", 2006, "movie");
INSERT INTO features(title, year, type) values ("Superman Vs. Batman", 2016, "movie");
INSERT INTO features(title, year, type) values ("The Social Network", 2009, "movie");
INSERT INTO features(title, year, type) values ("House of Cards", 2013, "TV show");
INSERT INTO features(title, year, type) values ("The Imitation Game", 2014, "movie");
INSERT INTO features(title, year, type) values ("Knives Out", 2019, "movie");
INSERT INTO features(title, year, type) values ("The Glass Onion", 2022, "movie");

INSERT INTO features(title, year, type) values ("Casino Royale", 1967, "movie");

INSERT INTO features(title, year, type) values ("John Wick", 2014, "movie");
INSERT INTO features(title, year, type) values ("John Wick: Chapter 2", 2017, "movie");
INSERT INTO features(title, year, type) values ("John Wick: Chapter 3 - Parabellum", 2019, "movie");
INSERT INTO features(title, year, type) values ("John Wick: Chapter 4", 2023, "movie");

INSERT INTO features(title, year, type) values ("The Bourne Identity", 2002, "movie");
INSERT INTO features(title, year, type) values ("The Bourne Supremacy", 2004, "movie");
INSERT INTO features(title, year, type) values ("The Bourne Ultimatum", 2007, "movie");
INSERT INTO features(title, year, type) values ("The Bourne Legacy", 2012, "movie");
INSERT INTO features(title, year, type) values ("Jason Bourne", 2016, "movie");


INSERT INTO features(title, year, type) values ("The Matrix", 1999, "movie");
INSERT INTO features(title, year, type) values ("The Matrix Reloaded", 2003, "movie");
INSERT INTO features(title, year, type) values ("The Matrix Revolutions", 2003, "movie");
INSERT INTO features(title, year, type) values ("The Matrix Resurrections", 2021, "movie");


INSERT INTO features(title, year, type) values ("The Equalizer", 1985, "TV show");

INSERT INTO features(title, year, type) values ("The Equalizer", 2014, "movie");
INSERT INTO features(title, year, type) values ("The Equalizer 2", 2018, "movie");
INSERT INTO features(title, year, type) values ("The Equalizer 3", 2023, "movie");

INSERT INTO features(title, year, type) values ("Batman Begins", 2005, "movie");
INSERT INTO features(title, year, type) values ("The Dark Knight", 2008, "movie");
INSERT INTO features(title, year, type) values ("The Dark Knight Rises", 2012, "movie");

INSERT INTO features(title, year, type) values ("Deadpool", 2016, "movie");
INSERT INTO features(title, year, type) values ("Deadpool 2", 2018, "movie");
INSERT INTO features(title, year, type) values ("Deadpool & Wolverine", 2024, "movie");


INSERT INTO features(title, year, type) values ("Interstellar", 2014, "movie");
INSERT INTO features(title, year, type) values ("The Incredible Hulk", 2008, "movie");
INSERT INTO features(title, year, type) values ("Iron Man 2", 2010, "movie");
INSERT INTO features(title, year, type) values ("Thor", 2011, "movie");
INSERT INTO features(title, year, type) values ("Captain America: The First Avenger", 2008, "movie");
INSERT INTO features(title, year, type) values ("The Avengers", 2012, "movie");
INSERT INTO features(title, year, type) values ("Iron Man 3", 2013, "movie");
INSERT INTO features(title, year, type) values ("Thor: The Dark World", 2013, "movie");
INSERT INTO features(title, year, type) values ("Captain America: The Winter Soldier", 2014, "movie");
INSERT INTO features(title, year, type) values ("Guardians of the Galaxy", 2014, "movie");
INSERT INTO features(title, year, type) values ("Avengers: Age of Ultron", 2015, "movie");
INSERT INTO features(title, year, type) values ("Ant-Man", 2015, "movie");
INSERT INTO features(title, year, type) values ("Captain America: Civil War", 2016, "movie");
INSERT INTO features(title, year, type) values ("Inception", 2010, "movie");
INSERT INTO features(title, year, type) values ("Guardians of the Galaxy Vol. 2", 2017, "movie");
INSERT INTO features(title, year, type) values ("Spider-Man: Homecoming", 2017, "movie");
INSERT INTO features(title, year, type) values ("Thor: Ragnarok", 2017, "movie");
INSERT INTO features(title, year, type) values ("Black Panther", 2018, "movie");
INSERT INTO features(title, year, type) values ("Avengers: Infinity War", 2018, "movie");
INSERT INTO features(title, year, type) values ("Ant-Man and the Wasp", 2018, "movie");
INSERT INTO features(title, year, type) values ("Captain Marvel", 2019, "movie");
INSERT INTO features(title, year, type) values ("Avengers: Endgame", 2019, "movie");
INSERT INTO features(title, year, type) values ("Spider-Man: Far From Home", 2019, "movie");
INSERT INTO features(title, year, type) values ("Black Widow", 2021, "movie");
INSERT INTO features(title, year, type) values ("Shang-Chi and the Legend of the Ten Rings", 2021, "movie");
INSERT INTO features(title, year, type) values ("Eternals", 2021, "movie");
INSERT INTO features(title, year, type) values ("Spider-Man: No Way Home", 2021, "movie");
INSERT INTO features(title, year, type) values ("Doctor Strange in the Multiverse of Madness", 2022, "movie");
INSERT INTO features(title, year, type) values ("Thor: Love and Thunder", 2022, "movie");
INSERT INTO features(title, year, type) values ("Black Panther: Wakanda Forever", 2022, "movie");
INSERT INTO features(title, year, type) values ("Ant-Man and the Wasp: Quantumania", 2023, "movie");
INSERT INTO features(title, year, type) values ("Guardians of the Galaxy Vol. 3", 2023, "movie");
INSERT INTO features(title, year, type) values ("The Marvels", 2023, "movie");

INSERT INTO features(title, year, type) values ("Sherlock Holmes: A Game of Shadows", 2011, "movie");

INSERT INTO features(title, year, type) values ("Mission: Impossible - The Final Reckoning", 2025, "movie");
INSERT INTO features(title, year, type) values ("Breaking Bad Season 5", 2012, "TV show");



-- genres
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (1, 90, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (2, 100, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (3, 90, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (4, 90, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (5, 90, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (6, 90, 90, 40, 40);
INSERT INTO genres(feature_id, espionage, action, comedy, romance, crime) values (7, 90, 90, 40, 20, 40);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (8, 90, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (9, 90, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (10, 90, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance, science_fiction) values (11, 90, 90, 20, 20, 75);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (12, 90, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (13, 90, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (14, 90, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (15, 90, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (16, 90, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (17, 90, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (18, 90, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (19, 90, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (20, 90, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (21, 90, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (22, 90, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (23, 90, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (24, 90, 90, 40, 20);
INSERT INTO genres(feature_id, espionage, action, comedy, romance) values (25, 90, 90, 40, 20);
INSERT INTO genres(feature_id, crime, action, comedy, mystery) values (26, 90, 60, 40, 100);
INSERT INTO genres(feature_id, crime, action, comedy, mystery, historical) values (27, 90, 60, 40, 100, 75);
INSERT INTO genres(feature_id, crime, action, comedy, mystery, youth) values (28, 90, 60, 40, 100, 80);
INSERT INTO genres(feature_id, crime, action, comedy, mystery, youth) values (29, 80, 60, 80, 80, 75);
INSERT INTO genres(feature_id, crime, historical, mystery) values (30, 60, 80, 100);
INSERT INTO genres(feature_id, science_fiction, action, fantasy) values (31, 90, 90, 70);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy) values (32, 60, 90, 25, 30);
INSERT INTO genres(feature_id, drama, historical, action, comedy) values (33, 60, 70, 80, 40);
INSERT INTO genres(feature_id, drama, historical, action) values (34, 60, 80, 70);
INSERT INTO genres(feature_id, drama, historical, action, comedy, romance) values (35, 60, 70, 80, 40, 60);
INSERT INTO genres(feature_id, drama, historical, action, romance) values (36, 80, 80, 50, 70);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy) values (37, 20, 70, 100, 30);
INSERT INTO genres(feature_id, science_fiction, action, fantasy) values (38, 90, 70, 70);
INSERT INTO genres(feature_id, science_fiction, action, fantasy) values (39, 90, 90, 80);
INSERT INTO genres(feature_id, drama, historical, biography) values (40, 80, 60, 90);
INSERT INTO genres(feature_id, drama, political) values (41, 80, 100);
INSERT INTO genres(feature_id, drama, historical, biography) values (42, 80, 60, 90);
INSERT INTO genres(feature_id, mystery, comedy, drama, crime) values (43, 80, 60, 40, 50);
INSERT INTO genres(feature_id, mystery, comedy, drama, crime) values (44, 80, 60, 40, 50);
INSERT INTO genres(feature_id, espionage, comedy, action) values (45, 80, 60, 40);
INSERT INTO genres(feature_id, action, comedy, crime) values (46, 100, 40, 60);
INSERT INTO genres(feature_id, action, comedy, crime) values (47, 100, 40, 60);
INSERT INTO genres(feature_id, action, comedy, crime) values (48, 100, 40, 60);
INSERT INTO genres(feature_id, action, comedy, crime) values (49, 100, 40, 60);
INSERT INTO genres(feature_id, espionage, drama, action, political) values (50, 80, 60, 90, 20);
INSERT INTO genres(feature_id, espionage, drama, action, political) values (51, 80, 60, 90, 20);
INSERT INTO genres(feature_id, espionage, drama, action, political) values (52, 80, 60, 90, 20);
INSERT INTO genres(feature_id, espionage, drama, action, political) values (53, 80, 60, 90, 20);
INSERT INTO genres(feature_id, espionage, drama, action, political) values (54, 80, 60, 90, 20);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, romance) values (55, 100, 90, 80, 30);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, romance) values (56, 100, 90, 80, 40);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, romance) values (57, 100, 90, 40, 40);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, romance) values (58, 100, 90, 80, 40);
INSERT INTO genres(feature_id, action, crime, drama, espionage) values (59, 40, 80, 70, 30);
INSERT INTO genres(feature_id, action, crime, drama, espionage) values (60, 90, 80, 60, 40);
INSERT INTO genres(feature_id, action, crime, drama, espionage) values (61, 90, 80, 60, 40);
INSERT INTO genres(feature_id, action, crime, drama, espionage) values (62, 90, 80, 60, 40);
INSERT INTO genres(feature_id, crime, action, drama, romance, fantasy) values (63, 90, 90, 80, 50, 40);
INSERT INTO genres(feature_id, crime, action, drama, romance, fantasy) values (64, 90, 90, 80, 50, 40);
INSERT INTO genres(feature_id, crime, action, drama, romance, fantasy) values (65, 90, 90, 80, 50, 40);
INSERT INTO genres(feature_id, action, crime, fantasy, comedy, drama) values (66, 90, 40, 70, 80, 10);
INSERT INTO genres(feature_id, action, crime, fantasy, comedy, drama) values (67, 90, 40, 70, 80, 10);
INSERT INTO genres(feature_id, action, crime, fantasy, comedy, drama) values (68, 90, 40, 70, 80, 10);
INSERT INTO genres(feature_id, science_fiction, action, drama, romance) values (69, 100, 50, 80, 50);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, romance) values (70, 70, 70, 70, 30);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, romance) values (71, 70, 70, 60, 30, 30);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, romance) values (72, 20, 70, 90, 40, 30);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, historical, romance) values (73, 60, 70, 60, 70, 30);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, espionage) values (74, 70, 80, 80, 30, 20);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, romance) values (75, 70, 70, 60, 30, 30);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, romance) values (76, 20, 70, 90, 40, 30);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, espionage, political) values (77, 60, 70, 60, 60, 30);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, drama) values (78, 80, 80, 80, 70, 30);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, drama) values (79, 70, 80, 80, 30, 20);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, romance) values (80, 70, 70, 70, 50, 30);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, political, drama) values (81, 60, 70, 60, 60, 40);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, espionage, drama) values (82, 90, 70, 60, 60, 40);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, drama) values (83, 80, 80, 80, 70, 30);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, drama, youth) values (84, 40, 80, 70, 70, 30, 30);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, drama) values (85, 30, 70, 90, 60, 20);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, political, drama) values (86, 20, 70, 20, 60, 40);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, drama) values (87, 70, 80, 80, 30, 20);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, romance) values (88, 70, 70, 70, 50, 40);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, espionage) values (89, 90, 70, 70, 40, 30);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, drama) values (90, 70, 80, 80, 30, 20);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, drama, youth) values (91, 40, 80, 70, 70, 30, 30);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, espionage, drama) values (92, 40, 70, 40, 70, 30);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, drama) values (93, 60, 80, 60, 30, 40);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, drama, romance) values (94, 90, 60, 70, 40, 40);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, drama, youth) values (95, 50, 80, 70, 70, 30, 30);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy) values (96, 40, 70, 100, 30);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, drama) values (97, 50, 80, 90, 80, 20);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, political, drama) values (98, 20, 70, 20, 60, 40);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, romance) values (99, 90, 70, 70, 60, 30);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, drama) values (100, 90, 80, 80, 70, 40);
INSERT INTO genres(feature_id, science_fiction, action, fantasy, comedy, drama) values (101, 70, 70, 70, 30, 40);
INSERT INTO genres(feature_id, crime, action, comedy, mystery, historical) values (102, 90, 60, 40, 100, 75);


INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (1, "Sean Connery", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (2, "Sean Connery", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (3, "Sean Connery", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (4, "Sean Connery", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (5, "Sean Connery", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (6, "George Lazenby", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (7, "Sean Connery", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (8, "Roger Moore", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (9, "Roger Moore", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (10, "Roger Moore", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (11, "Roger Moore", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (12, "Roger Moore", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (13, "Roger Moore", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (14, "Roger Moore", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (15, "Timothy Dalton", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (16, "Timothy Dalton", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (17, "Pierce Brosnan", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (18, "Pierce Brosnan", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (19, "Pierce Brosnan", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (20, "Pierce Brosnan", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (21, "Daniel Craig", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (22, "Daniel Craig", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (23, "Daniel Craig", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (24, "Daniel Craig", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (25, "Daniel Craig", "actor", "male", "Causasian");

INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (26, "Benedict Cumberbatch", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (27, "Robert Downey Jr.", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (28, "Henry Cavill", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (29, "Johnny Depp", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (30, "Ian McKellen", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (31, "Henry Cavill", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (32, "Robert Downey Jr.", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (33, "Errol Flynn", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (34, "Russell Crowe", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (35, "Kevin Costner", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (36, "Sean Connery", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (37, "Benedict Cumberbatch", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (38, "Kevin Spacey", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (39, "Jesse Eisenberg", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (39, "Henry Cavill", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (40, "Jesse Eisenberg", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (41, "Kevin Spacey", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (42, "Benedict Cumberbatch", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (43, "Daniel Craig", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (44, "Daniel Craig", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (45, "David Niven", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (45, "Peter Sellers", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (45, "Woody Allen", "actor", "male", "Causasian");

INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (1, "Terence Young", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (2, "Terence Young", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (3, "Guy Hamilton", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (4, "Terence Young", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (5, "Lewis Gilbert", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (6, "Peter R. Hunt", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (7, "Guy Hamilton", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (8, "Guy Hamilton", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (9, "Guy Hamilton", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (10, "Lewis Gilbert", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (11, "Lewis Gilbert", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (12, "John Glen", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (13, "John Glen", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (14, "John Glen", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (15, "John Glen", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (16, "John Glen", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (17, "Martin Campbell", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (18, "Roger Spottiswoode", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (19, "Michael Apted", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (20, "Lee Tamahori", "director", "male", "Asian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (21, "Martin Campbell", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (22, "Marc Forster", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (23, "Sam Mendes", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (24, "Sam Mendes", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (25, "Cary Joji Fukunaga", "director", "male", "Asian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (32, "Jon Favreau", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (37, "Scott Derrickson", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (43, "Rian Johnson", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (44, "Rian Johnson", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (45, "John Huston", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (45, "Val Guest", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (45, "Ken Hughes", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (45, "Joseph McGrath", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (45, "Robert Parrish", "director", "male", "Causasian");

INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (46, "Chad Stahelski", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (46, "David Lietch", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (47, "Chad Stahelski", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (48, "Chad Stahelski", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (49, "Chad Stahelski", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (50, "Doug Liman", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (51, "Paul Greengrass", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (52, "Paul Greengrass", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (53, "Tony Gilroy", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (54, "Paul Greengrass", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (55, "Lilly Wachowski", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (55, "Lana Wachowski", "director", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (56, "Lilly Wachowski", "director", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (56, "Lana Wachowski", "director", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (57, "Lilly Wachowski", "director", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (57, "Lana Wachowski", "director", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (58, "Lana Wachowski", "director", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (59, "Michael Sloan", "creator", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (59, "Richard Lindheim", "creator", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (60, "Antoine Fuqua", "director", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (61, "Antoine Fuqua", "director", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (62, "Antoine Fuqua", "director", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (63, "Christopher Nolan", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (64, "Christopher Nolan", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (65, "Christopher Nolan", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (66, "Tim Miller", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (67, "David Leitch", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (68, "Shawn Levy", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (69, "Christopher Nolan", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (70, "Louis Leterrier", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (71, "Jon Favreau", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (72, "Kenneth Branagh", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (73, "Joe Johnston", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (74, "Joss Whedon", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (75, "Shane Black", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (76, "Alan Taylor", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (77, "Anthony Russo", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (77, "Joe Russo", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (78, "James Gunn", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (79, "Joss Whedon", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (80, "Peyton Reed", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (81, "Anthony Russo", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (81, "Joe Russo", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (82, "Christopher Nolan", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (83, "James Gunn", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (84, "Jon Watts", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (85, "Taika Waititi", "director", "male", "Maori");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (86, "Ryan Coogler", "director", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (87, "Anthony Russo", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (87, "Joe Russo", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (88, "Peyton Reed", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (89, "Anna Boden", "director", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (89, "Ryan Fleck", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (90, "Anthony Russo", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (90, "Joe Russo", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (91, "Jon Watts", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (92, "Cate Shortland", "director", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (93, "Destin Daniel Cretton", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (94, "Chloé Zhao", "director", "female", "Asian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (95, "Jon Watts", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (96, "Sam Raimi", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (97, "Taika Waititi", "director", "male", "Maori");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (98, "Ryan Coogler", "director", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (99, "Peyton Reed", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (100, "James Gunn", "director", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (101, "Nia DaCosta", "director", "female", "Causasian");

INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (46, "Keanu Reeves", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (46, "Ian McShane", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (46, "Lance Reddick", "actor", "male", "Black");

INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (47, "Keanu Reeves", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (47, "Ian McShane", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (47, "Lance Reddick", "actor", "male", "Black");

INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (48, "Keanu Reeves", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (48, "Ian McShane", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (48, "Lance Reddick", "actor", "male", "Black");


INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (49, "Keanu Reeves", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (49, "Ian McShane", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (49, "Lance Reddick", "actor", "male", "Black");

INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (50, "Matt Damon", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (51, "Matt Damon", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (52, "Matt Damon", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (53, "Jeremy Renner", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (54, "Matt Damon", "actor", "male", "Causasian");

INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (55, "Keanu Reeves", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (55, "Hugo Weaving", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (55, "Laurence Fishburne", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (55, "Carrie-Anne Moss", "actor", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (56, "Keanu Reeves", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (56, "Hugo Weaving", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (56, "Laurence Fishburne", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (56, "Carrie-Anne Moss", "actor", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (57, "Keanu Reeves", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (57, "Hugo Weaving", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (57, "Laurence Fishburne", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (57, "Carrie-Anne Moss", "actor", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (58, "Keanu Reeves", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (58, "Carrie-Anne Moss", "actor", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (59, "Edward Woodward", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (60, "Denzel Washington", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (61, "Denzel Washington", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (62, "Denzel Washington", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (63, "Christian Bale", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (63, "Michael Caine", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (63, "Morgan Freeman", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (63, "Gary Oldman", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (64, "Christian Bale", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (64, "Michael Caine", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (64, "Morgan Freeman", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (64, "Gary Oldman", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (64, "Heath Ledger", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (65, "Christian Bale", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (65, "Michael Caine", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (65, "Morgan Freeman", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (65, "Gary Oldman", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (65, "Tom Hardy", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (66, "Ryan Reynolds", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (67, "Ryan Reynolds", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (68, "Ryan Reynolds", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (68, "Hugh Jackman", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (69, "Matthew McConaughey", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (69, "Michael Caine", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (69, "Anne Hathaway", "actor", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (70, "Edward Norton", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (71, "Robert Downey Jr.", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (71, "Jeff Bridges", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (72, "Chris Hemsworth", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (72, "Anthony Hopkins", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (73, "Chris Evans", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (73, "Hugh Weaving", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (74, "Chris Hemsworth", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (74, "Chris Evans", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (74, "Robert Downey Jr.", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (74, "Mark Ruffalo", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (74, "Jeremy Renner", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (74, "Samuel L. Jackson", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (74, "Scarlet Johannson", "actor", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (75, "Robert Downey Jr.", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (76, "Chris Hemsworth", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (76, "Anthony Hopkins", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (77, "Chris Evans", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (77, "Samuel L. Jackson", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (78, "Chris Pratt", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (78, "Bradley Cooper", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (78, "Vin Diesel", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (79, "Chris Hemsworth", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (79, "Chris Evans", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (79, "Robert Downey Jr.", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (79, "Mark Ruffalo", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (79, "Jeremy Renner", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (79, "Samuel L. Jackson", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (79, "Scarlet Johannson", "actor", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (80, "Paul Rudd", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (80, "Michael Douglas", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (81, "Chris Evans", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (81, "Scarlet Johannson", "actor", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (81, "Samuel L. Jackson", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (81, "Robert Redford", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (82, "Leonardo DiCaprio", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (82, "Michael Caine", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (82, "Tom Hardy", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (82, "Cillian Murphy", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (83, "Chris Pratt", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (83, "Bradley Cooper", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (83, "Vin Diesel", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (84, "Kurt Russell", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (84, "Tom Holland", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (84, "Robert Downey Jr.", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (84, "Michael Keaton", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (85, "Chris Hemsworth", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (85, "Anthony Hopkins", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (85, "Cate Blanchett", "actor", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (85, "Mark Ruffalo", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (86, "Chadwick Boseman", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (86, "Michael B. Jordan", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (87, "Chris Hemsworth", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (87, "Chris Evans", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (87, "Robert Downey Jr.", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (87, "Mark Ruffalo", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (87, "Jeremy Renner", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (87, "Samuel L. Jackson", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (87, "Scarlet Johannson", "actor", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (87, "Josh Brolin", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (88, "Paul Rudd", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (88, "Michael Douglas", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (89, "Brie Larson", "actor", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (89, "Samuel L. Jackson", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (90, "Chris Hemsworth", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (90, "Chris Evans", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (90, "Robert Downey Jr.", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (90, "Mark Ruffalo", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (90, "Jeremy Renner", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (90, "Samuel L. Jackson", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (90, "Scarlet Johannson", "actor", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (90, "Josh Brolin", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (91, "Tom Holland", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (91, "Samuel L. Jackson", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (91, "Jon Favreau", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (92, "Scarlet Johannson", "actor", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (92, "Florence Pugh", "actor", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (93, "Simu Liu", "actor", "male", "Asian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (93, "Awkwafina", "actor", "female", "Asian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (94, "Angelina Jolie", "actor", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (94, "Barry Keoghan", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (94, "Salma Hayek", "actor", "female", "Hispanic");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (94, "Richard Madden", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (95, "Tom Holland", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (95, "Benedict Cumberbatch", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (95, "Willem Dafoe", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (96, "Benedict Cumberbatch", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (97, "Chris Hemsworth", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (97, "Christian Bale", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (97, "Natalie Portman", "actor", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (98, "Letitia Wright", "actor", "female", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (99, "Paul Rudd", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (99, "Michael Douglas", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (99, "Michelle Pfeiffer", "actor", "female", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (100, "Chris Pratt", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (100, "Bradley Cooper", "actor", "male", "Causasian");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (100, "Vin Diesel", "actor", "male", "Black");
INSERT INTO feature_work(feature_id, person, job, gender, ethnicity) VALUES (101, "Brie Larson", "actor", "female", "Causasian");

INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (1, "Sean Connery", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (2, "Sean Connery", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (3, "Sean Connery", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (4, "Sean Connery", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (5, "Sean Connery", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (6, "George Lazenby", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (7, "Sean Connery", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (8, "Roger Moore", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (9, "Roger Moore", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (10, "Roger Moore", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (11, "Roger Moore", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (12, "Roger Moore", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (13, "Roger Moore", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (14, "Roger Moore", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (15, "Timothy Dalton", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (16, "Timothy Dalton", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (17, "Pierce Brosnan", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (18, "Pierce Brosnan", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (19, "Pierce Brosnan", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (20, "Pierce Brosnan", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (21, "Daniel Craig", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (22, "Daniel Craig", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (23, "Daniel Craig", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (24, "Daniel Craig", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (25, "Daniel Craig", "James Bond", "male", "Caucasian");

INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (26, "Benedict Cumberbatch", "Sherlock Holmes", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (27, "Robert Downey Jr.", "Sherlock Holmes", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (28, "Henry Cavill", "Sherlock Holmes", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (29, "Johnny Depp", "Sherlock Holmes", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (30, "Ian McKellen", "Sherlock Holmes", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (31, "Henry Cavill", "Superman", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (31, "Henry Cavill", "Clark Kent", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (32, "Robert Downey Jr.", "Iron Man", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (32, "Robert Downey Jr.", "Tony Stark", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (33, "Errol Flynn", "Robin Hood", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (34, "Russell Crowe", "Robin Hood", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (35, "Kevin Costner", "Robin Hood", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (36, "Sean Connery", "Robin Hood", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (37, "Benedict Cumberbatch", "Doctor Strange", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (37, "Benedict Cumberbatch", "Stephen Strange", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (38, "Kevin Spacey", "Lex Luthor", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (39, "Jesse Eisenberg", "Lex Luthor", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (39, "Henry Cavill", "Superman", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (39, "Henry Cavill", "Clark Kent", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (40, "Jesse Eisenberg", "Mark Zuckerberg", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (41, "Kevin Spacey", "Frank Underwood", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (42, "Benedict Cumberbatch", "Alan Turing", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (43, "Daniel Craig", "Benoit Blanc", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (44, "Daniel Craig", "Benoit Blanc", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (45, "David Niven", "James Bond", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (45, "Peter Sellers", "Evelyn Tremble", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (45, "Woody Allen", "Jimmy Bond", "male", "Caucasian");

INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (46, "Keanu Reeves", "John Wick", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (46, "Ian McShane", "Winston Scott", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (46, "Lance Reddick", "Charon", "male", "Black");

INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (47, "Keanu Reeves", "John Wick", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (47, "Ian McShane", "Winston Scott", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (47, "Lance Reddick", "Charon", "male", "Black");

INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (48, "Keanu Reeves", "John Wick", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (48, "Ian McShane", "Winston Scott", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (48, "Lance Reddick", "Charon", "male", "Black");

INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (49, "Keanu Reeves", "John Wick", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (49, "Ian McShane", "Winston Scott", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (49, "Lance Reddick", "Charon", "male", "Black");

INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (50, "Matt Damon", "Jason Bourne", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (51, "Matt Damon", "Jason Bourne", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (52, "Matt Damon", "Jason Bourne", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (53, "Jeremy Renner", "Aaron Cross", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (54, "Matt Damon", "Jason Bourne", "male", "Caucasian");

INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (55, "Keanu Reeves", "Neo", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (55, "Hugo Weaving", "Agent Smith", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (55, "Laurence Fishburne", "Morpheus", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (55, "Carrie-Anne Moss", "Trinity", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (56, "Keanu Reeves", "Neo", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (56, "Hugo Weaving", "Agent Smith", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (56, "Laurence Fishburne", "Morpheus", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (56, "Carrie-Anne Moss", "Trinity", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (57, "Keanu Reeves", "Neo", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (57, "Hugo Weaving", "Agent Smith", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (57, "Laurence Fishburne", "Morpheus", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (57, "Carrie-Anne Moss", "Trinity", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (58, "Keanu Reeves", "Neo", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (58, "Carrie-Anne Moss", "Trinity", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (59, "Edward Woodward", "Robert McCall", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (60, "Denzel Washington", "Robert McCall", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (61, "Denzel Washington", "Robert McCall", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (62, "Denzel Washington", "Robert McCall", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (63, "Christian Bale", "Bruce Wayne", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (63, "Christian Bale", "Batman", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (63, "Michael Caine", "Alfred Pennyworth", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (63, "Morgan Freeman", "Lucius Fox", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (63, "Gary Oldman", "James Gordon", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (64, "Christian Bale", "Bruce Wayne", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (64, "Michael Caine", "Alfred Pennyworth", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (64, "Morgan Freeman", "Lucius Fox", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (64, "Gary Oldman", "James Gordon", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (64, "Heath Ledger", "The Joker", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (65, "Christian Bale", "Bruce Wayne", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (65, "Christian Bale", "Batman", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (65, "Michael Caine", "Alfred Pennyworth", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (65, "Morgan Freeman", "Lucius Fox", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (65, "Gary Oldman", "James Gordon", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (65, "Tom Hardy", "Bane", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (66, "Ryan Reynolds", "Wade Wilson", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (66, "Ryan Reynolds", "Deadpool", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (67, "Ryan Reynolds", "Wade Wilson", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (67, "Ryan Reynolds", "Deadpool", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (68, "Ryan Reynolds", "Wade Wilson", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (68, "Ryan Reynolds", "Deadpool", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (68, "Hugh Jackman", "Logan", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (68, "Hugh Jackman", "Wolverine", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (69, "Matthew McConaughey", "Cooper", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (69, "Michael Caine", "Professor Brand", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (69, "Anne Hathaway", "Brand", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (70, "Edward Norton", "Bruce Banner", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (71, "Robert Downey Jr.", "Tony Stark", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (71, "Robert Downey Jr.", "Iron Man", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (71, "Jeff Bridges", "Obidiah Stane", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (72, "Chris Hemsworth", "Thor", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (72, "Anthony Hopkins", "Odin", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (73, "Chris Evans", "Steve Rogers", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (73, "Chris Evans", "Captain America", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (73, "Hugh Weaving", "Red Skull", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (74, "Chris Hemsworth", "Thor", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (74, "Chris Evans", "Steve Rogers", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (74, "Chris Evans", "Captain America", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (74, "Robert Downey Jr.", "Iron Man", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (74, "Robert Downey Jr.", "Tony Stark", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (74, "Mark Ruffalo", "Bruce Banner", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (74, "Jeremy Renner", "Hawkeye", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (74, "Jeremy Renner", "Clint Barton", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (74, "Samuel L. Jackson", "Nick Fury", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (74, "Scarlet Johannson", "Natasha Romanova", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (74, "Scarlet Johannson", "Black Widow", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (75, "Robert Downey Jr.", "Iron Man", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (75, "Robert Downey Jr.", "Tony Stark", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (76, "Chris Hemsworth", "Thor", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (76, "Anthony Hopkins", "Odin", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (77, "Chris Evans", "Steve Rogers", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (77, "Chris Evans", "Captain America", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (77, "Samuel L. Jackson", "Nick Fury", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (78, "Chris Pratt", "Peter Quill", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (78, "Bradley Cooper", "Rocket Raccoon", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (78, "Vin Diesel", "Groot", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (79, "Chris Hemsworth", "Thor", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (79, "Chris Evans", "Captain America", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (79, "Chris Evans", "Steve Rogers", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (79, "Robert Downey Jr.", "Tony Stark", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (79, "Robert Downey Jr.", "Iron Man", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (79, "Mark Ruffalo", "Bruce Banner", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (79, "Jeremy Renner", "Hawkeye", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (79, "Jeremy Renner", "Clint Barton", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (79, "Samuel L. Jackson", "Nick Fury", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (79, "Scarlet Johannson", "Natasha Romanova", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (79, "Scarlet Johannson", "Black Widow", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (80, "Paul Rudd", "Scott Lang", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (80, "Paul Rudd", "Ant-Man", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (80, "Michael Douglas", "Henry Pym", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (81, "Chris Evans", "Steve Rogers", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (81, "Chris Evans", "Captain America", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (81, "Scarlet Johannson", "Natasha Romanova", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (81, "Samuel L. Jackson", "Nick Fury", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (81, "Robert Redford", "Alexander Pierce", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (82, "Leonardo DiCaprio", "Cobb", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (82, "Michael Caine", "Professor Stephen Miles", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (82, "Tom Hardy", "Eames", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (82, "Cillian Murphy", "Fischer", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (83, "Chris Pratt", "Peter Quill", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (83, "Bradley Cooper", "Rocket Raccoon", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (83, "Vin Diesel", "Groot", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (84, "Kurt Russell", "Ego", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (84, "Tom Holland", "Peter Parker", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (84, "Tom Holland", "Spider-Man", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (84, "Robert Downey Jr.", "Tony Stark", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (84, "Michael Keaton", "Adrian Toomes", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (85, "Chris Hemsworth", "Thor", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (85, "Anthony Hopkins", "Odin", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (85, "Cate Blanchett", "Hela", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (85, "Mark Ruffalo", "Bruce Banner", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (86, "Chadwick Boseman", "T'Challa", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (86, "Michael B. Jordan", "Erik Killmonger", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (87, "Chris Hemsworth", "Thor", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (87, "Chris Evans", "Steve Rogers", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (87, "Chris Evans", "Captain America", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (87, "Robert Downey Jr.", "Tony Stark", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (87, "Robert Downey Jr.", "Iron Man", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (87, "Mark Ruffalo", "Bruce Banner", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (87, "Jeremy Renner", "Clint Barton", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (87, "Jeremy Renner", "Hawkeye", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (87, "Samuel L. Jackson", "Nick Fury", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (87, "Scarlet Johannson", "Natasha Romanova", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (87, "Scarlet Johannson", "Black Widow", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (87, "Josh Brolin", "Thanos", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (88, "Paul Rudd", "Scott Lang", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (88, "Paul Rudd", "Ant-Man", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (88, "Michael Douglas", "Henry Pym", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (89, "Brie Larson", "Carol Danvers", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (89, "Brie Larson", "Captain Marvel", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (89, "Samuel L. Jackson", "Nick Fury", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (90, "Chris Hemsworth", "Thor", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (90, "Chris Evans", "Captain America", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (90, "Chris Evans", "Steve Rogers", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (90, "Robert Downey Jr.", "Iron Man", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (90, "Robert Downey Jr.", "Tony Stark", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (90, "Mark Ruffalo", "Bruce Banner", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (90, "Jeremy Renner", "Clint Barton", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (90, "Jeremy Renner", "Hawkeye", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (90, "Samuel L. Jackson", "Nick Fury", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (90, "Brie Larson", "Carol Danvers", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (90, "Josh Brolin", "Thanos", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (90, "Paul Rudd", "Scott Lang", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (90, "Paul Rudd", "Ant-Man", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (91, "Tom Holland", "Peter Parker", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (91, "Tom Holland", "Spider-Man", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (91, "Samuel L. Jackson", "Nick Fury", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (91, "Jon Favreau", "Happy Hogan", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (92, "Scarlet Johannson", "Black Widow", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (92, "Scarlet Johannson", "Natasha Romanova", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (92, "Florence Pugh", "Yelena Belova", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (93, "Simu Liu", "Shang-Chi", "male", "Asian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (93, "Awkwafina", "Katy", "female", "Asian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (94, "Angelina Jolie", "Thena", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (94, "Barry Keoghan", "Druig", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (94, "Salma Hayek", "Ajak", "female", "Hispanic");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (94, "Richard Madden", "Ikarus", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (95, "Tom Holland", "Peter Parker", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (95, "Tom Holland", "Spider-Man", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (95, "Benedict Cumberbatch", "Doctor Strange", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (95, "Benedict Cumberbatch", "Stephen Strange", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (95, "Willem Dafoe", "Normon Osborne", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (96, "Benedict Cumberbatch", "Doctor Strange", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (96, "Benedict Cumberbatch", "Stephen Strange", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (97, "Chris Hemsworth", "Thor", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (97, "Christian Bale", "Gorr", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (97, "Natalie Portman", "Jane Foster", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (98, "Letitia Wright", "Shuri", "female", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (99, "Paul Rudd", "Scott Lang", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (99, "Paul Rudd", "Ant-Man", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (99, "Michael Douglas", "Henry Pym", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (99, "Michelle Pfeiffer", "Janet Van Dyne", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (100, "Chris Pratt", "Peter Quill", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (100, "Bradley Cooper", "Rocket Raccoon", "male", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (100, "Vin Diesel", "Groot", "male", "Black");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (101, "Brie Larson", "Carol Danvers", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (101, "Brie Larson", "Captain Marvel", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (90, "Brie Larson", "Captain Marvel", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (72, "Natalie Portman", "Jane Foster", "female", "Caucasian");
INSERT INTO feature_role(feature_id, person, role, gender, ethnicity) VALUES (102, "Robert Downey Jr.", "Sherlock Holmes", "male", "Caucasian");


-- role_type
INSERT INTO role_type(role_id, role_type) values (1, "hero");
INSERT INTO role_type(role_id, role_type) values (1, "spy");
INSERT INTO role_type(role_id, role_type) values (1, "playboy");
INSERT INTO role_type(role_id, role_type) values (2, "hero");
INSERT INTO role_type(role_id, role_type) values (2, "spy");
INSERT INTO role_type(role_id, role_type) values (2, "playboy");
INSERT INTO role_type(role_id, role_type) values (3, "hero");
INSERT INTO role_type(role_id, role_type) values (3, "spy");
INSERT INTO role_type(role_id, role_type) values (3, "playboy");
INSERT INTO role_type(role_id, role_type) values (4, "hero");
INSERT INTO role_type(role_id, role_type) values (4, "spy");
INSERT INTO role_type(role_id, role_type) values (4, "playboy");
INSERT INTO role_type(role_id, role_type) values (5, "hero");
INSERT INTO role_type(role_id, role_type) values (5, "spy");
INSERT INTO role_type(role_id, role_type) values (5, "playboy");
INSERT INTO role_type(role_id, role_type) values (6, "hero");
INSERT INTO role_type(role_id, role_type) values (6, "spy");
INSERT INTO role_type(role_id, role_type) values (6, "playboy");
INSERT INTO role_type(role_id, role_type) values (7, "hero");
INSERT INTO role_type(role_id, role_type) values (7, "spy");
INSERT INTO role_type(role_id, role_type) values (7, "playboy");
INSERT INTO role_type(role_id, role_type) values (8, "hero");
INSERT INTO role_type(role_id, role_type) values (8, "spy");
INSERT INTO role_type(role_id, role_type) values (8, "playboy");
INSERT INTO role_type(role_id, role_type) values (9, "hero");
INSERT INTO role_type(role_id, role_type) values (9, "spy");
INSERT INTO role_type(role_id, role_type) values (9, "playboy");
INSERT INTO role_type(role_id, role_type) values (10, "hero");
INSERT INTO role_type(role_id, role_type) values (10, "spy");
INSERT INTO role_type(role_id, role_type) values (10, "playboy");
INSERT INTO role_type(role_id, role_type) values (11, "hero");
INSERT INTO role_type(role_id, role_type) values (11, "spy");
INSERT INTO role_type(role_id, role_type) values (11, "playboy");
INSERT INTO role_type(role_id, role_type) values (12, "hero");
INSERT INTO role_type(role_id, role_type) values (12, "spy");
INSERT INTO role_type(role_id, role_type) values (12, "playboy");
INSERT INTO role_type(role_id, role_type) values (13, "hero");
INSERT INTO role_type(role_id, role_type) values (13, "spy");
INSERT INTO role_type(role_id, role_type) values (13, "playboy");
INSERT INTO role_type(role_id, role_type) values (14, "hero");
INSERT INTO role_type(role_id, role_type) values (14, "spy");
INSERT INTO role_type(role_id, role_type) values (14, "playboy");
INSERT INTO role_type(role_id, role_type) values (15, "hero");
INSERT INTO role_type(role_id, role_type) values (15, "spy");
INSERT INTO role_type(role_id, role_type) values (15, "playboy");
INSERT INTO role_type(role_id, role_type) values (16, "hero");
INSERT INTO role_type(role_id, role_type) values (16, "spy");
INSERT INTO role_type(role_id, role_type) values (16, "playboy");
INSERT INTO role_type(role_id, role_type) values (17, "hero");
INSERT INTO role_type(role_id, role_type) values (17, "spy");
INSERT INTO role_type(role_id, role_type) values (17, "playboy");
INSERT INTO role_type(role_id, role_type) values (18, "hero");
INSERT INTO role_type(role_id, role_type) values (18, "spy");
INSERT INTO role_type(role_id, role_type) values (18, "playboy");
INSERT INTO role_type(role_id, role_type) values (19, "hero");
INSERT INTO role_type(role_id, role_type) values (19, "spy");
INSERT INTO role_type(role_id, role_type) values (19, "playboy");
INSERT INTO role_type(role_id, role_type) values (20, "hero");
INSERT INTO role_type(role_id, role_type) values (20, "spy");
INSERT INTO role_type(role_id, role_type) values (20, "playboy");
INSERT INTO role_type(role_id, role_type) values (21, "hero");
INSERT INTO role_type(role_id, role_type) values (21, "spy");
INSERT INTO role_type(role_id, role_type) values (21, "playboy");
INSERT INTO role_type(role_id, role_type) values (22, "hero");
INSERT INTO role_type(role_id, role_type) values (22, "spy");
INSERT INTO role_type(role_id, role_type) values (22, "playboy");
INSERT INTO role_type(role_id, role_type) values (23, "hero");
INSERT INTO role_type(role_id, role_type) values (23, "spy");
INSERT INTO role_type(role_id, role_type) values (23, "playboy");
INSERT INTO role_type(role_id, role_type) values (24, "hero");
INSERT INTO role_type(role_id, role_type) values (24, "spy");
INSERT INTO role_type(role_id, role_type) values (24, "playboy");
INSERT INTO role_type(role_id, role_type) values (25, "hero");
INSERT INTO role_type(role_id, role_type) values (25, "spy");
INSERT INTO role_type(role_id, role_type) values (25, "playboy");

INSERT INTO role_type(role_id, role_type) values (26, "hero");
INSERT INTO role_type(role_id, role_type) values (26, "detective");
INSERT INTO role_type(role_id, role_type) values (27, "hero");
INSERT INTO role_type(role_id, role_type) values (27, "detective");
INSERT INTO role_type(role_id, role_type) values (28, "hero");
INSERT INTO role_type(role_id, role_type) values (28, "detective");
INSERT INTO role_type(role_id, role_type) values (29, "hero");
INSERT INTO role_type(role_id, role_type) values (29, "detective");
INSERT INTO role_type(role_id, role_type) values (30, "hero");
INSERT INTO role_type(role_id, role_type) values (30, "detective");
INSERT INTO role_type(role_id, role_type) values (31, "alien");
INSERT INTO role_type(role_id, role_type) values (31, "superhero");
INSERT INTO role_type(role_id, role_type) values (31, "hero");
INSERT INTO role_type(role_id, role_type) values (32, "hero");
INSERT INTO role_type(role_id, role_type) values (32, "reporter");
INSERT INTO role_type(role_id, role_type) values (33, "superhero");
INSERT INTO role_type(role_id, role_type) values (33, "hero");
INSERT INTO role_type(role_id, role_type) values (34, "billionaire");
INSERT INTO role_type(role_id, role_type) values (34, "playboy");
INSERT INTO role_type(role_id, role_type) values (34, "philanthropist");
INSERT INTO role_type(role_id, role_type) values (34, "hero");
INSERT INTO role_type(role_id, role_type) values (34, "CEO");
INSERT INTO role_type(role_id, role_type) values (35, "hero");
INSERT INTO role_type(role_id, role_type) values (35, "thief");
INSERT INTO role_type(role_id, role_type) values (35, "archer");
INSERT INTO role_type(role_id, role_type) values (36, "hero");
INSERT INTO role_type(role_id, role_type) values (36, "thief");
INSERT INTO role_type(role_id, role_type) values (36, "archer");
INSERT INTO role_type(role_id, role_type) values (37, "hero");
INSERT INTO role_type(role_id, role_type) values (37, "thief");
INSERT INTO role_type(role_id, role_type) values (37, "archer");
INSERT INTO role_type(role_id, role_type) values (38, "hero");
INSERT INTO role_type(role_id, role_type) values (38, "thief");
INSERT INTO role_type(role_id, role_type) values (38, "archer");
INSERT INTO role_type(role_id, role_type) values (39, "hero");
INSERT INTO role_type(role_id, role_type) values (39, "magician");
INSERT INTO role_type(role_id, role_type) values (39, "superhero");
INSERT INTO role_type(role_id, role_type) values (40, "doctor");
INSERT INTO role_type(role_id, role_type) values (41, "villain");
INSERT INTO role_type(role_id, role_type) values (41, "playboy");
INSERT INTO role_type(role_id, role_type) values (42, "villain");
INSERT INTO role_type(role_id, role_type) values (42, "CEO");
INSERT INTO role_type(role_id, role_type) values (42, "billionaire");
INSERT INTO role_type(role_id, role_type) values (43, "alien");
INSERT INTO role_type(role_id, role_type) values (43, "superhero");
INSERT INTO role_type(role_id, role_type) values (43, "hero");
INSERT INTO role_type(role_id, role_type) values (44, "hero");
INSERT INTO role_type(role_id, role_type) values (44, "reporter");
INSERT INTO role_type(role_id, role_type) values (45, "CEO");
INSERT INTO role_type(role_id, role_type) values (45, "villain");
INSERT INTO role_type(role_id, role_type) values (45, "billionaire");
INSERT INTO role_type(role_id, role_type) values (46, "politician");
INSERT INTO role_type(role_id, role_type) values (46, "villain");
INSERT INTO role_type(role_id, role_type) values (46, "president");
INSERT INTO role_type(role_id, role_type) values (47, "hero");
INSERT INTO role_type(role_id, role_type) values (47, "mathematician");
INSERT INTO role_type(role_id, role_type) values (48, "detective");
INSERT INTO role_type(role_id, role_type) values (48, "hero");
INSERT INTO role_type(role_id, role_type) values (49, "detective");
INSERT INTO role_type(role_id, role_type) values (49, "hero");
INSERT INTO role_type(role_id, role_type) values (50, "hero");
INSERT INTO role_type(role_id, role_type) values (50, "spy");
INSERT INTO role_type(role_id, role_type) values (51, "spy");
INSERT INTO role_type(role_id, role_type) values (52, "villain");
INSERT INTO role_type(role_id, role_type) values (53, "hero");
INSERT INTO role_type(role_id, role_type) values (53, "assassin");
INSERT INTO role_type(role_id, role_type) values (56, "hero");
INSERT INTO role_type(role_id, role_type) values (56, "assassin");
INSERT INTO role_type(role_id, role_type) values (59, "hero");
INSERT INTO role_type(role_id, role_type) values (59, "assassin");
INSERT INTO role_type(role_id, role_type) values (62, "hero");
INSERT INTO role_type(role_id, role_type) values (62, "assassin");
INSERT INTO role_type(role_id, role_type) values (63, "CEO");
INSERT INTO role_type(role_id, role_type) values (64, "butler");
INSERT INTO role_type(role_id, role_type) values (65, "hero");
INSERT INTO role_type(role_id, role_type) values (65, "assassin");
INSERT INTO role_type(role_id, role_type) values (65, "amnesiac");
INSERT INTO role_type(role_id, role_type) values (66, "hero");
INSERT INTO role_type(role_id, role_type) values (66, "assassin");
INSERT INTO role_type(role_id, role_type) values (66, "amnesiac");
INSERT INTO role_type(role_id, role_type) values (67, "hero");
INSERT INTO role_type(role_id, role_type) values (67, "assassin");
INSERT INTO role_type(role_id, role_type) values (67, "amnesiac");
INSERT INTO role_type(role_id, role_type) values (68, "hero");
INSERT INTO role_type(role_id, role_type) values (68, "assassin");
INSERT INTO role_type(role_id, role_type) values (69, "hero");
INSERT INTO role_type(role_id, role_type) values (69, "assassin");
INSERT INTO role_type(role_id, role_type) values (70, "hero");
INSERT INTO role_type(role_id, role_type) values (70, "hacker");
INSERT INTO role_type(role_id, role_type) values (71, "villain");
INSERT INTO role_type(role_id, role_type) values (72, "hero");
INSERT INTO role_type(role_id, role_type) values (72, "hacker");
INSERT INTO role_type(role_id, role_type) values (73, "hero");
INSERT INTO role_type(role_id, role_type) values (73, "hacker");
INSERT INTO role_type(role_id, role_type) values (74, "hero");
INSERT INTO role_type(role_id, role_type) values (74, "hacker");
INSERT INTO role_type(role_id, role_type) values (75, "villain");
INSERT INTO role_type(role_id, role_type) values (76, "hero");
INSERT INTO role_type(role_id, role_type) values (76, "hacker");
INSERT INTO role_type(role_id, role_type) values (77, "hero");
INSERT INTO role_type(role_id, role_type) values (77, "hacker");
INSERT INTO role_type(role_id, role_type) values (78, "hero");
INSERT INTO role_type(role_id, role_type) values (78, "hacker");
INSERT INTO role_type(role_id, role_type) values (79, "villain");
INSERT INTO role_type(role_id, role_type) values (80, "hero");
INSERT INTO role_type(role_id, role_type) values (80, "hacker");
INSERT INTO role_type(role_id, role_type) values (81, "hero");
INSERT INTO role_type(role_id, role_type) values (81, "hacker");
INSERT INTO role_type(role_id, role_type) values (82, "hero");
INSERT INTO role_type(role_id, role_type) values (82, "hacker");
INSERT INTO role_type(role_id, role_type) values (83, "hero");
INSERT INTO role_type(role_id, role_type) values (83, "hacker");
INSERT INTO role_type(role_id, role_type) values (84, "hero");
INSERT INTO role_type(role_id, role_type) values (84, "assassin");
INSERT INTO role_type(role_id, role_type) values (85, "hero");
INSERT INTO role_type(role_id, role_type) values (85, "assassin");
INSERT INTO role_type(role_id, role_type) values (86, "hero");
INSERT INTO role_type(role_id, role_type) values (86, "assassin");
INSERT INTO role_type(role_id, role_type) values (87, "hero");
INSERT INTO role_type(role_id, role_type) values (87, "assassin");
INSERT INTO role_type(role_id, role_type) values (88, "playboy");
INSERT INTO role_type(role_id, role_type) values (88, "billionaire");
INSERT INTO role_type(role_id, role_type) values (89, "hero");
INSERT INTO role_type(role_id, role_type) values (89, "superhero");
INSERT INTO role_type(role_id, role_type) values (90, "butler");
INSERT INTO role_type(role_id, role_type) values (91, "inventor");
INSERT INTO role_type(role_id, role_type) values (92, "detective");
INSERT INTO role_type(role_id, role_type) values (93, "playboy");
INSERT INTO role_type(role_id, role_type) values (93, "billionaire");
INSERT INTO role_type(role_id, role_type) values (94, "butler");
INSERT INTO role_type(role_id, role_type) values (95, "inventor");
INSERT INTO role_type(role_id, role_type) values (96, "detective");
INSERT INTO role_type(role_id, role_type) values (97, "villain");
INSERT INTO role_type(role_id, role_type) values (98, "playboy");
INSERT INTO role_type(role_id, role_type) values (98, "billionaire");
INSERT INTO role_type(role_id, role_type) values (99, "hero");
INSERT INTO role_type(role_id, role_type) values (99, "superhero");
INSERT INTO role_type(role_id, role_type) values (100, "butler");
INSERT INTO role_type(role_id, role_type) values (101, "inventor");
INSERT INTO role_type(role_id, role_type) values (102, "detective");
INSERT INTO role_type(role_id, role_type) values (103, "villain");
INSERT INTO role_type(role_id, role_type) values (104, "assassin");
INSERT INTO role_type(role_id, role_type) values (105, "hero");
INSERT INTO role_type(role_id, role_type) values (105, "superhero");
INSERT INTO role_type(role_id, role_type) values (106, "assassin");
INSERT INTO role_type(role_id, role_type) values (107, "hero");
INSERT INTO role_type(role_id, role_type) values (107, "superhero");
INSERT INTO role_type(role_id, role_type) values (108, "assassin");
INSERT INTO role_type(role_id, role_type) values (109, "hero");
INSERT INTO role_type(role_id, role_type) values (109, "superhero");
INSERT INTO role_type(role_id, role_type) values (110, "mutant");
INSERT INTO role_type(role_id, role_type) values (111, "hero");
INSERT INTO role_type(role_id, role_type) values (111, "superhero");
INSERT INTO role_type(role_id, role_type) values (112, "astronaut");
INSERT INTO role_type(role_id, role_type) values (112, "hero");
INSERT INTO role_type(role_id, role_type) values (113, "scientist");
INSERT INTO role_type(role_id, role_type) values (113, "professor");
INSERT INTO role_type(role_id, role_type) values (114, "astronaut");
INSERT INTO role_type(role_id, role_type) values (115, "scientist");
INSERT INTO role_type(role_id, role_type) values (115, "hero");
INSERT INTO role_type(role_id, role_type) values (116, "playboy");
INSERT INTO role_type(role_id, role_type) values (116, "billionaire");
INSERT INTO role_type(role_id, role_type) values (117, "hero");
INSERT INTO role_type(role_id, role_type) values (117, "superhero");
INSERT INTO role_type(role_id, role_type) values (118, "villain");
INSERT INTO role_type(role_id, role_type) values (118, "CEO");
INSERT INTO role_type(role_id, role_type) values (119, "god");
INSERT INTO role_type(role_id, role_type) values (119, "hero");
INSERT INTO role_type(role_id, role_type) values (119, "superhero");
INSERT INTO role_type(role_id, role_type) values (120, "god");
INSERT INTO role_type(role_id, role_type) values (138, "god");
INSERT INTO role_type(role_id, role_type) values (177, "god");

INSERT INTO role_type(role_id, role_type) values (121, "soldier");

INSERT INTO role_type(role_id, role_type) values (122, "hero");
INSERT INTO role_type(role_id, role_type) values (122, "superhero");

INSERT INTO role_type(role_id, role_type) values (123, "villain");

INSERT INTO role_type(role_id, role_type) values (124, "god");
INSERT INTO role_type(role_id, role_type) values (124, "hero");
INSERT INTO role_type(role_id, role_type) values (124, "superhero");

INSERT INTO role_type(role_id, role_type) values (125, "soldier");

INSERT INTO role_type(role_id, role_type) values (126, "hero");
INSERT INTO role_type(role_id, role_type) values (126, "superhero");

INSERT INTO role_type(role_id, role_type) values (127, "hero");
INSERT INTO role_type(role_id, role_type) values (127, "superhero");

INSERT INTO role_type(role_id, role_type) values (128, "playboy");
INSERT INTO role_type(role_id, role_type) values (128, "billionaire");

INSERT INTO role_type(role_id, role_type) values (129, "scientist");
INSERT INTO role_type(role_id, role_type) values (129, "hero");

INSERT INTO role_type(role_id, role_type) values (130, "archer");
INSERT INTO role_type(role_id, role_type) values (130, "hero");
INSERT INTO role_type(role_id, role_type) values (130, "superhero");

INSERT INTO role_type(role_id, role_type) values (131, "hero");

INSERT INTO role_type(role_id, role_type) values (132, "spy");
INSERT INTO role_type(role_id, role_type) values (132, "hero");

INSERT INTO role_type(role_id, role_type) values (133, "spy");
INSERT INTO role_type(role_id, role_type) values (134, "hero");
INSERT INTO role_type(role_id, role_type) values (134, "superhero");

INSERT INTO role_type(role_id, role_type) values (142, "thief");
INSERT INTO role_type(role_id, role_type) values (142, "hero");

INSERT INTO role_type(role_id, role_type) values (143, "raccoon");
INSERT INTO role_type(role_id, role_type) values (143, "hero");

INSERT INTO role_type(role_id, role_type) values (169, "raccoon");
INSERT INTO role_type(role_id, role_type) values (169, "hero");

INSERT INTO role_type(role_id, role_type) values (193, "villain");
INSERT INTO role_type(role_id, role_type) values (210, "villain");

INSERT INTO role_type(role_id, role_type) values (242, "raccoon");
INSERT INTO role_type(role_id, role_type) values (242, "hero");

INSERT INTO role_type(role_id, role_type) values (197, "pilot");
INSERT INTO role_type(role_id, role_type) values (209, "pilot");
INSERT INTO role_type(role_id, role_type) values (244, "pilot");

INSERT INTO role_type(role_id, role_type) values (198, "hero");
INSERT INTO role_type(role_id, role_type) values (198, "superhero");

INSERT INTO role_type(role_id, role_type) values (229, "doctor");
INSERT INTO role_type(role_id, role_type) values (232, "doctor");

INSERT INTO role_type(role_id, role_type) values (228, "hero");
INSERT INTO role_type(role_id, role_type) values (228, "magician");
INSERT INTO role_type(role_id, role_type) values (228, "superhero");

INSERT INTO role_type(role_id, role_type) values (165, "professor");
INSERT INTO role_type(role_id, role_type) values (165, "scientist");


INSERT INTO role_type(role_id, role_type) values (163, "villain");

INSERT INTO role_type(role_id, role_type) values (164, "thief");
INSERT INTO role_type(role_id, role_type) values (166, "thief");

INSERT INTO role_type(role_id, role_type) values (167, "CEO");

INSERT INTO role_type(role_id, role_type) values (171, "villain");

INSERT INTO role_type(role_id, role_type) values (178, "villain");
INSERT INTO role_type(role_id, role_type) values (178, "god");

INSERT INTO role_type(role_id, role_type) values (180, "hero");
INSERT INTO role_type(role_id, role_type) values (180, "king");
INSERT INTO role_type(role_id, role_type) values (180, "superhero");

INSERT INTO role_type(role_id, role_type) values (181, "villain");

INSERT INTO role_type(role_id, role_type) values (231, "hero");
INSERT INTO role_type(role_id, role_type) values (231, "magician");
INSERT INTO role_type(role_id, role_type) values (231, "superhero");

INSERT INTO role_type(role_id, role_type) values (235, "scientist");
INSERT INTO role_type(role_id, role_type) values (247, "scientist");

INSERT INTO role_type(role_id, role_type) values (240, "scientist");
INSERT INTO role_type(role_id, role_type) values (240, "hero");
INSERT INTO role_type(role_id, role_type) values (240, "superhero");

INSERT INTO role_type(role_id, role_type) values (245, "hero");
INSERT INTO role_type(role_id, role_type) values (245, "superhero");

INSERT INTO role_type(role_id, role_type) values (246, "hero");
INSERT INTO role_type(role_id, role_type) values (246, "superhero");


INSERT INTO role_type(role_id, role_type) values (168, "thief");
INSERT INTO role_type(role_id, role_type) values (168, "hero");

INSERT INTO role_type(role_id, role_type) values (241, "thief");
INSERT INTO role_type(role_id, role_type) values (241, "hero");

INSERT INTO role_type(role_id, role_type) values (144, "tree");
INSERT INTO role_type(role_id, role_type) values (144, "hero");

INSERT INTO role_type(role_id, role_type) values (170, "tree");
INSERT INTO role_type(role_id, role_type) values (170, "hero");

INSERT INTO role_type(role_id, role_type) values (243, "tree");
INSERT INTO role_type(role_id, role_type) values (243, "hero");

INSERT INTO role_type(role_id, role_type) values (154, "spy");
INSERT INTO role_type(role_id, role_type) values (155, "hero");
INSERT INTO role_type(role_id, role_type) values (155, "superhero");

INSERT INTO role_type(role_id, role_type) values (154, "thief");

INSERT INTO role_type(role_id, role_type) values (175, "thief");
INSERT INTO role_type(role_id, role_type) values (175, "pilot");

INSERT INTO role_type(role_id, role_type) values (194, "thief");
INSERT INTO role_type(role_id, role_type) values (211, "thief");
INSERT INTO role_type(role_id, role_type) values (237, "thief");

INSERT INTO role_type(role_id, role_type) values (216, "bodyguard");

INSERT INTO role_type(role_id, role_type) values (219, "assassin");

INSERT INTO role_type(role_id, role_type) values (157, "hero");
INSERT INTO role_type(role_id, role_type) values (157, "superhero");

INSERT INTO role_type(role_id, role_type) values (158, "scientist");
INSERT INTO role_type(role_id, role_type) values (158, "inventor");

INSERT INTO role_type(role_id, role_type) values (196, "scientist");
INSERT INTO role_type(role_id, role_type) values (196, "inventor");

INSERT INTO role_type(role_id, role_type) values (230, "villain");
INSERT INTO role_type(role_id, role_type) values (230, "CEO");

INSERT INTO role_type(role_id, role_type) values (234, "villain");
INSERT INTO role_type(role_id, role_type) values (234, "butcher");

INSERT INTO role_type(role_id, role_type) values (236, "scientist");
INSERT INTO role_type(role_id, role_type) values (236, "inventor");

INSERT INTO role_type(role_id, role_type) values (239, "scientist");
INSERT INTO role_type(role_id, role_type) values (239, "inventor");

INSERT INTO role_type(role_id, role_type) values (195, "hero");
INSERT INTO role_type(role_id, role_type) values (195, "superhero");

INSERT INTO role_type(role_id, role_type) values (212, "hero");
INSERT INTO role_type(role_id, role_type) values (212, "superhero");

INSERT INTO role_type(role_id, role_type) values (238, "hero");
INSERT INTO role_type(role_id, role_type) values (238, "superhero");

INSERT INTO role_type(role_id, role_type) values (161, "spy");

INSERT INTO role_type(role_id, role_type) values (191, "spy");
INSERT INTO role_type(role_id, role_type) values (192, "hero");
INSERT INTO role_type(role_id, role_type) values (192, "superhero");

INSERT INTO role_type(role_id, role_type) values (217, "hero");
INSERT INTO role_type(role_id, role_type) values (217, "superhero");
INSERT INTO role_type(role_id, role_type) values (218, "spy");

INSERT INTO role_type(role_id, role_type) values (141, "spy");
INSERT INTO role_type(role_id, role_type) values (141, "hero");

INSERT INTO role_type(role_id, role_type) values (153, "spy");
INSERT INTO role_type(role_id, role_type) values (153, "hero");

INSERT INTO role_type(role_id, role_type) values (162, "spy");
INSERT INTO role_type(role_id, role_type) values (162, "hero");

INSERT INTO role_type(role_id, role_type) values (190, "spy");
INSERT INTO role_type(role_id, role_type) values (190, "hero");

INSERT INTO role_type(role_id, role_type) values (199, "spy");
INSERT INTO role_type(role_id, role_type) values (199, "hero");

INSERT INTO role_type(role_id, role_type) values (208, "spy");
INSERT INTO role_type(role_id, role_type) values (208, "hero");

INSERT INTO role_type(role_id, role_type) values (215, "spy");
INSERT INTO role_type(role_id, role_type) values (215, "hero");

INSERT INTO role_type(role_id, role_type) values (135, "hero");
INSERT INTO role_type(role_id, role_type) values (135, "superhero");

INSERT INTO role_type(role_id, role_type) values (149, "hero");
INSERT INTO role_type(role_id, role_type) values (149, "superhero");

INSERT INTO role_type(role_id, role_type) values (186, "hero");
INSERT INTO role_type(role_id, role_type) values (186, "superhero");

INSERT INTO role_type(role_id, role_type) values (203, "hero");
INSERT INTO role_type(role_id, role_type) values (203, "superhero");

INSERT INTO role_type(role_id, role_type) values (136, "playboy");
INSERT INTO role_type(role_id, role_type) values (136, "billionaire");

INSERT INTO role_type(role_id, role_type) values (148, "playboy");
INSERT INTO role_type(role_id, role_type) values (148, "billionaire");

INSERT INTO role_type(role_id, role_type) values (174, "playboy");
INSERT INTO role_type(role_id, role_type) values (174, "billionaire");

INSERT INTO role_type(role_id, role_type) values (185, "playboy");
INSERT INTO role_type(role_id, role_type) values (185, "billionaire");

INSERT INTO role_type(role_id, role_type) values (204, "playboy");
INSERT INTO role_type(role_id, role_type) values (204, "billionaire");

INSERT INTO role_type(role_id, role_type) values (150, "scientist");
INSERT INTO role_type(role_id, role_type) values (150, "hero");

INSERT INTO role_type(role_id, role_type) values (179, "scientist");
INSERT INTO role_type(role_id, role_type) values (179, "hero");

INSERT INTO role_type(role_id, role_type) values (187, "scientist");
INSERT INTO role_type(role_id, role_type) values (187, "hero");

INSERT INTO role_type(role_id, role_type) values (205, "scientist");
INSERT INTO role_type(role_id, role_type) values (205, "hero");

INSERT INTO role_type(role_id, role_type) values (151, "archer");
INSERT INTO role_type(role_id, role_type) values (151, "hero");
INSERT INTO role_type(role_id, role_type) values (151, "superhero");

INSERT INTO role_type(role_id, role_type) values (189, "archer");
INSERT INTO role_type(role_id, role_type) values (189, "hero");
INSERT INTO role_type(role_id, role_type) values (189, "superhero");

INSERT INTO role_type(role_id, role_type) values (207, "archer");
INSERT INTO role_type(role_id, role_type) values (207, "hero");
INSERT INTO role_type(role_id, role_type) values (207, "superhero");

INSERT INTO role_type(role_id, role_type) values (131, "spy");

INSERT INTO role_type(role_id, role_type) values (152, "spy");

INSERT INTO role_type(role_id, role_type) values (188, "spy");

INSERT INTO role_type(role_id, role_type) values (206, "spy");

INSERT INTO role_type(role_id, role_type) values (137, "god");
INSERT INTO role_type(role_id, role_type) values (137, "hero");
INSERT INTO role_type(role_id, role_type) values (137, "superhero");

INSERT INTO role_type(role_id, role_type) values (145, "god");
INSERT INTO role_type(role_id, role_type) values (145, "hero");
INSERT INTO role_type(role_id, role_type) values (145, "superhero");

INSERT INTO role_type(role_id, role_type) values (176, "god");
INSERT INTO role_type(role_id, role_type) values (176, "hero");
INSERT INTO role_type(role_id, role_type) values (176, "superhero");

INSERT INTO role_type(role_id, role_type) values (200, "god");
INSERT INTO role_type(role_id, role_type) values (200, "hero");
INSERT INTO role_type(role_id, role_type) values (200, "superhero");

INSERT INTO role_type(role_id, role_type) values (233, "god");
INSERT INTO role_type(role_id, role_type) values (233, "hero");
INSERT INTO role_type(role_id, role_type) values (233, "superhero");

INSERT INTO role_type(role_id, role_type) values (172, "scientist");
INSERT INTO role_type(role_id, role_type) values (172, "student");

INSERT INTO role_type(role_id, role_type) values (213, "scientist");
INSERT INTO role_type(role_id, role_type) values (213, "student");

INSERT INTO role_type(role_id, role_type) values (220, "hero");
INSERT INTO role_type(role_id, role_type) values (220, "superhero");

INSERT INTO role_type(role_id, role_type) values (221, "hero");

INSERT INTO role_type(role_id, role_type) values (222, "hero");
INSERT INTO role_type(role_id, role_type) values (222, "alien");
INSERT INTO role_type(role_id, role_type) values (222, "superhero");

INSERT INTO role_type(role_id, role_type) values (223, "hero");
INSERT INTO role_type(role_id, role_type) values (223, "alien");
INSERT INTO role_type(role_id, role_type) values (223, "superhero");

INSERT INTO role_type(role_id, role_type) values (224, "hero");
INSERT INTO role_type(role_id, role_type) values (224, "alien");
INSERT INTO role_type(role_id, role_type) values (224, "superhero");

INSERT INTO role_type(role_id, role_type) values (225, "hero");
INSERT INTO role_type(role_id, role_type) values (225, "villain");
INSERT INTO role_type(role_id, role_type) values (225, "alien");
INSERT INTO role_type(role_id, role_type) values (225, "superhero");

INSERT INTO role_type(role_id, role_type) values (226, "scientist");
INSERT INTO role_type(role_id, role_type) values (226, "student");

INSERT INTO role_type(role_id, role_type) values (173, "hero");
INSERT INTO role_type(role_id, role_type) values (173, "superhero");

INSERT INTO role_type(role_id, role_type) values (214, "hero");
INSERT INTO role_type(role_id, role_type) values (214, "superhero");

INSERT INTO role_type(role_id, role_type) values (227, "hero");
INSERT INTO role_type(role_id, role_type) values (227, "superhero");

INSERT INTO role_type(role_id, role_type) values (248, "hero");
INSERT INTO role_type(role_id, role_type) values (248, "detective");

INSERT INTO franchises(name, studio) values ("Marvel Cinematic Universe", "Marvel Studios");
INSERT INTO franchises(name, studio) values ("James Bond", "United Pictures");
INSERT INTO franchises(name, studio) values ("DC Extended Universe", "Warner Bros.");
INSERT INTO franchises(name, studio) values ("Batman", "Warner Pictures");
INSERT INTO franchises(name, studio) values ("Knives Out", "Lionsgate");
INSERT INTO franchises(name, studio) values ("John Wick", "Lionsgate");
INSERT INTO franchises(name, studio) values ("Jason Bourne", "Universal Pictures");
INSERT INTO franchises(name, studio) values ("Deadpool", "Sony Pictures");
INSERT INTO franchises(name, studio) values ("The Matrix", "Warner Bros.");
INSERT INTO franchises(name, studio) values ("The Equalizer", "Sony Pictures.");
INSERT INTO franchises(name, studio) values ("Sherlock Holmes", "Warner Bros.");


INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (1, 2, 1);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (2, 2, 2);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (3, 2, 3);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (4, 2, 4);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (5, 2, 5);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (6, 2, 6);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (7, 2, 7);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (8, 2, 8);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (9, 2, 9);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (10, 2, 10);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (11, 2, 11);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (12, 2, 12);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (13, 2, 13);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (14, 2, 14);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (15, 2, 15);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (16, 2, 16);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (17, 2, 17);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (18, 2, 18);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (19, 2, 19);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (20, 2, 20);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (21, 2, 21);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (22, 2, 22);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (23, 2, 23);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (24, 2, 24);


INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (32, 1, 1);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (70, 1, 2);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (73, 1, 3);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (71, 1, 4);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (72, 1, 5);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (74, 1, 6);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (75, 1, 7);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (76, 1, 8);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (77, 1, 9);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (78, 1, 10);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (79, 1, 11);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (80, 1, 12);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (37, 1, 13);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (81, 1, 14);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (83, 1, 15);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (84, 1, 16);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (85, 1, 17);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (86, 1, 18);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (87, 1, 19);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (88, 1, 20);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (89, 1, 21);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (90, 1, 22);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (91, 1, 23);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (92, 1, 24);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (93, 1, 25);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (94, 1, 26);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (95, 1, 27);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (96, 1, 28);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (97, 1, 29);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (98, 1, 30);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (99, 1, 31);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (100, 1, 32);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (101, 1, 33);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (68, 1, 34);

INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (63, 4, 1);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (64, 4, 2);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (65, 4, 3);

INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (31, 3, 1);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (39, 3, 2);

INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (43, 5, 1);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (44, 5, 2);

INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (46, 6, 1);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (47, 6, 2);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (48, 6, 3);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (49, 6, 4);

INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (50, 7, 1);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (51, 7, 2);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (52, 7, 3);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (53, 7, 4);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (54, 7, 5);

INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (66, 8, 1);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (67, 8, 2);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (68, 8, 3);

INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (55, 9, 1);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (56, 9, 2);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (57, 9, 3);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (58, 9, 4);

INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (60, 10, 1);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (61, 10, 2);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (62, 10, 3);

INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (27, 11, 1);
INSERT INTO franchise_features(feature_id, franchise_id, franchise_number) values (102, 11, 2);


INSERT INTO currencies(currency_name, currency_symbol) values ("US Dollar", "USD");
INSERT INTO currencies(currency_name, currency_symbol) values ("Euro", "EUR");
INSERT INTO currencies(currency_name, currency_symbol) values ("UK Pound", "UKP");
INSERT INTO currencies(currency_name, currency_symbol) values ("Canadian Dollar", "CAD");
INSERT INTO currencies(currency_name, currency_symbol) values ("Australian Dollar", "AUD");

# Bond movie budgets

INSERT INTO budget(feature_id, currency_id, amount) values (1, 1, 1000000);
INSERT INTO budget(feature_id, currency_id, amount) values (2, 1, 2000000);
INSERT INTO budget(feature_id, currency_id, amount) values (3, 1, 3000000);
INSERT INTO budget(feature_id, currency_id, amount) values (4, 1, 9000000);
INSERT INTO budget(feature_id, currency_id, amount) values (5, 1, 9500000);
INSERT INTO budget(feature_id, currency_id, amount) values (6, 1, 8000000);
INSERT INTO budget(feature_id, currency_id, amount) values (7, 1, 7200000);
INSERT INTO budget(feature_id, currency_id, amount) values (8, 1, 7000000);
INSERT INTO budget(feature_id, currency_id, amount) values (9, 1, 7000000);
INSERT INTO budget(feature_id, currency_id, amount) values (10, 1, 14000000);
INSERT INTO budget(feature_id, currency_id, amount) values (11, 1, 31000000);
INSERT INTO budget(feature_id, currency_id, amount) values (12, 1, 28000000);
INSERT INTO budget(feature_id, currency_id, amount) values (13, 1, 27500000);
INSERT INTO budget(feature_id, currency_id, amount) values (14, 1, 30000000);
INSERT INTO budget(feature_id, currency_id, amount) values (15, 1, 40000000);
INSERT INTO budget(feature_id, currency_id, amount) values (16, 1, 42000000);
INSERT INTO budget(feature_id, currency_id, amount) values (17, 1, 60000000);
INSERT INTO budget(feature_id, currency_id, amount) values (18, 1, 110000000);
INSERT INTO budget(feature_id, currency_id, amount) values (19, 1, 135000000);
INSERT INTO budget(feature_id, currency_id, amount) values (20, 1, 142000000);
INSERT INTO budget(feature_id, currency_id, amount) values (21, 1, 102000000);
INSERT INTO budget(feature_id, currency_id, amount) values (22, 1, 230000000);
INSERT INTO budget(feature_id, currency_id, amount) values (23, 1, 200000000);
INSERT INTO budget(feature_id, currency_id, amount) values (24, 1, 245000000);
INSERT INTO budget(feature_id, currency_id, amount) values (25, 1, 250000000);

# INSERT INTO budget(feature_id, currency_id, amount) values (103, 1, 400000000);


# Bond movie domestic grosses

INSERT INTO domestic_gross(feature_id, currency_id, amount) values (1, 1, 16067035);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (2, 1, 24800000);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (3, 1, 51100000);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (4, 1, 63600000);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (5, 1, 43100000);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (6, 1, 22800000);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (7, 1, 43800000);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (8, 1, 35400000);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (9, 1, 21000000);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (10, 1, 46800000);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (11, 1, 70300000);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (12, 1, 54800000);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (13, 1, 67900000);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (14, 1, 50327000);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (15, 1, 51185000);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (16, 1, 34667015);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (17, 1, 106429941);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (18, 1, 125304276);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (19, 1, 126930660);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (20, 1, 160942139);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (21, 1, 167365000);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (22, 1, 169368427);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (23, 1, 304360277);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (24, 1, 200074175);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (25, 1, 160891007);

# Bond movie international grosses

INSERT INTO international_gross(feature_id, currency_id, amount) values (1, 1, 59567035 - 16067035);
INSERT INTO international_gross(feature_id, currency_id, amount) values (2, 1, 78900000 - 24800000);
INSERT INTO international_gross(feature_id, currency_id, amount) values (3, 1, 124900000 - 51100000);
INSERT INTO international_gross(feature_id, currency_id, amount) values (4, 1, 141200000 - 63600000);
INSERT INTO international_gross(feature_id, currency_id, amount) values (5, 1, 111600000 - 43100000);
INSERT INTO international_gross(feature_id, currency_id, amount) values (6, 1, 82000000 - 22800000);
INSERT INTO international_gross(feature_id, currency_id, amount) values (7, 1, 115999985 - 43800000);
INSERT INTO international_gross(feature_id, currency_id, amount) values (8, 1, 161800000 - 35400000);
INSERT INTO international_gross(feature_id, currency_id, amount) values (9, 1, 97600000 - 21000000);
INSERT INTO international_gross(feature_id, currency_id, amount) values (10, 1, 185400000 - 46800000);
INSERT INTO international_gross(feature_id, currency_id, amount) values (11, 1, 210300000 - 70300000);
INSERT INTO international_gross(feature_id, currency_id, amount) values (12, 1, 195300000 - 54800000);
INSERT INTO international_gross(feature_id, currency_id, amount) values (13, 1, 187500000 - 67900000);
INSERT INTO international_gross(feature_id, currency_id, amount) values (14, 1, 152627960 - 50327000);
INSERT INTO international_gross(feature_id, currency_id, amount) values (15, 1, 191199996 - 51185000);
INSERT INTO international_gross(feature_id, currency_id, amount) values (16, 1, 156167015 - 34667015);
INSERT INTO international_gross(feature_id, currency_id, amount) values (17, 1, 356429933 - 106429941);
INSERT INTO international_gross(feature_id, currency_id, amount) values (18, 1, 339504276 - 125304276);
INSERT INTO international_gross(feature_id, currency_id, amount) values (19, 1, 361730600 - 126930660);
INSERT INTO international_gross(feature_id, currency_id, amount) values (20, 1, 431942139 - 160942139);
INSERT INTO international_gross(feature_id, currency_id, amount) values (21, 1, 594420216 - 167365000);
INSERT INTO international_gross(feature_id, currency_id, amount) values (22, 1, 591692078 - 169368427);
INSERT INTO international_gross(feature_id, currency_id, amount) values (23, 1, 1110526981 - 304360277);
INSERT INTO international_gross(feature_id, currency_id, amount) values (24, 1, 879077344 - 200074175);
INSERT INTO international_gross(feature_id, currency_id, amount) values (25, 1, 758929771 - 160891007);


# The Matrix

INSERT INTO budget(feature_id, currency_id, amount) values (55, 1, 65000000);
INSERT INTO budget(feature_id, currency_id, amount) values (56, 1, 150000000);
INSERT INTO budget(feature_id, currency_id, amount) values (57, 1, 150000000);
INSERT INTO budget(feature_id, currency_id, amount) values (58, 1, 190000000);


INSERT INTO domestic_gross(feature_id, currency_id, amount) values (55, 1, 173993387);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (56, 1, 281553689);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (57, 1, 139270910);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (58, 1, 40463197);

INSERT INTO international_gross(feature_id, currency_id, amount) values (55, 1, 291980811);
INSERT INTO international_gross(feature_id, currency_id, amount) values (56, 1, 457023240);
INSERT INTO international_gross(feature_id, currency_id, amount) values (57, 1, 288029350);
INSERT INTO international_gross(feature_id, currency_id, amount) values (58, 1, 118734558);

# The Equalizer

INSERT INTO budget(feature_id, currency_id, amount) values (60, 1, 55000000);
INSERT INTO budget(feature_id, currency_id, amount) values (61, 1, 77000000);
INSERT INTO budget(feature_id, currency_id, amount) values (62, 1,  85000000);


INSERT INTO domestic_gross(feature_id, currency_id, amount) values (60, 1, 101530738);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (61, 1, 102084362);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (62, 1,  92373751);

INSERT INTO international_gross(feature_id, currency_id, amount) values (60, 1, 91372886);
INSERT INTO international_gross(feature_id, currency_id, amount) values (61, 1, 88291819);
INSERT INTO international_gross(feature_id, currency_id, amount) values (62, 1, 93312813);

# Jason Bourne

INSERT INTO budget(feature_id, currency_id, amount) values (50, 1, 60000000);
INSERT INTO budget(feature_id, currency_id, amount) values (51, 1, 85000000);
INSERT INTO budget(feature_id, currency_id, amount) values (52, 1, 130000000);
INSERT INTO budget(feature_id, currency_id, amount) values (53, 1, 125000000);
INSERT INTO budget(feature_id, currency_id, amount) values (54, 1, 120000000);


INSERT INTO domestic_gross(feature_id, currency_id, amount) values (50, 1, 121468960);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (51, 1, 176087450);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (52, 1, 227471070);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (53, 1, 113203870);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (54, 1, 162192920);

INSERT INTO international_gross(feature_id, currency_id, amount) values (50, 1, 92888411);
INSERT INTO international_gross(feature_id, currency_id, amount) values (51, 1, 134913674);
INSERT INTO international_gross(feature_id, currency_id, amount) values (52, 1, 216572326);
INSERT INTO international_gross(feature_id, currency_id, amount) values (53, 1, 167152050);
INSERT INTO international_gross(feature_id, currency_id, amount) values (54, 1, 253975396);

# MCU movies

INSERT INTO budget(feature_id, currency_id, amount) values (32, 1, 186000000);
INSERT INTO budget(feature_id, currency_id, amount) values (70, 1, 137500000);
INSERT INTO budget(feature_id, currency_id, amount) values (73, 1, 170000000);
INSERT INTO budget(feature_id, currency_id, amount) values (71, 1, 150000000);
INSERT INTO budget(feature_id, currency_id, amount) values (72, 1, 140000000);
INSERT INTO budget(feature_id, currency_id, amount) values (74, 1, 225000000);
INSERT INTO budget(feature_id, currency_id, amount) values (75, 1, 200000000);
INSERT INTO budget(feature_id, currency_id, amount) values (76, 1, 150000000);
INSERT INTO budget(feature_id, currency_id, amount) values (77, 1, 170000000);
INSERT INTO budget(feature_id, currency_id, amount) values (78, 1, 170000000);
INSERT INTO budget(feature_id, currency_id, amount) values (79, 1, 365000000);
INSERT INTO budget(feature_id, currency_id, amount) values (80, 1, 130000000);
INSERT INTO budget(feature_id, currency_id, amount) values (37, 1, 250000000);
INSERT INTO budget(feature_id, currency_id, amount) values (81, 1, 165000000);
INSERT INTO budget(feature_id, currency_id, amount) values (83, 1, 200000000);
INSERT INTO budget(feature_id, currency_id, amount) values (84, 1, 175000000);
INSERT INTO budget(feature_id, currency_id, amount) values (85, 1, 180000000);
INSERT INTO budget(feature_id, currency_id, amount) values (86, 1, 200000000);
INSERT INTO budget(feature_id, currency_id, amount) values (87, 1, 300000000);
INSERT INTO budget(feature_id, currency_id, amount) values (88, 1, 130000000);
INSERT INTO budget(feature_id, currency_id, amount) values (89, 1, 175000000);
INSERT INTO budget(feature_id, currency_id, amount) values (90, 1, 400000000);
INSERT INTO budget(feature_id, currency_id, amount) values (91, 1, 160000000);
INSERT INTO budget(feature_id, currency_id, amount) values (92, 1, 200000000);
INSERT INTO budget(feature_id, currency_id, amount) values (93, 1, 150000000);
INSERT INTO budget(feature_id, currency_id, amount) values (94, 1, 200000000);
INSERT INTO budget(feature_id, currency_id, amount) values (95, 1, 200000000);
INSERT INTO budget(feature_id, currency_id, amount) values (96, 1, 250000000);
INSERT INTO budget(feature_id, currency_id, amount) values (97, 1, 250000000);
INSERT INTO budget(feature_id, currency_id, amount) values (98, 1, 250000000);
INSERT INTO budget(feature_id, currency_id, amount) values (99, 1, 200000000);
INSERT INTO budget(feature_id, currency_id, amount) values (100, 1, 250000000);
INSERT INTO budget(feature_id, currency_id, amount) values (101, 1, 274800000);


INSERT INTO domestic_gross(feature_id, currency_id, amount) values (32, 1, 318604126);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (70, 1, 134806913);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (73, 1, 312433331);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (71, 1, 181030624);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (72, 1, 176654505);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (74, 1, 623357910);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (75, 1, 408992272);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (76, 1, 206362140);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (77, 1, 259746958);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (78, 1, 333714112);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (79, 1, 459005868);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (80, 1, 180202163);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (37, 1, 232641920);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (81, 1, 408084349);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (83, 1, 389613101);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (84, 1, 334201140);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (85, 1, 315058289);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (86, 1, 700059566);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (87, 1, 678815482);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (88, 1, 216648740);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (89, 1, 426829839);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (90, 1, 858373000);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (91, 1, 390535085);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (92, 1, 183651655);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (93, 1, 224543292);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (94, 1, 164870264);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (95, 1, 814115070);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (96, 1, 411331607);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (97, 1, 343256830);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (98, 1, 453829080);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (99, 1, 214506090);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (100, 1, 358995815);
INSERT INTO domestic_gross(feature_id, currency_id, amount) values (101, 1,  84500223);

INSERT INTO international_gross(feature_id, currency_id, amount) values (32, 1, 585171547 - 318604126);
INSERT INTO international_gross(feature_id, currency_id, amount) values (70, 1, 265573859 - 134806913);
INSERT INTO international_gross(feature_id, currency_id, amount) values (73, 1, 621156389 - 312433331);
INSERT INTO international_gross(feature_id, currency_id, amount) values (71, 1, 449326618 - 181030624);
INSERT INTO international_gross(feature_id, currency_id, amount) values (72, 1, 370569776 - 176654505);
INSERT INTO international_gross(feature_id, currency_id, amount) values (74, 1, 1515100211 - 623357910);
INSERT INTO international_gross(feature_id, currency_id, amount) values (75, 1, 1215392272 - 408992272);
INSERT INTO international_gross(feature_id, currency_id, amount) values (76, 1, 644602516 - 206362140);
INSERT INTO international_gross(feature_id, currency_id, amount) values (77, 1, 714401889 - 259746958);
INSERT INTO international_gross(feature_id, currency_id, amount) values (78, 1, 770882395 - 333714112);
INSERT INTO international_gross(feature_id, currency_id, amount) values (79, 1, 1395316979 - 459005868);
INSERT INTO international_gross(feature_id, currency_id, amount) values (80, 1, 518858449 - 180202163);
INSERT INTO international_gross(feature_id, currency_id, amount) values (37, 1, 676343174 - 232641920);
INSERT INTO international_gross(feature_id, currency_id, amount) values (81, 1, 1151899586 - 408084349);
INSERT INTO international_gross(feature_id, currency_id, amount) values (83, 1, 869087963 - 389613101);
INSERT INTO international_gross(feature_id, currency_id, amount) values (84, 1, 878271291 - 334201140);
INSERT INTO international_gross(feature_id, currency_id, amount) values (85, 1, 850482778 - 315058289);
INSERT INTO international_gross(feature_id, currency_id, amount) values (86, 1, 1336494320 - 700059566);
INSERT INTO international_gross(feature_id, currency_id, amount) values (87, 1, 2048359754 - 678815482);
INSERT INTO international_gross(feature_id, currency_id, amount) values (88, 1, 623144660 - 216648740);
INSERT INTO international_gross(feature_id, currency_id, amount) values (89, 1, 1129576094 - 426829839);
INSERT INTO international_gross(feature_id, currency_id, amount) values (90, 1, 2788912285 - 858373000);
INSERT INTO international_gross(feature_id, currency_id, amount) values (91, 1, 1132107522 - 390535085);
INSERT INTO international_gross(feature_id, currency_id, amount) values (92, 1, 379751131 - 183651655);
INSERT INTO international_gross(feature_id, currency_id, amount) values (93, 1, 432224634 - 224543292);
INSERT INTO international_gross(feature_id, currency_id, amount) values (94, 1, 401731759 - 164870264);
INSERT INTO international_gross(feature_id, currency_id, amount) values (95, 1, 1907836254 - 814115070);
INSERT INTO international_gross(feature_id, currency_id, amount) values (96, 1, 952224986 - 411331607);
INSERT INTO international_gross(feature_id, currency_id, amount) values (97, 1, 760928081 - 343256830);
INSERT INTO international_gross(feature_id, currency_id, amount) values (98, 1, 853985546 - 453829080);
INSERT INTO international_gross(feature_id, currency_id, amount) values (99, 1, 463635303 - 214506090);
INSERT INTO international_gross(feature_id, currency_id, amount) values (100, 1, 845468744 - 358995815);
INSERT INTO international_gross(feature_id, currency_id, amount) values (101, 1, 199706250 - 84500223);


-- release_dates
INSERT INTO feature_releases (feature_id, release_date, is_limited_release, is_streaming_release) VALUES 
(1, '1962-05-08', false, false),
(2, '1963-04-08', false, false),
(3, '1964-12-22', false, false),
(4, '1965-12-21', false, false),
(5, '1967-06-13', false, false),
(6, '1969-12-18', false, false),
(7, '1971-12-17', false, false),
(8, '1973-06-27', false, false),
(9, '1974-12-20', false, false),
(10, '1977-08-03', false, false),
(11, '1979-06-29', false, false),
(12, '1981-06-26', false, false),
(13, '1983-06-10', false, false),
(14, '1985-05-24', false, false),
(15, '1987-07-31', false, false),
(16, '1989-07-14', false, false),
(17, '1995-11-17', false, false),
(18, '1997-12-19', false, false),
(19, '1999-11-19', false, false),
(20, '2002-11-22', false, false),
(21, '2006-11-17', false, false),
(22, '2008-11-14', false, false),
(23, '2012-11-09', false, false),
(24, '2015-11-06', false, false),
(25, '2021-10-08', false, false),
(26, '2010-07-25', false, false),
(27, '2009-12-25', false, false),
(28, '2020-11-04', false, false),
(29, '2018-03-23', false, false),
(30, '2018-09-19', false, false),
(31, '2013-06-14', false, false),
(32, '2008-05-02', false, false),
(33, '1938-11-23', false, false),
(34, '2010-05-14', false, false),
(35, '1991-06-14', false, false),
(36, '1976-12-12', false, false),
(37, '2016-11-04', false, false),
(38, '2006-06-28', false, false),
(39, '2016-03-25', false, false),
(40, '2010-10-01', false, false),
(41, '2013-02-01', false, false),
(42, '2014-11-28', false, false),
(43, '2019-11-27', false, false),
(44, '2022-12-23', false, false),
(45, '1967-04-17', false, false),
(46, '2014-10-24', false, false),
(47, '2017-02-10', false, false),
(48, '2019-05-17', false, false),
(49, '2023-03-24', false, false),
(50, '2002-06-14', false, false),
(51, '2004-07-23', false, false),
(52, '2007-08-03', false, false),
(53, '2012-08-10', false, false),
(54, '2016-07-29', false, false),
(55, '1999-03-31', false, false),
(56, '2003-05-15', false, false),
(57, '2003-11-05', false, false),
(58, '2021-12-22', false, false),
(59, '1985-09-18', false, false),
(60, '2014-08-20', false, false),
(61, '2018-07-20', false, false),
(62, '2023-09-01', false, false),
(63, '2005-06-15', false, false),
(64, '2008-07-18', false, false),
(65, '2012-07-20', false, false),
(66, '2016-02-12', false, false),
(67, '2018-05-18', false, false),
(68, '2024-04-01', false, false),
(69, '2014-11-07', false, false),
(70, '2008-06-13', false, false),
(71, '2010-05-07', false, false),
(72, '2011-05-06', false, false),
(73, '2011-07-22', false, false),
(74, '2012-05-04', false, false),
(75, '2013-05-03', false, false),
(76, '2013-11-08', false, false),
(77, '2014-03-28', false, false),
(78, '2014-08-01', false, false),
(79, '2015-04-29', false, false),
(80, '2015-07-17', false, false),
(81, '2016-04-12', false, false),
(82, '2010-07-16', false, false),
(83, '2017-05-05', false, false),
(84, '2017-07-07', false, false),
(85, '2017-11-03', false, false),
(86, '2018-02-16', false, false),
(87, '2018-04-27', false, false),
(88, '2018-07-06', false, false),
(89, '2019-03-08', false, false),
(90, '2019-04-26', false, false),
(91, '2019-07-02', false, false),
(92, '2021-07-09', false, false),
(93, '2021-09-03', false, false),
(94, '2021-11-05', false, false),
(95, '2021-12-17', false, false),
(96, '2022-05-06', false, false),
(97, '2022-07-08', false, false),
(98, '2022-11-11', false, false),
(99, '2023-02-17', false, false),
(100, '2023-05-05', false, false),
(101, '2023-11-10', false, false),
(102, '2011-12-16', false, false),
(103, '2025-05-23', false, true);

-- plattforms
INSERT INTO platforms (platform_id, platform_name) VALUES (1, 'Netflix');
INSERT INTO platforms (platform_id, platform_name) VALUES (2, 'Amazon Prime');
INSERT INTO platforms (platform_id, platform_name) VALUES (3, 'Disney+');
INSERT INTO platforms (platform_id, platform_name) VALUES (4, 'apple tv');
INSERT INTO platforms (platform_id, platform_name) VALUES (5, 'Fandango');
INSERT INTO platforms (platform_id, platform_name) VALUES (6, 'HBO max');
INSERT INTO platforms (platform_id, platform_name) VALUES (7, 'Paramount+');

-- mapping table
INSERT INTO feature_platforms (feature_id, platform_id) VALUES
(3, 1),
(4, 2),
(5, 3),
(83, 4),
(89, 5),
(95, 6),
(100, 7),
(103, 1),
(103, 2);

-- outlets
INSERT INTO outlets (name, description) VALUES
('The New York Times', 'Prestigious newspaper with film reviews'), -- 1
('Empire', 'British film magazine'),
('Variety', 'Entertainment industry magazine'),
('Rolling Stone', 'Music and pop culture magazine'),
('The Guardian', 'British newspaper with arts coverage'),
('Hollywood Reporter', 'Entertainment industry news'),
('BBC Culture', 'Arts and culture section of BBC'),
('IndieWire', 'Film industry news and reviews'),
('Screen International', 'International film industry magazine'),
('Time Out', 'Global culture and entertainment guide');	-- 10

-- Reviewers (40 critics 
INSERT INTO critic_authors (name, classification, outlet_id, joined_date) VALUES
-- The New York Times Critics
('Manohla Dargis', 'Other', 1, '2004-06-01'), -- 1
('A.O. Scott', 'Other', 1, '2000-01-01'),
('Jeannette Catsoulis', 'Other', 1, '2010-05-15'),
('Elena Solodova', 'Top', 1, '2008-06-02'),
('Richard Lawson', 'Other', 1, '2011-09-01'),
('Clara Yeung', 'Other', 1, '2013-03-22'),
('Michael Reyes', 'Top', 1, '2007-10-10'),
('Daphne Cho', 'Other', 1, '2018-11-05'),
('Louise Tran', 'Other', 1, '2016-08-15'),
('Jasper Lin', 'Other', 1, '2019-02-13'), -- 10

-- Empire Magazine Critics
('Helen O''Hara', 'Top', 2, '2010-05-01'), -- 11
('Chris Hewitt', 'Other', 2, '2015-02-01'),
('Terri White', 'Other', 2, '2018-07-01'),
('Zoe Bede', 'Other', 2, '2018-08-11'),
('Rachel Keane', 'Other', 2, '2014-09-01'),
('Marcus Heller', 'Other', 2, '2016-04-11'),
('Felicity Moore', 'Top', 2, '2012-01-07'),
('Isaac Barlow', 'Other', 2, '2020-05-17'),
('Sophie Lintner', 'Other', 2, '2017-03-08'),
('Alistair Greene', 'Other', 2, '2021-07-29'), -- 20

-- Variety Critics
('Owen Gleiberman', 'Top', 3, '2005-03-01'), -- 21
('Peter Debruge', 'Top', 3, '2008-09-01'),
('Guy Lodge', 'Other', 3, '2016-01-01'),
('Jonas Michel', 'Other', 2, '2018-04-04'),
('Sandra Lee', 'Other', 3, '2011-06-21'),
('Benjamin Hart', 'Other', 3, '2013-10-10'),
('Juliette Vance', 'Top', 3, '2009-02-03'),
('Miguel Alvarez', 'Other', 3, '2017-12-12'),
('Fiona Beck', 'Other', 3, '2020-08-08'),
('Martin Yates', 'Other', 3, '2015-11-25'), -- 30

-- Rolling Stone Critics
('Peter Travers', 'Top', 4, '2002-01-01'), -- 31
('David Fear', 'Other', 4, '2015-06-01'),
('K. Austin Collins', 'Other', 4, '2018-03-01'),
('Terri White', 'Other', 2, '2018-07-01'),
('Dana Rowe', 'Other', 4, '2011-01-09'),
('Brandon Steele', 'Other', 4, '2013-06-14'),
('Eloise Kim', 'Top', 4, '2008-04-19'),
('Nathan Berg', 'Other', 4, '2019-09-20'),
('Tracy Vaughn', 'Other', 4, '2017-03-03'),
('Lukas Feld', 'Other', 4, '2020-12-01'), -- 40

-- The Guardian Critics
('Peter Bradshaw', 'Top', 5, '2003-01-01'), -- 41
('Cath Clarke', 'Other', 5, '2012-04-01'),
('Andrew Pulver', 'Other', 5, '2015-08-01'),
('Laura Moreno', 'Other', 2, '2011-07-28'),
('Isabel North', 'Other', 5, '2011-07-07'),
('Tommy Green', 'Other', 5, '2014-02-28'),
('Elisa Moritz', 'Top', 5, '2009-10-10'),
('Cameron Blake', 'Other', 5, '2016-06-16'),
('Aisha Khan', 'Other', 5, '2018-01-12'),
('Geraldine Wu', 'Other', 5, '2021-05-04'), -- 50

-- Hollywood Reporter Critics
('David Rooney', 'Top', 6, '2007-02-01'), -- 51
('John DeFore', 'Other', 6, '2014-05-01'),
('Leslie Felperin', 'Other', 6, '2018-09-01'),
('Maximilian Pazer', 'Other', 2, '2007-11-03'),
('Adrian Cross', 'Other', 6, '2013-03-03'),
('Claudia Ng', 'Other', 6, '2015-07-18'),
('Oliver Grant', 'Top', 6, '2006-05-05'),
('Naomi Russell', 'Other', 6, '2018-10-30'),
('Ethan Bell', 'Other', 6, '2020-02-02'),
('Saskia Riedl', 'Other', 6, '2019-09-19'), -- 60

-- BBC Culture Critics
('Nicholas Barber', 'Top', 7, '2010-01-01'), -- 61
('Caryn James', 'Other', 7, '2015-03-01'),
('Hannah McGill', 'Other', 7, '2019-06-01'),
('Jonas Knoll', 'Other', 2, '2020-02-02'),
('Harriet Finch', 'Other', 7, '2012-12-12'),
('Louis Grant', 'Top', 7, '2008-08-08'),
('Sinead Murphy', 'Other', 7, '2016-11-21'),
('George Elroy', 'Other', 7, '2020-04-04'),
('Poppy Zhang', 'Other', 7, '2017-05-29'),
('Dominic Ward', 'Other', 7, '2019-01-13'), -- 70

-- IndieWire Critics
('David Ehrlich', 'Top', 8, '2012-07-01'), -- 71
('Kate Erbland', 'Other', 8, '2016-02-01'),
('Eric Kohn', 'Other', 8, '2018-04-01'),
('Wilhelm Schenk', 'Other', 2, '2018-07-01'),
('Emily Nussbaum', 'Top', 8, '2010-01-01'),
('Nathan Silva', 'Other', 8, '2014-04-14'),
('Monica Bell', 'Other', 8, '2017-07-07'),
('Tyrell Jones', 'Other', 8, '2019-09-19'),
('Jasmin Vogt', 'Other', 8, '2016-03-15'),
('Eduardo Ortega', 'Other', 8, '2021-06-06'), -- 80

-- Screen International Critics
('Fionnuala Halligan', 'Top', 9, '2009-01-01'), -- 81
('Tim Grierson', 'Other', 9, '2014-03-01'),
('Wendy Ide', 'Other', 9, '2017-05-01'),
('Paul Bobhouse', 'Other', 2, '2018-07-01'),
('Sophie Allen', 'Other', 9, '2012-02-02'),
('Callum Reid', 'Other', 9, '2015-12-12'),
('Helena Jürgens', 'Top', 9, '2007-07-07'),
('Yasmin Clarke', 'Other', 9, '2018-05-20'),
('Dennis Holm', 'Other', 9, '2020-03-03'),
('Gregor Weber', 'Other', 9, '2016-09-09'), -- 90

-- Time Out Critics
('Dave Calhoun', 'Top', 10, '2008-06-01'), -- 91
('Phil de Semlyen', 'Other', 10, '2013-09-01'),
('Tom Huddleston', 'Other', 10, '2016-11-01'),
('Julius Haenel', 'Other', 2, '2004-08-20'),
('Theo Sharp', 'Other', 10, '2011-08-08'),
('Charlotte Kim', 'Top', 10, '2006-06-06'),
('Rafael Cortez', 'Other', 10, '2014-04-04'),
('Anika Stein', 'Other', 10, '2017-07-17'),
('Benedict Hale', 'Other', 10, '2019-11-11'),
('Lucinda March', 'Other', 10, '2021-01-20'); -- 100


-- critic_reviews
INSERT INTO critic_reviews (feature_id, critic_author_id, critic_review_text, is_positive, original_score, critic_date, url) VALUES
(1, 95, 'A film that is a poignant commentary on life.', False, NULL, '2019-03-21', 'https://example.com/critic/1/95'),
(1, 60, 'An emotional rollercoaster.', True, '4.0', '2019-07-12', 'https://example.com/critic/1/60'),
(1, 90, 'A captivating performance by the lead actor.', True, 'F-', '2019-12-06', 'https://example.com/critic/1/90'),
(1, 94, 'A film that made me laugh.', True, 'D+', '2019-06-02', 'https://example.com/critic/1/94'),
(1, 23, 'A film that is a rollercoaster of emotions.', True, NULL, '2020-06-30', 'https://example.com/critic/1/23'),
(1, 63, 'Surprisingly good!', False, NULL, '2021-06-02', 'https://example.com/critic/1/63'),
(1, 86, 'A film that resonates with contemporary issues.', True, '3.5', '2019-10-07', 'https://example.com/critic/1/86'),
(1, 6, 'A film that made me love.', True, NULL, '2021-04-24', 'https://example.com/critic/1/6'),
(1, 57, 'A film that made me happy.', True, '2.0', '2023-12-12', 'https://example.com/critic/1/57'),
(1, 67, 'A film that feels like a missed opportunity.', False, NULL, '2021-06-26', 'https://example.com/critic/1/67'),
(1, 37, 'A film that made me question.', True, '3.0', '2023-09-22', 'https://example.com/critic/1/37'),
(1, 65, 'I was disappointed.', True, 'C', '2019-10-07', 'https://example.com/critic/1/65'),
(1, 3, 'A film that excels in its character development.', False, '2.5', '2018-07-30', 'https://example.com/critic/1/3'),
(1, 38, 'A film that is a masterclass in pacing.', False, NULL, '2018-07-14', 'https://example.com/critic/1/38'),
(1, 33, 'A film that made me hate.', False, 'B+', '2024-09-24', 'https://example.com/critic/1/33'),
(1, 83, 'A bit too long for my taste.', False, 'F-', '2021-04-22', 'https://example.com/critic/1/83'),
(1, 30, 'A bold reimagining of the original material.', True, '6.5', '2023-02-10', 'https://example.com/critic/1/30'),
(1, 66, 'A film that is both entertaining and thought provoking.', True, '4.0', '2018-01-26', 'https://example.com/critic/1/66'),
(1, 71, 'An emotional rollercoaster.', True, '9.0', '2024-01-02', 'https://example.com/critic/1/71'),
(1, 34, 'A film that demands your attention.', False, '0.5', '2023-09-29', 'https://example.com/critic/1/34'),
(1, 52, 'A bold reimagining of the original material.', True, '3.0', '2024-12-19', 'https://example.com/critic/1/52'),
(1, 26, 'An emotional rollercoaster.', False, '4.0', '2018-05-11', 'https://example.com/critic/1/26'),
(1, 25, 'A film that made me think.', False, '6.5', '2022-03-11', 'https://example.com/critic/1/25'),
(1, 2, 'A film that made me laugh.', False, 'C+', '2024-09-26', 'https://example.com/critic/1/2'),
(1, 11, 'A film that is a visual and auditory delight.', True, '0.5', '2020-10-15', 'https://example.com/critic/1/11'),
(1, 72, 'A film that is both entertaining and thought provoking.', True, 'A', '2020-10-26', 'https://example.com/critic/1/72'),
(1, 9, 'A refreshing take on a classic story.', True, NULL, '2019-11-18', 'https://example.com/critic/1/9'),
(1, 32, 'An emotional rollercoaster.', True, '1.5', '2024-10-14', 'https://example.com/critic/1/32'),
(1, 97, 'A nuanced exploration of genre.', True, 'A+', '2021-04-23', 'https://example.com/critic/1/97'),
(1, 82, 'Not my cup of tea.', True, '8.5', '2020-06-03', 'https://example.com/critic/1/82'),
(1, 40, 'A film that made me smile.', True, NULL, '2022-04-11', 'https://example.com/critic/1/40'),
(1, 75, 'An absolute masterpiece!', True, NULL, '2023-07-14', 'https://example.com/critic/1/75'),
(1, 21, 'A refreshing take on a classic story.', True, '6.0', '2021-04-26', 'https://example.com/critic/1/21'),
(1, 62, 'A film that made me laugh.', False, '10.0', '2024-02-06', 'https://example.com/critic/1/62'),
(1, 18, 'A poignant exploration of human relationships.', True, 'D-', '2023-06-14', 'https://example.com/critic/1/18'),
(1, 12, 'A film that made me understand.', True, '5.0', '2021-02-21', 'https://example.com/critic/1/12'),
(1, 93, 'An emotional rollercoaster.', True, '3.0', '2023-12-04', 'https://example.com/critic/1/93'),
(1, 39, 'A cinematic triumph that deserves accolades.', False, '8.5', '2022-11-24', 'https://example.com/critic/1/39'),
(1, 81, 'A film that made me smile.', True, '0.5', '2021-08-22', 'https://example.com/critic/1/81'),
(1, 28, 'A film that made me think.', True, '1.0', '2022-06-19', 'https://example.com/critic/1/28'),
(2, 66, 'A classic in the making.', True, '1.0', '2024-01-22', 'https://example.com/critic/2/66'),
(2, 12, 'A film that is both entertaining and thought provoking.', True, 'C+', '2024-05-23', 'https://example.com/critic/2/12'),
(2, 64, 'A masterclass in storytelling and direction.', False, '2.5', '2019-07-06', 'https://example.com/critic/2/64'),
(2, 96, 'A film that made me angry.', False, 'B', '2019-04-02', 'https://example.com/critic/2/96'),
(2, 26, 'Not my cup of tea.', True, '2.0', '2021-02-21', 'https://example.com/critic/2/26'),
(2, 71, 'Great cast and story!', True, NULL, '2019-01-17', 'https://example.com/critic/2/71'),
(2, 28, 'Technically masterful but emotionally distant.', True, 'C-', '2019-07-11', 'https://example.com/critic/2/28'),
(2, 42, 'A film that feels like a missed opportunity.', False, '4.0', '2019-04-19', 'https://example.com/critic/2/42'),
(2, 70, 'Overhyped in my opinion.', False, NULL, '2025-04-10', 'https://example.com/critic/2/70'),
(2, 22, 'A cinematic triumph that deserves accolades.', True, '3.0', '2021-08-10', 'https://example.com/critic/2/22'),
(2, 34, 'A film that is a visual and auditory delight.', False, 'B', '2023-06-15', 'https://example.com/critic/2/34'),
(2, 100, 'A film that made me laugh.', False, 'D+', '2022-11-21', 'https://example.com/critic/2/100'),
(2, 14, 'A film that feels like a missed opportunity.', False, 'F-', '2020-12-12', 'https://example.com/critic/2/14'),
(2, 73, 'An ambitious project that partially succeeds.', False, '1.0', '2024-02-09', 'https://example.com/critic/2/73'),
(2, 6, 'A film that is a masterclass in pacing.', True, '0.5', '2021-03-31', 'https://example.com/critic/2/6'),
(2, 77, 'The acting was top notch.', True, 'A-', '2020-01-21', 'https://example.com/critic/2/77'),
(2, 61, 'I didnt get the hype.', False, '2.0', '2019-10-22', 'https://example.com/critic/2/61'),
(2, 65, 'A film that captivates with its originality.', True, 'D+', '2021-04-06', 'https://example.com/critic/2/65'),
(2, 87, 'A film that is a testament to the directors vision.', True, '10.0', '2024-02-23', 'https://example.com/critic/2/87'),
(2, 79, 'A film that made me laugh.', True, '1.0', '2021-10-15', 'https://example.com/critic/2/79'),
(2, 75, 'Could have been better.', True, '1.5', '2018-02-02', 'https://example.com/critic/2/75'),
(2, 53, 'The acting was top notch.', True, '1.5', '2022-08-07', 'https://example.com/critic/2/53'),
(2, 33, 'A film that made me smile.', True, NULL, '2023-07-30', 'https://example.com/critic/2/33'),
(2, 41, 'A return to form for the director.', True, '3.0', '2019-02-26', 'https://example.com/critic/2/41'),
(2, 2, 'I was disappointed.', True, '5.0', '2021-05-09', 'https://example.com/critic/2/2'),
(2, 20, 'Totally underrated.', True, '0.5', '2020-08-08', 'https://example.com/critic/2/20'),
(2, 9, 'A film that made me think.', True, 'C', '2021-11-30', 'https://example.com/critic/2/9'),
(2, 99, 'A visual feast that lacks emotional depth.', True, '3.0', '2019-10-25', 'https://example.com/critic/2/99'),
(2, 8, 'A film that made me laugh.', True, '4.0', '2023-03-14', 'https://example.com/critic/2/8'),
(2, 55, 'A poignant exploration of human relationships.', False, 'F', '2018-03-07', 'https://example.com/critic/2/55'),
(2, 15, 'Technically masterful but emotionally distant.', False, 'A+', '2024-03-03', 'https://example.com/critic/2/15'),
(2, 67, 'A film that is a bold statement on society.', True, NULL, '2018-01-06', 'https://example.com/critic/2/67'),
(2, 49, 'A film that captivates with its originality.', False, '2.5', '2020-08-04', 'https://example.com/critic/2/49'),
(2, 43, 'A film that leaves a lasting impression.', True, '1.0', '2024-12-18', 'https://example.com/critic/2/43'),
(2, 44, 'A film that pushes boundaries and expectations.', True, NULL, '2020-07-13', 'https://example.com/critic/2/44'),
(2, 36, 'A film that struggles to find its footing.', True, NULL, '2025-01-01', 'https://example.com/critic/2/36'),
(2, 98, 'A well-crafted thriller with unexpected twists.', True, 'D+', '2022-04-07', 'https://example.com/critic/2/98'),
(2, 39, 'A film that is a testament to the directors vision.', True, '0.5', '2022-01-15', 'https://example.com/critic/2/39'),
(2, 13, 'A bold reimagining of the original material.', False, '1.5', '2022-01-19', 'https://example.com/critic/2/13'),
(2, 38, 'A missed opportunity with a talented cast.', False, '9.5', '2021-05-02', 'https://example.com/critic/2/38'),
(2, 3, 'I loved the cinematography.', True, '3.0', '2023-08-27', 'https://example.com/critic/2/3'),
(2, 47, 'A film that leaves a lasting impression.', True, '3.0', '2023-12-09', 'https://example.com/critic/2/47'),
(2, 58, 'A film that struggles to find its footing.', True, '2.5', '2022-07-31', 'https://example.com/critic/2/58'),
(2, 17, 'A film that is a journey through time and space.', True, 'C-', '2023-11-06', 'https://example.com/critic/2/17'),
(2, 56, 'An exhilarating blend of style and substance.', True, 'F', '2023-08-20', 'https://example.com/critic/2/56'),
(2, 89, 'Technically masterful but emotionally distant.', True, 'A+', '2023-09-07', 'https://example.com/critic/2/89'),
(2, 25, 'A film that is a journey through time and space.', False, '3.5', '2021-09-22', 'https://example.com/critic/2/25'),
(2, 21, 'A missed opportunity with a talented cast.', True, 'A-', '2023-08-08', 'https://example.com/critic/2/21'),
(2, 51, 'A film that is a feast for the senses.', False, '3.5', '2021-02-08', 'https://example.com/critic/2/51'),
(2, 76, 'I would not recommend it.', False, '2.0', '2025-04-14', 'https://example.com/critic/2/76'),
(2, 45, 'A film that feels like a missed opportunity.', True, NULL, '2021-07-05', 'https://example.com/critic/2/45'),
(2, 90, 'Not my cup of tea.', True, 'C', '2020-12-21', 'https://example.com/critic/2/90'),
(2, 92, 'A captivating performance by the lead actor.', False, 'C+', '2022-03-12', 'https://example.com/critic/2/92'),
(2, 7, 'Understated performances elevate the film.', True, '4.0', '2023-10-24', 'https://example.com/critic/2/7'),
(2, 84, 'Striking visuals but a predictable plot.', True, '0.5', '2024-04-21', 'https://example.com/critic/2/84'),
(2, 5, 'A film that made me smile.', True, '4.5', '2022-09-24', 'https://example.com/critic/2/5'),
(2, 10, 'A film that pushes boundaries and expectations.', True, '2.0', '2019-09-02', 'https://example.com/critic/2/10'),
(2, 23, 'A film that is both entertaining and thought provoking.', True, '9.5', '2018-09-06', 'https://example.com/critic/2/23'),
(2, 68, 'Overhyped in my opinion.', True, 'A', '2020-08-24', 'https://example.com/critic/2/68'),
(2, 60, 'A film that made me question.', True, '5.0', '2020-12-09', 'https://example.com/critic/2/60'),
(2, 63, 'Surprisingly good!', True, 'B', '2020-12-08', 'https://example.com/critic/2/63'),
(2, 31, 'A film that made me love.', True, '2.5', '2019-09-02', 'https://example.com/critic/2/31'),
(2, 86, 'A masterclass in storytelling and direction.', True, '1.0', '2020-05-26', 'https://example.com/critic/2/86'),
(2, 52, 'A beautiful story.', False, '6.5', '2020-12-05', 'https://example.com/critic/2/52'),
(2, 57, 'A well-crafted thriller with unexpected twists.', False, NULL, '2023-03-04', 'https://example.com/critic/2/57'),
(2, 54, 'A film that struggles to find its footing.', False, 'C', '2019-08-05', 'https://example.com/critic/2/54'),
(2, 78, 'I didnt get the hype.', True, '1.5', '2020-08-09', 'https://example.com/critic/2/78'),
(2, 50, 'A must see for everyone.', True, '4.0', '2018-04-13', 'https://example.com/critic/2/50'),
(2, 85, 'Could have been better.', True, '2.0', '2022-01-25', 'https://example.com/critic/2/85'),
(2, 74, 'A film that made me reflect.', True, '3.0', '2018-11-25', 'https://example.com/critic/2/74'),
(2, 72, 'I didnt get the hype.', True, '8.5', '2024-03-10', 'https://example.com/critic/2/72'),
(2, 27, 'A film that made me laugh.', True, 'A-', '2023-08-25', 'https://example.com/critic/2/27'),
(2, 46, 'A heartfelt story that resonates deeply.', False, 'A-', '2021-01-05', 'https://example.com/critic/2/46'),
(2, 16, 'A missed opportunity with a talented cast.', False, NULL, '2022-10-05', 'https://example.com/critic/2/16'),
(2, 62, 'A missed opportunity with a talented cast.', False, 'A', '2022-11-12', 'https://example.com/critic/2/62'),
(2, 95, 'A film that made me laugh.', True, 'B+', '2024-12-30', 'https://example.com/critic/2/95'),
(2, 4, 'Great cast and story!', True, '4.0', '2021-06-13', 'https://example.com/critic/2/4'),
(2, 40, 'One of my favorites!', True, '2.0', '2024-02-09', 'https://example.com/critic/2/40'),
(2, 83, 'A film that is a blend of humor and drama.', False, '1.5', '2023-10-10', 'https://example.com/critic/2/83'),
(2, 91, 'A film that challenges conventional narratives.', False, '1.5', '2024-08-02', 'https://example.com/critic/2/91'),
(2, 30, 'A film that is a poignant commentary on life.', True, '7.0', '2022-08-02', 'https://example.com/critic/2/30'),
(2, 19, 'An ambitious project that partially succeeds.', True, '3.5', '2020-03-02', 'https://example.com/critic/2/19'),
(2, 1, 'A film that made me smile.', True, '1.0', '2018-02-10', 'https://example.com/critic/2/1'),
(2, 37, 'A film that leaves a lasting impression.', False, '1.5', '2018-05-20', 'https://example.com/critic/2/37'),
(2, 48, 'A film that is a poignant commentary on life.', True, '2.5', '2018-05-15', 'https://example.com/critic/2/48'),
(2, 69, 'A return to form for the director.', False, NULL, '2019-11-03', 'https://example.com/critic/2/69'),
(2, 35, 'A must see for everyone.', True, 'A', '2021-12-23', 'https://example.com/critic/2/35'),
(2, 11, 'A film that made me angry.', True, '3.0', '2021-05-06', 'https://example.com/critic/2/11'),
(2, 88, 'A film that feels both familiar and fresh.', True, '1.5', '2024-08-16', 'https://example.com/critic/2/88'),
(2, 82, 'A must see for everyone.', True, NULL, '2020-12-12', 'https://example.com/critic/2/82'),
(3, 26, 'A return to form for the director.', True, '1.5', '2019-12-30', 'https://example.com/critic/3/26'),
(3, 10, 'A visual feast that lacks emotional depth.', True, NULL, '2019-07-28', 'https://example.com/critic/3/10'),
(3, 9, 'A film that made me cry.', True, NULL, '2018-07-11', 'https://example.com/critic/3/9'),
(3, 81, 'Totally underrated.', False, '6.0', '2020-09-12', 'https://example.com/critic/3/81'),
(3, 58, 'A visual feast that lacks emotional depth.', True, NULL, '2018-08-30', 'https://example.com/critic/3/58'),
(3, 79, 'A film that resonates with contemporary issues.', True, 'F-', '2018-02-18', 'https://example.com/critic/3/79'),
(3, 4, 'A poignant exploration of human relationships.', True, '4.0', '2023-09-15', 'https://example.com/critic/3/4'),
(3, 36, 'A film that is a rollercoaster of emotions.', False, '2.5', '2020-04-21', 'https://example.com/critic/3/36'),
(3, 100, 'A film that is visually stunning but narratively weak.', True, '5.0', '2021-11-29', 'https://example.com/critic/3/100'),
(3, 3, 'A film that challenges conventional narratives.', False, NULL, '2022-10-29', 'https://example.com/critic/3/3'),
(3, 17, 'Surprisingly good!', True, 'D-', '2024-05-22', 'https://example.com/critic/3/17'),
(3, 20, 'A must see for everyone.', False, 'B', '2020-10-30', 'https://example.com/critic/3/20'),
(3, 89, 'A film that excels in its character development.', True, 'A-', '2019-01-24', 'https://example.com/critic/3/89'),
(3, 66, 'A well-crafted thriller with unexpected twists.', False, '1.0', '2020-04-23', 'https://example.com/critic/3/66'),
(3, 43, 'A film that is a visual and auditory delight.', True, NULL, '2022-03-29', 'https://example.com/critic/3/43'),
(3, 72, 'A film that is a journey through time and space.', True, '2.5', '2020-06-06', 'https://example.com/critic/3/72'),
(4, 49, 'A film that demands your attention.', False, '4.5', '2022-07-27', 'https://example.com/critic/4/49'),
(4, 64, 'A film that made me question.', False, 'F-', '2019-05-30', 'https://example.com/critic/4/64'),
(4, 32, 'A film that is a rollercoaster of emotions.', True, 'D', '2019-05-16', 'https://example.com/critic/4/32'),
(4, 46, 'An ambitious project that partially succeeds.', True, '3.5', '2019-12-23', 'https://example.com/critic/4/46'),
(4, 84, 'Technically masterful but emotionally distant.', True, '1.5', '2022-02-21', 'https://example.com/critic/4/84'),
(4, 74, 'An emotional rollercoaster.', True, NULL, '2021-02-11', 'https://example.com/critic/4/74'),
(4, 36, 'An exhilarating blend of style and substance.', True, '1.5', '2019-04-05', 'https://example.com/critic/4/36'),
(4, 34, 'Understated performances elevate the film.', True, 'B', '2023-11-05', 'https://example.com/critic/4/34'),
(4, 37, 'A film that is a journey through time and space.', False, 'F+', '2021-04-17', 'https://example.com/critic/4/37'),
(4, 2, 'A nuanced exploration of genre.', True, '0.5', '2023-01-05', 'https://example.com/critic/4/2'),
(4, 57, 'A film that resonates with contemporary issues.', True, 'C+', '2022-02-14', 'https://example.com/critic/4/57'),
(4, 31, 'A film that made me reflect.', True, NULL, '2020-01-31', 'https://example.com/critic/4/31'),
(4, 30, 'A film that made me understand.', True, '2.5', '2024-07-25', 'https://example.com/critic/4/30'),
(4, 28, 'A refreshing take on a classic story.', True, '2.0', '2019-11-11', 'https://example.com/critic/4/28'),
(4, 58, 'Great cast and story!', False, '1.0', '2025-04-02', 'https://example.com/critic/4/58'),
(4, 69, 'A masterclass in storytelling and direction.', True, '3.5', '2024-10-10', 'https://example.com/critic/4/69'),
(5, 39, 'Striking visuals but a predictable plot.', True, '2.5', '2019-05-19', 'https://example.com/critic/5/39'),
(5, 65, 'I didnt get the hype.', True, '2.5', '2022-07-18', 'https://example.com/critic/5/65'),
(5, 15, 'A film that is a blend of humor and drama.', True, 'D+', '2022-07-21', 'https://example.com/critic/5/15'),
(5, 9, 'Surprisingly good!', True, NULL, '2019-02-23', 'https://example.com/critic/5/9'),
(5, 84, 'A nuanced exploration of genre.', False, 'F-', '2020-11-09', 'https://example.com/critic/5/84'),
(5, 71, 'One of my favorites!', True, 'C+', '2024-01-05', 'https://example.com/critic/5/71'),
(5, 11, 'A film that made me angry.', True, '5.5', '2019-02-24', 'https://example.com/critic/5/11'),
(5, 96, 'A film that leaves a lasting impression.', True, 'B', '2018-06-03', 'https://example.com/critic/5/96'),
(5, 82, 'A film that made me angry.', True, NULL, '2024-03-13', 'https://example.com/critic/5/82'),
(5, 21, 'A well-crafted thriller with unexpected twists.', True, NULL, '2018-08-07', 'https://example.com/critic/5/21'),
(5, 61, 'A film that feels both familiar and fresh.', True, '1.0', '2023-01-11', 'https://example.com/critic/5/61'),
(5, 2, 'A film that is a journey through time and space.', True, NULL, '2019-07-02', 'https://example.com/critic/5/2'),
(5, 81, 'I loved the cinematography.', True, '1.5', '2018-05-11', 'https://example.com/critic/5/81'),
(5, 99, 'A film that struggles to find its footing.', False, 'D', '2023-01-20', 'https://example.com/critic/5/99'),
(5, 46, 'A film that struggles to find its footing.', True, '2.5', '2018-12-18', 'https://example.com/critic/5/46'),
(5, 95, 'The acting was top notch.', True, NULL, '2019-07-13', 'https://example.com/critic/5/95'),
(5, 32, 'I didnt get the hype.', False, '3.5', '2019-07-02', 'https://example.com/critic/5/32'),
(5, 59, 'A cinematic experience that lingers long after.', True, NULL, '2021-10-30', 'https://example.com/critic/5/59'),
(5, 92, 'A film that excels in its character development.', True, '2.0', '2022-06-11', 'https://example.com/critic/5/92'),
(5, 30, 'A film that challenges conventional narratives.', True, 'F-', '2018-07-21', 'https://example.com/critic/5/30'),
(5, 20, 'A film that excels in its character development.', True, 'A+', '2022-05-10', 'https://example.com/critic/5/20'),
(5, 72, 'A disappointing sequel that lacks originality.', False, 'D-', '2024-08-29', 'https://example.com/critic/5/72'),
(5, 73, 'A visual feast that lacks emotional depth.', False, '3.0', '2024-11-24', 'https://example.com/critic/5/73'),
(5, 16, 'A film that made me angry.', True, '1.5', '2022-04-22', 'https://example.com/critic/5/16'),
(5, 77, 'A captivating performance by the lead actor.', True, '5.0', '2018-12-04', 'https://example.com/critic/5/77'),
(5, 14, 'A film that made me reflect.', True, '0.5', '2022-12-31', 'https://example.com/critic/5/14'),
(5, 17, 'A gripping narrative that keeps you on edge.', False, NULL, '2023-10-09', 'https://example.com/critic/5/17'),
(5, 86, 'An absolute masterpiece!', False, '4.5', '2023-10-21', 'https://example.com/critic/5/86'),
(5, 74, 'Technically masterful but emotionally distant.', True, '4.5', '2018-11-15', 'https://example.com/critic/5/74'),
(5, 66, 'Technically masterful but emotionally distant.', True, '8.0', '2019-08-21', 'https://example.com/critic/5/66'),
(5, 55, 'An exhilarating blend of style and substance.', False, '3.0', '2020-09-27', 'https://example.com/critic/5/55'),
(5, 57, 'A nuanced exploration of genre.', True, '0.5', '2020-07-02', 'https://example.com/critic/5/57'),
(5, 88, 'A missed opportunity with a talented cast.', False, '2.0', '2024-03-14', 'https://example.com/critic/5/88'),
(5, 87, 'A film that made me smile.', True, 'F', '2024-12-06', 'https://example.com/critic/5/87'),
(5, 33, 'A gripping narrative that keeps you on edge.', True, '0.5', '2024-10-16', 'https://example.com/critic/5/33'),
(5, 19, 'Not my cup of tea.', True, NULL, '2021-08-16', 'https://example.com/critic/5/19'),
(5, 44, 'Fails to deliver on its intriguing premise.', True, '5.0', '2024-04-08', 'https://example.com/critic/5/44'),
(5, 51, 'A film that is a rollercoaster of emotions.', True, 'F-', '2021-03-28', 'https://example.com/critic/5/51'),
(5, 70, 'A gripping narrative that keeps you on edge.', True, 'B+', '2018-10-10', 'https://example.com/critic/5/70'),
(5, 98, 'Not my cup of tea.', True, '3.5', '2018-08-05', 'https://example.com/critic/5/98'),
(5, 23, 'Striking visuals but a predictable plot.', True, '3.0', '2024-11-30', 'https://example.com/critic/5/23'),
(5, 85, 'An absolute masterpiece!', True, '2.0', '2024-11-02', 'https://example.com/critic/5/85'),
(5, 54, 'A beautiful story.', False, '4.0', '2020-08-23', 'https://example.com/critic/5/54'),
(5, 29, 'A film that is a visual and auditory delight.', True, '5.0', '2024-01-18', 'https://example.com/critic/5/29'),
(5, 63, 'A film that challenges conventional narratives.', True, '7.5', '2024-09-10', 'https://example.com/critic/5/63'),
(5, 27, 'An ambitious project that partially succeeds.', True, '2.0', '2023-03-19', 'https://example.com/critic/5/27'),
(5, 6, 'A well-crafted thriller with unexpected twists.', False, '5.0', '2024-05-01', 'https://example.com/critic/5/6'),
(5, 41, 'Technically masterful but emotionally distant.', True, '1.5', '2023-05-07', 'https://example.com/critic/5/41'),
(5, 28, 'Understated performances elevate the film.', True, '3.5', '2019-04-11', 'https://example.com/critic/5/28'),
(5, 4, 'A film that made me appreciate life.', False, '10.0', '2021-01-17', 'https://example.com/critic/5/4'),
(5, 93, 'A return to form for the director.', False, '9.0', '2024-04-10', 'https://example.com/critic/5/93'),
(5, 45, 'A poignant exploration of human relationships.', False, '4.0', '2018-11-21', 'https://example.com/critic/5/45'),
(5, 25, 'A film that excels in its character development.', True, 'A-', '2023-06-07', 'https://example.com/critic/5/25'),
(5, 53, 'Understated performances elevate the film.', False, NULL, '2020-04-26', 'https://example.com/critic/5/53'),
(5, 75, 'A heartfelt story that resonates deeply.', True, '2.0', '2024-04-06', 'https://example.com/critic/5/75'),
(5, 26, 'An ambitious project that partially succeeds.', True, '3.5', '2021-08-28', 'https://example.com/critic/5/26'),
(5, 40, 'A film that is visually stunning but narratively weak.', False, '2.0', '2021-10-26', 'https://example.com/critic/5/40'),
(5, 49, 'A refreshing take on a classic story.', True, '0.5', '2022-05-28', 'https://example.com/critic/5/49'),
(5, 97, 'A film that is a poignant commentary on life.', True, '3.5', '2024-09-03', 'https://example.com/critic/5/97'),
(5, 79, 'A film that made me love.', True, '3.0', '2024-08-30', 'https://example.com/critic/5/79'),
(5, 58, 'A film that made me appreciate life.', True, 'D-', '2025-02-08', 'https://example.com/critic/5/58'),
(5, 67, 'One of my favorites!', True, 'C-', '2021-05-11', 'https://example.com/critic/5/67'),
(5, 35, 'A film that feels like a missed opportunity.', True, '9.0', '2024-11-28', 'https://example.com/critic/5/35'),
(5, 3, 'A film that made me reflect.', False, '2.5', '2023-04-13', 'https://example.com/critic/5/3'),
(5, 5, 'A gripping narrative that keeps you on edge.', True, '3.0', '2021-08-24', 'https://example.com/critic/5/5'),
(5, 34, 'One of my favorites!', True, NULL, '2018-06-08', 'https://example.com/critic/5/34'),
(5, 12, 'A captivating performance by the lead actor.', True, '5.5', '2021-01-24', 'https://example.com/critic/5/12'),
(5, 18, 'A heartfelt story that resonates deeply.', True, '0.5', '2018-03-18', 'https://example.com/critic/5/18'),
(5, 50, 'A film that feels both familiar and fresh.', True, '9.0', '2018-07-27', 'https://example.com/critic/5/50'),
(5, 100, 'The acting was top notch.', True, NULL, '2023-07-23', 'https://example.com/critic/5/100'),
(5, 62, 'One of my favorites!', False, NULL, '2018-03-13', 'https://example.com/critic/5/62'),
(5, 43, 'A film that excels in its character development.', True, '2.0', '2022-09-23', 'https://example.com/critic/5/43'),
(5, 8, 'A film that captivates with its originality.', False, NULL, '2021-10-22', 'https://example.com/critic/5/8'),
(5, 52, 'A film that captivates with its originality.', True, 'C-', '2023-09-12', 'https://example.com/critic/5/52'),
(5, 78, 'A film that made me angry.', True, '2.5', '2020-08-11', 'https://example.com/critic/5/78'),
(5, 91, 'A fun watch with friends.', True, '3.5', '2020-03-29', 'https://example.com/critic/5/91'),
(5, 13, 'A refreshing take on a classic story.', False, '4.5', '2022-01-07', 'https://example.com/critic/5/13'),
(6, 90, 'A refreshing take on a classic story.', False, '4.0', '2020-02-17', 'https://example.com/critic/6/90'),
(6, 32, 'A film that feels like a missed opportunity.', True, '4.0', '2022-02-06', 'https://example.com/critic/6/32'),
(6, 67, 'Not my cup of tea.', True, 'F-', '2023-12-29', 'https://example.com/critic/6/67'),
(6, 9, 'Great cast and story!', False, '4.0', '2019-06-22', 'https://example.com/critic/6/9'),
(6, 50, 'A film that is a blend of humor and drama.', True, '0.5', '2022-10-16', 'https://example.com/critic/6/50'),
(6, 17, 'Could have been better.', True, NULL, '2018-12-23', 'https://example.com/critic/6/17'),
(6, 72, 'A refreshing take on a classic story.', True, '1.0', '2022-07-20', 'https://example.com/critic/6/72'),
(6, 57, 'A film that is a bold statement on society.', True, '3.5', '2023-07-15', 'https://example.com/critic/6/57'),
(6, 83, 'A film that is a poignant commentary on life.', True, '4.0', '2024-06-18', 'https://example.com/critic/6/83'),
(6, 30, 'A film that made me smile.', False, '2.0', '2019-04-05', 'https://example.com/critic/6/30'),
(6, 7, 'A film that made me hate.', True, '0.5', '2022-05-15', 'https://example.com/critic/6/7'),
(6, 91, 'A film that made me think.', False, '4.0', '2022-04-16', 'https://example.com/critic/6/91'),
(6, 34, 'A film that is a rollercoaster of emotions.', False, '0.5', '2024-11-29', 'https://example.com/critic/6/34'),
(6, 39, 'I didnt get the hype.', True, '0.5', '2019-12-25', 'https://example.com/critic/6/39'),
(6, 95, 'A film that made me smile.', True, NULL, '2021-03-05', 'https://example.com/critic/6/95'),
(6, 14, 'A cinematic triumph that deserves accolades.', True, NULL, '2024-01-05', 'https://example.com/critic/6/14'),
(6, 63, 'A classic in the making.', True, '1.0', '2023-06-10', 'https://example.com/critic/6/63'),
(6, 56, 'A film that made me happy.', True, '7.0', '2025-04-25', 'https://example.com/critic/6/56'),
(6, 5, 'A heartfelt story that resonates deeply.', True, '0.5', '2023-06-15', 'https://example.com/critic/6/5'),
(6, 96, 'A missed opportunity with a talented cast.', True, '9.0', '2024-04-11', 'https://example.com/critic/6/96'),
(6, 82, 'An ambitious project that partially succeeds.', False, NULL, '2022-09-06', 'https://example.com/critic/6/82'),
(6, 20, 'A gripping narrative that keeps you on edge.', True, '5.0', '2022-06-15', 'https://example.com/critic/6/20'),
(6, 42, 'A film that made me hate.', True, '8.5', '2021-03-11', 'https://example.com/critic/6/42'),
(6, 2, 'A masterclass in storytelling and direction.', True, '1.0', '2025-01-18', 'https://example.com/critic/6/2'),
(6, 27, 'A visual feast that lacks emotional depth.', False, '10.0', '2019-02-20', 'https://example.com/critic/6/27'),
(6, 98, 'I didnt get the hype.', True, '0.5', '2019-12-20', 'https://example.com/critic/6/98'),
(6, 26, 'A cinematic experience that lingers long after.', True, '8.0', '2022-01-31', 'https://example.com/critic/6/26'),
(6, 60, 'An ambitious project that partially succeeds.', True, 'F-', '2022-05-01', 'https://example.com/critic/6/60'),
(6, 41, 'A film that is a rollercoaster of emotions.', False, 'B+', '2024-01-22', 'https://example.com/critic/6/41'),
(6, 18, 'A film that made me hope.', True, '0.5', '2023-01-16', 'https://example.com/critic/6/18'),
(6, 97, 'One of my favorites!', True, 'A+', '2020-05-07', 'https://example.com/critic/6/97'),
(6, 73, 'A nuanced exploration of genre.', True, '2.0', '2018-08-26', 'https://example.com/critic/6/73'),
(6, 51, 'A film that struggles to find its footing.', False, NULL, '2023-09-23', 'https://example.com/critic/6/51'),
(6, 45, 'I didnt get the hype.', False, 'B', '2020-06-23', 'https://example.com/critic/6/45'),
(6, 35, 'A classic in the making.', True, 'A+', '2018-01-12', 'https://example.com/critic/6/35'),
(6, 66, 'A cinematic experience that lingers long after.', False, NULL, '2022-07-10', 'https://example.com/critic/6/66'),
(6, 16, 'A film that made me angry.', True, NULL, '2023-08-22', 'https://example.com/critic/6/16'),
(6, 64, 'A film that made me appreciate life.', True, NULL, '2023-05-12', 'https://example.com/critic/6/64'),
(6, 68, 'A well-crafted thriller with unexpected twists.', False, '0.5', '2024-01-07', 'https://example.com/critic/6/68'),
(6, 15, 'A film that is visually stunning but narratively weak.', True, 'B+', '2022-07-23', 'https://example.com/critic/6/15'),
(6, 33, 'A poignant exploration of human relationships.', True, '6.5', '2024-11-23', 'https://example.com/critic/6/33'),
(6, 80, 'A refreshing take on a classic story.', False, '2.5', '2018-03-18', 'https://example.com/critic/6/80'),
(6, 44, 'A heartfelt story that resonates deeply.', True, NULL, '2019-11-18', 'https://example.com/critic/6/44'),
(6, 61, 'A film that feels like a missed opportunity.', True, 'D', '2019-02-25', 'https://example.com/critic/6/61'),
(6, 6, 'A film that is a rollercoaster of emotions.', True, '0.5', '2020-02-14', 'https://example.com/critic/6/6'),
(6, 85, 'A film that leaves a lasting impression.', True, '2.5', '2019-04-01', 'https://example.com/critic/6/85'),
(6, 55, 'A film that made me love.', True, 'C+', '2018-05-11', 'https://example.com/critic/6/55'),
(6, 58, 'A nuanced exploration of genre.', False, '3.0', '2023-06-01', 'https://example.com/critic/6/58'),
(6, 93, 'Totally underrated.', True, '5.0', '2020-11-09', 'https://example.com/critic/6/93'),
(6, 23, 'A film that made me dream.', True, '3.0', '2022-06-06', 'https://example.com/critic/6/23'),
(6, 94, 'A poignant exploration of human relationships.', True, '1.5', '2022-12-19', 'https://example.com/critic/6/94'),
(6, 19, 'An exhilarating blend of style and substance.', False, '2.5', '2025-04-26', 'https://example.com/critic/6/19'),
(6, 3, 'A film that is a bold statement on society.', True, 'F+', '2024-01-29', 'https://example.com/critic/6/3'),
(6, 62, 'A film that made me happy.', True, '3.0', '2021-11-05', 'https://example.com/critic/6/62'),
(6, 74, 'A film that is a bold statement on society.', False, NULL, '2023-10-22', 'https://example.com/critic/6/74'),
(6, 31, 'A disappointing sequel that lacks originality.', True, '2.0', '2019-11-16', 'https://example.com/critic/6/31'),
(6, 36, 'Understated performances elevate the film.', False, '4.0', '2018-08-03', 'https://example.com/critic/6/36'),
(6, 29, 'A film that resonates with contemporary issues.', True, 'F-', '2020-06-02', 'https://example.com/critic/6/29'),
(6, 79, 'A film that made me understand.', True, '4.5', '2020-11-29', 'https://example.com/critic/6/79'),
(6, 81, 'A beautiful story.', True, '3.5', '2020-05-25', 'https://example.com/critic/6/81'),
(7, 1, 'A film that is a testament to the directors vision.', True, 'F+', '2020-03-04', 'https://example.com/critic/7/1'),
(7, 82, 'Striking visuals but a predictable plot.', True, 'B+', '2024-11-15', 'https://example.com/critic/7/82'),
(7, 85, 'A gripping narrative that keeps you on edge.', True, NULL, '2020-06-12', 'https://example.com/critic/7/85'),
(7, 66, 'A film that is a masterclass in pacing.', True, 'B', '2024-12-05', 'https://example.com/critic/7/66'),
(7, 34, 'A film that is visually stunning but narratively weak.', True, 'F+', '2019-07-10', 'https://example.com/critic/7/34'),
(7, 54, 'A nuanced exploration of genre.', False, 'F+', '2020-02-10', 'https://example.com/critic/7/54'),
(7, 63, 'I loved the cinematography.', True, '2.0', '2019-09-12', 'https://example.com/critic/7/63'),
(7, 70, 'A nuanced exploration of genre.', False, 'C-', '2019-05-06', 'https://example.com/critic/7/70'),
(7, 91, 'A return to form for the director.', True, '4.5', '2022-07-29', 'https://example.com/critic/7/91'),
(7, 25, 'A poignant exploration of human relationships.', True, 'D-', '2018-11-25', 'https://example.com/critic/7/25'),
(7, 58, 'A film that made me appreciate life.', True, NULL, '2023-07-21', 'https://example.com/critic/7/58'),
(7, 51, 'A film that is a bold statement on society.', True, 'C', '2019-01-08', 'https://example.com/critic/7/51'),
(7, 46, 'A film that is a rollercoaster of emotions.', False, '5.0', '2023-01-19', 'https://example.com/critic/7/46'),
(7, 9, 'A film that is a rollercoaster of emotions.', True, '2.5', '2018-07-31', 'https://example.com/critic/7/9'),
(7, 72, 'A fun watch with friends.', True, NULL, '2020-12-30', 'https://example.com/critic/7/72'),
(7, 93, 'I loved the cinematography.', False, '0.5', '2019-08-11', 'https://example.com/critic/7/93'),
(7, 90, 'A refreshing take on a classic story.', False, NULL, '2019-10-14', 'https://example.com/critic/7/90'),
(7, 21, 'A film that resonates with contemporary issues.', True, NULL, '2021-10-12', 'https://example.com/critic/7/21'),
(7, 39, 'A film that excels in its character development.', True, '1.5', '2024-08-19', 'https://example.com/critic/7/39'),
(7, 3, 'A film that resonates with contemporary issues.', True, 'D-', '2019-10-13', 'https://example.com/critic/7/3'),
(7, 36, 'A film that is a poignant commentary on life.', True, '1.0', '2020-01-30', 'https://example.com/critic/7/36'),
(7, 75, 'Surprisingly good!', True, NULL, '2021-06-02', 'https://example.com/critic/7/75'),
(7, 100, 'A film that made me question.', True, '10.0', '2019-10-27', 'https://example.com/critic/7/100'),
(7, 83, 'A film that resonates with contemporary issues.', True, '0.5', '2021-11-19', 'https://example.com/critic/7/83'),
(7, 41, 'A bit too long for my taste.', False, '3.5', '2024-04-20', 'https://example.com/critic/7/41'),
(7, 20, 'A film that made me angry.', False, '6.5', '2023-02-09', 'https://example.com/critic/7/20'),
(7, 35, 'A film that is both entertaining and thought provoking.', True, 'D', '2023-08-09', 'https://example.com/critic/7/35'),
(7, 56, 'A film that made me happy.', True, NULL, '2022-01-05', 'https://example.com/critic/7/56'),
(7, 10, 'A poignant exploration of human relationships.', True, 'C', '2020-10-19', 'https://example.com/critic/7/10'),
(7, 38, 'A film that made me smile.', True, NULL, '2021-05-16', 'https://example.com/critic/7/38'),
(7, 95, 'A missed opportunity with a talented cast.', True, '1.0', '2019-02-07', 'https://example.com/critic/7/95'),
(7, 89, 'A film that made me dream.', False, 'A-', '2021-10-01', 'https://example.com/critic/7/89'),
(7, 62, 'A cinematic triumph that deserves accolades.', False, NULL, '2021-06-03', 'https://example.com/critic/7/62'),
(7, 87, 'I was disappointed.', True, '5.0', '2024-10-09', 'https://example.com/critic/7/87'),
(7, 42, 'I loved the cinematography.', True, '5.0', '2023-06-07', 'https://example.com/critic/7/42'),
(7, 13, 'A film that is a feast for the senses.', True, '0.5', '2021-09-17', 'https://example.com/critic/7/13'),
(7, 27, 'I was disappointed.', True, 'A-', '2024-08-14', 'https://example.com/critic/7/27'),
(7, 76, 'A film that is a visual and auditory delight.', False, 'F', '2024-07-10', 'https://example.com/critic/7/76'),
(7, 22, 'A film that is a masterclass in pacing.', True, '2.5', '2022-06-28', 'https://example.com/critic/7/22'),
(7, 5, 'An ambitious project that partially succeeds.', True, '3.5', '2018-08-06', 'https://example.com/critic/7/5'),
(7, 11, 'A film that made me think.', False, 'D+', '2025-04-03', 'https://example.com/critic/7/11'),
(7, 30, 'A film that excels in its character development.', False, '3.5', '2019-02-25', 'https://example.com/critic/7/30'),
(7, 15, 'An emotional rollercoaster.', True, '9.0', '2019-10-31', 'https://example.com/critic/7/15'),
(7, 12, 'A film that made me hate.', True, 'A-', '2024-03-26', 'https://example.com/critic/7/12'),
(7, 33, 'A film that made me smile.', True, NULL, '2023-01-14', 'https://example.com/critic/7/33'),
(7, 40, 'A refreshing take on a classic story.', True, NULL, '2024-07-06', 'https://example.com/critic/7/40'),
(7, 16, 'A film that made me smile.', True, '3.5', '2021-07-22', 'https://example.com/critic/7/16'),
(7, 69, 'An emotional rollercoaster.', False, '4.0', '2020-09-23', 'https://example.com/critic/7/69'),
(7, 79, 'A film that made me laugh.', True, '8.5', '2021-12-16', 'https://example.com/critic/7/79'),
(7, 86, 'A film that is a feast for the senses.', False, '3.0', '2021-04-29', 'https://example.com/critic/7/86'),
(8, 54, 'A film that is a testament to the directors vision.', True, '1.0', '2022-06-25', 'https://example.com/critic/8/54'),
(8, 67, 'A film that made me question.', True, NULL, '2022-12-02', 'https://example.com/critic/8/67'),
(8, 13, 'An emotional rollercoaster.', False, '8.5', '2022-10-23', 'https://example.com/critic/8/13'),
(8, 79, 'A fun watch with friends.', False, NULL, '2018-10-14', 'https://example.com/critic/8/79'),
(8, 48, 'A film that made me understand.', False, '1.5', '2022-12-03', 'https://example.com/critic/8/48'),
(8, 71, 'Surprisingly good!', False, NULL, '2020-07-30', 'https://example.com/critic/8/71'),
(8, 6, 'A film that is a visual and auditory delight.', False, NULL, '2023-04-16', 'https://example.com/critic/8/6'),
(8, 46, 'A film that captivates with its originality.', True, '3.0', '2018-02-20', 'https://example.com/critic/8/46'),
(8, 90, 'A film that made me understand.', True, '4.5', '2019-01-11', 'https://example.com/critic/8/90'),
(8, 12, 'A film that is a visual and auditory delight.', True, 'A', '2021-07-04', 'https://example.com/critic/8/12'),
(8, 69, 'An ambitious project that partially succeeds.', True, NULL, '2023-06-02', 'https://example.com/critic/8/69'),
(8, 58, 'A disappointing sequel that lacks originality.', True, '2.0', '2022-11-20', 'https://example.com/critic/8/58'),
(8, 70, 'A film that is a bold statement on society.', True, NULL, '2018-10-25', 'https://example.com/critic/8/70'),
(8, 66, 'A film that made me smile.', True, '8.0', '2023-02-24', 'https://example.com/critic/8/66'),
(8, 56, 'A film that made me think.', False, 'D', '2024-06-06', 'https://example.com/critic/8/56'),
(8, 3, 'A poignant exploration of human relationships.', True, '5.5', '2019-03-27', 'https://example.com/critic/8/3'),
(8, 75, 'Surprisingly good!', True, NULL, '2018-08-06', 'https://example.com/critic/8/75'),
(8, 30, 'A bit too long for my taste.', True, '1.5', '2020-12-19', 'https://example.com/critic/8/30'),
(8, 4, 'A bold reimagining of the original material.', False, '2.5', '2020-05-01', 'https://example.com/critic/8/4'),
(8, 5, 'A bit too long for my taste.', True, NULL, '2023-12-06', 'https://example.com/critic/8/5'),
(8, 98, 'A film that made me reflect.', True, NULL, '2021-05-24', 'https://example.com/critic/8/98'),
(8, 19, 'A film that made me understand.', True, 'A-', '2023-11-06', 'https://example.com/critic/8/19'),
(8, 96, 'A film that is a blend of humor and drama.', True, 'A+', '2019-11-05', 'https://example.com/critic/8/96'),
(8, 11, 'Technically masterful but emotionally distant.', True, '2.0', '2023-07-13', 'https://example.com/critic/8/11'),
(8, 89, 'One of my favorites!', True, '0.5', '2019-11-18', 'https://example.com/critic/8/89'),
(8, 92, 'A film that made me smile.', True, NULL, '2022-07-16', 'https://example.com/critic/8/92'),
(8, 59, 'A film that is a masterclass in pacing.', True, NULL, '2018-02-05', 'https://example.com/critic/8/59'),
(8, 20, 'A film that leaves a lasting impression.', False, NULL, '2018-08-19', 'https://example.com/critic/8/20'),
(8, 40, 'A film that feels both familiar and fresh.', True, '7.5', '2022-11-14', 'https://example.com/critic/8/40'),
(8, 93, 'Overhyped in my opinion.', True, '1.5', '2023-01-05', 'https://example.com/critic/8/93'),
(8, 95, 'A bit too long for my taste.', True, NULL, '2022-11-06', 'https://example.com/critic/8/95'),
(8, 35, 'Fails to deliver on its intriguing premise.', True, NULL, '2018-03-30', 'https://example.com/critic/8/35'),
(8, 86, 'A missed opportunity with a talented cast.', False, NULL, '2019-02-19', 'https://example.com/critic/8/86'),
(8, 77, 'A film that is a blend of humor and drama.', True, NULL, '2018-08-14', 'https://example.com/critic/8/77'),
(8, 34, 'A heartfelt story that resonates deeply.', False, 'F', '2022-07-19', 'https://example.com/critic/8/34'),
(8, 41, 'A film that is visually stunning but narratively weak.', True, '1.5', '2025-01-09', 'https://example.com/critic/8/41'),
(8, 17, 'A film that is visually stunning but narratively weak.', True, '1.5', '2018-11-13', 'https://example.com/critic/8/17'),
(8, 52, 'A disappointing sequel that lacks originality.', True, '2.5', '2019-04-26', 'https://example.com/critic/8/52'),
(8, 42, 'A film that captivates with its originality.', True, '7.5', '2018-12-16', 'https://example.com/critic/8/42'),
(8, 83, 'A film that demands your attention.', True, NULL, '2022-01-04', 'https://example.com/critic/8/83'),
(8, 81, 'Technically masterful but emotionally distant.', True, '4.0', '2022-11-03', 'https://example.com/critic/8/81'),
(8, 9, 'A bold reimagining of the original material.', True, '1.0', '2019-06-07', 'https://example.com/critic/8/9'),
(8, 85, 'A captivating performance by the lead actor.', False, 'D-', '2024-07-31', 'https://example.com/critic/8/85'),
(8, 27, 'Striking visuals but a predictable plot.', True, 'C+', '2023-09-27', 'https://example.com/critic/8/27'),
(8, 1, 'A bit too long for my taste.', True, '5.0', '2020-06-26', 'https://example.com/critic/8/1'),
(8, 100, 'A cinematic triumph that deserves accolades.', True, '2.5', '2021-03-09', 'https://example.com/critic/8/100'),
(8, 2, 'I would not recommend it.', True, '7.0', '2024-08-17', 'https://example.com/critic/8/2'),
(8, 84, 'A fun watch with friends.', True, '0.5', '2022-09-10', 'https://example.com/critic/8/84'),
(8, 32, 'A film that is visually stunning but narratively weak.', True, '3.5', '2022-04-10', 'https://example.com/critic/8/32'),
(8, 31, 'A must see for everyone.', True, '1.5', '2020-06-02', 'https://example.com/critic/8/31'),
(8, 99, 'A visual feast that lacks emotional depth.', True, '2.0', '2022-09-02', 'https://example.com/critic/8/99'),
(8, 72, 'A gripping narrative that keeps you on edge.', True, '1.0', '2019-10-02', 'https://example.com/critic/8/72'),
(8, 97, 'A film that excels in its character development.', True, 'C+', '2019-03-22', 'https://example.com/critic/8/97'),
(8, 25, 'A disappointing sequel that lacks originality.', True, NULL, '2025-03-05', 'https://example.com/critic/8/25'),
(8, 76, 'A fun watch with friends.', True, NULL, '2024-09-27', 'https://example.com/critic/8/76'),
(8, 82, 'A cinematic triumph that deserves accolades.', False, '1.5', '2018-02-09', 'https://example.com/critic/8/82'),
(8, 64, 'Surprisingly good!', True, '3.0', '2019-11-16', 'https://example.com/critic/8/64'),
(8, 94, 'A film that feels both familiar and fresh.', True, 'F-', '2023-07-06', 'https://example.com/critic/8/94'),
(8, 60, 'A nuanced exploration of genre.', True, '5.0', '2020-05-03', 'https://example.com/critic/8/60'),
(8, 63, 'A bit too long for my taste.', True, 'F-', '2023-12-05', 'https://example.com/critic/8/63'),
(8, 65, 'A film that made me understand.', True, '6.5', '2023-07-19', 'https://example.com/critic/8/65'),
(9, 6, 'A must see for everyone.', False, '4.5', '2024-08-08', 'https://example.com/critic/9/6'),
(9, 22, 'A film that is a blend of humor and drama.', True, '4.0', '2021-12-06', 'https://example.com/critic/9/22'),
(9, 45, 'A film that made me reflect.', True, NULL, '2023-04-01', 'https://example.com/critic/9/45'),
(9, 25, 'I would not recommend it.', True, '1.0', '2025-04-20', 'https://example.com/critic/9/25'),
(9, 47, 'A film that made me hate.', True, '3.0', '2023-02-11', 'https://example.com/critic/9/47'),
(9, 96, 'Striking visuals but a predictable plot.', True, NULL, '2022-10-01', 'https://example.com/critic/9/96'),
(9, 24, 'A film that challenges conventional narratives.', False, NULL, '2022-02-22', 'https://example.com/critic/9/24'),
(9, 20, 'A film that feels both familiar and fresh.', True, 'A-', '2021-04-29', 'https://example.com/critic/9/20'),
(9, 9, 'A disappointing sequel that lacks originality.', False, 'A+', '2019-08-29', 'https://example.com/critic/9/9'),
(9, 28, 'A film that feels both familiar and fresh.', False, NULL, '2022-10-16', 'https://example.com/critic/9/28'),
(9, 69, 'A missed opportunity with a talented cast.', True, '0.5', '2024-10-29', 'https://example.com/critic/9/69'),
(9, 15, 'A film that made me angry.', True, '0.5', '2023-09-26', 'https://example.com/critic/9/15'),
(9, 19, 'Could have been better.', True, '2.0', '2024-01-10', 'https://example.com/critic/9/19'),
(9, 64, 'A fun watch with friends.', False, 'C-', '2020-01-06', 'https://example.com/critic/9/64'),
(9, 37, 'A masterclass in storytelling and direction.', True, NULL, '2023-11-03', 'https://example.com/critic/9/37'),
(9, 36, 'One of my favorites!', False, NULL, '2021-02-05', 'https://example.com/critic/9/36'),
(9, 86, 'A film that is visually stunning but narratively weak.', False, '3.5', '2021-01-02', 'https://example.com/critic/9/86'),
(9, 85, 'A film that made me hate.', True, '3.5', '2025-03-08', 'https://example.com/critic/9/85'),
(9, 88, 'Overhyped in my opinion.', False, 'C+', '2025-02-14', 'https://example.com/critic/9/88'),
(9, 78, 'A nuanced exploration of genre.', True, NULL, '2024-04-25', 'https://example.com/critic/9/78'),
(9, 8, 'A film that made me question.', True, NULL, '2024-01-13', 'https://example.com/critic/9/8'),
(9, 54, 'A film that leaves a lasting impression.', True, '2.5', '2023-03-26', 'https://example.com/critic/9/54'),
(9, 50, 'I was disappointed.', True, '6.5', '2018-08-06', 'https://example.com/critic/9/50'),
(9, 92, 'A film that is a masterclass in pacing.', True, 'F-', '2024-07-21', 'https://example.com/critic/9/92'),
(9, 7, 'A film that feels like a missed opportunity.', False, '8.5', '2019-08-11', 'https://example.com/critic/9/7'),
(9, 14, 'A film that is a testament to the directors vision.', False, NULL, '2018-01-21', 'https://example.com/critic/9/14'),
(10, 54, 'Understated performances elevate the film.', True, 'B-', '2025-01-07', 'https://example.com/critic/10/54'),
(10, 67, 'An exhilarating blend of style and substance.', False, '7.0', '2023-11-06', 'https://example.com/critic/10/67'),
(10, 85, 'A film that is a feast for the senses.', True, '5.5', '2020-10-28', 'https://example.com/critic/10/85'),
(10, 92, 'A cinematic triumph that deserves accolades.', True, '3.0', '2022-07-01', 'https://example.com/critic/10/92'),
(10, 74, 'A film that made me cry.', True, '3.0', '2022-04-19', 'https://example.com/critic/10/74'),
(10, 79, 'A film that excels in its character development.', True, '4.0', '2025-03-21', 'https://example.com/critic/10/79'),
(10, 3, 'A film that made me laugh.', True, NULL, '2021-04-08', 'https://example.com/critic/10/3'),
(10, 8, 'Could have been better.', True, '1.0', '2023-06-07', 'https://example.com/critic/10/8'),
(10, 33, 'A well-crafted thriller with unexpected twists.', False, '5.0', '2024-11-11', 'https://example.com/critic/10/33'),
(10, 23, 'A captivating performance by the lead actor.', False, '2.5', '2023-02-06', 'https://example.com/critic/10/23'),
(10, 90, 'A film that made me reflect.', True, NULL, '2019-08-03', 'https://example.com/critic/10/90'),
(10, 49, 'A film that is visually stunning but narratively weak.', True, NULL, '2024-08-03', 'https://example.com/critic/10/49'),
(10, 31, 'A fun watch with friends.', True, '0.5', '2019-03-30', 'https://example.com/critic/10/31'),
(10, 24, 'A film that is a testament to the directors vision.', True, 'F', '2019-10-07', 'https://example.com/critic/10/24'),
(10, 58, 'A nuanced exploration of genre.', True, NULL, '2018-03-15', 'https://example.com/critic/10/58'),
(10, 81, 'A film that excels in its character development.', True, '2.0', '2021-07-03', 'https://example.com/critic/10/81'),
(10, 22, 'I loved the cinematography.', True, NULL, '2019-07-16', 'https://example.com/critic/10/22'),
(10, 66, 'A film that made me question.', True, 'B+', '2022-08-04', 'https://example.com/critic/10/66'),
(10, 48, 'A film that leaves a lasting impression.', True, NULL, '2023-07-08', 'https://example.com/critic/10/48'),
(10, 20, 'A film that leaves a lasting impression.', False, '1.5', '2020-05-26', 'https://example.com/critic/10/20'),
(10, 72, 'A film that is a testament to the directors vision.', True, '3.0', '2021-08-22', 'https://example.com/critic/10/72'),
(10, 64, 'A masterclass in storytelling and direction.', False, '9.5', '2024-04-11', 'https://example.com/critic/10/64'),
(10, 100, 'Overhyped in my opinion.', True, '3.5', '2018-08-11', 'https://example.com/critic/10/100'),
(10, 34, 'A film that made me dream.', True, NULL, '2022-03-06', 'https://example.com/critic/10/34'),
(10, 5, 'A film that is visually stunning but narratively weak.', True, '7.5', '2023-11-22', 'https://example.com/critic/10/5'),
(10, 26, 'A cinematic experience that lingers long after.', False, '3.5', '2024-03-26', 'https://example.com/critic/10/26'),
(10, 41, 'A disappointing sequel that lacks originality.', True, '1.5', '2022-09-16', 'https://example.com/critic/10/41'),
(11, 74, 'Fails to deliver on its intriguing premise.', True, '2.0', '2023-11-23', 'https://example.com/critic/11/74'),
(11, 44, 'A gripping narrative that keeps you on edge.', True, 'D-', '2022-04-26', 'https://example.com/critic/11/44'),
(11, 62, 'An emotional rollercoaster.', True, '3.5', '2021-07-11', 'https://example.com/critic/11/62'),
(11, 9, 'A beautiful story.', True, '3.5', '2024-03-15', 'https://example.com/critic/11/9'),
(11, 78, 'A classic in the making.', True, 'F-', '2018-11-08', 'https://example.com/critic/11/78'),
(11, 95, 'A missed opportunity with a talented cast.', True, 'C+', '2024-01-02', 'https://example.com/critic/11/95'),
(11, 53, 'One of my favorites!', False, 'A+', '2023-09-08', 'https://example.com/critic/11/53'),
(11, 61, 'An exhilarating blend of style and substance.', True, NULL, '2020-01-09', 'https://example.com/critic/11/61'),
(11, 67, 'Great cast and story!', True, 'D+', '2024-09-18', 'https://example.com/critic/11/67'),
(11, 81, 'A refreshing take on a classic story.', True, '2.5', '2020-05-28', 'https://example.com/critic/11/81'),
(11, 79, 'A well-crafted thriller with unexpected twists.', False, '1.5', '2025-04-06', 'https://example.com/critic/11/79'),
(11, 70, 'A gripping narrative that keeps you on edge.', False, '2.0', '2022-12-03', 'https://example.com/critic/11/70'),
(11, 18, 'A film that made me feel.', True, '2.5', '2024-09-03', 'https://example.com/critic/11/18'),
(11, 73, 'A disappointing sequel that lacks originality.', True, '2.5', '2018-08-27', 'https://example.com/critic/11/73'),
(11, 97, 'A film that leaves a lasting impression.', True, NULL, '2018-03-23', 'https://example.com/critic/11/97'),
(11, 96, 'An exhilarating blend of style and substance.', True, 'B+', '2018-02-03', 'https://example.com/critic/11/96'),
(11, 3, 'A film that made me understand.', False, NULL, '2019-09-08', 'https://example.com/critic/11/3'),
(11, 39, 'I was disappointed.', False, '4.0', '2022-07-04', 'https://example.com/critic/11/39'),
(11, 5, 'A film that is a masterclass in pacing.', False, '2.0', '2022-02-18', 'https://example.com/critic/11/5'),
(11, 12, 'A film that challenges conventional narratives.', False, '2.5', '2019-02-08', 'https://example.com/critic/11/12'),
(12, 20, 'A bit too long for my taste.', False, NULL, '2022-07-05', 'https://example.com/critic/12/20'),
(12, 40, 'A film that captivates with its originality.', True, 'B', '2024-08-11', 'https://example.com/critic/12/40'),
(12, 92, 'A film that is a testament to the directors vision.', True, '4.0', '2019-07-09', 'https://example.com/critic/12/92'),
(12, 74, 'A masterclass in storytelling and direction.', False, '3.5', '2022-10-29', 'https://example.com/critic/12/74'),
(12, 28, 'A film that made me appreciate life.', True, '1.0', '2019-12-02', 'https://example.com/critic/12/28'),
(12, 65, 'A film that demands your attention.', False, '1.5', '2024-12-24', 'https://example.com/critic/12/65'),
(12, 76, 'A film that resonates with contemporary issues.', True, '2.0', '2020-02-21', 'https://example.com/critic/12/76'),
(12, 69, 'A film that pushes boundaries and expectations.', True, '2.5', '2020-05-13', 'https://example.com/critic/12/69'),
(12, 32, 'Not my cup of tea.', True, '1.5', '2019-01-16', 'https://example.com/critic/12/32'),
(12, 24, 'A film that is a feast for the senses.', True, '9.0', '2021-10-02', 'https://example.com/critic/12/24'),
(12, 71, 'A poignant exploration of human relationships.', True, '4.5', '2024-04-26', 'https://example.com/critic/12/71'),
(12, 75, 'A film that made me angry.', True, '3.0', '2023-04-30', 'https://example.com/critic/12/75'),
(12, 64, 'A must see for everyone.', True, '7.5', '2022-01-20', 'https://example.com/critic/12/64'),
(12, 37, 'A film that excels in its character development.', True, '4.5', '2022-06-26', 'https://example.com/critic/12/37'),
(12, 45, 'A film that made me happy.', True, NULL, '2024-08-22', 'https://example.com/critic/12/45'),
(12, 66, 'A must see for everyone.', True, '1.0', '2019-11-22', 'https://example.com/critic/12/66'),
(12, 54, 'A bit too long for my taste.', True, 'D+', '2020-12-03', 'https://example.com/critic/12/54'),
(12, 1, 'A film that made me appreciate life.', True, '4.0', '2020-12-18', 'https://example.com/critic/12/1'),
(12, 43, 'A film that pushes boundaries and expectations.', True, '0.5', '2021-09-22', 'https://example.com/critic/12/43'),
(12, 35, 'Overhyped in my opinion.', True, '2.5', '2018-09-23', 'https://example.com/critic/12/35'),
(12, 3, 'A cinematic triumph that deserves accolades.', False, '5.5', '2023-04-08', 'https://example.com/critic/12/3'),
(12, 49, 'A disappointing sequel that lacks originality.', False, '4.5', '2023-08-31', 'https://example.com/critic/12/49'),
(12, 31, 'A gripping narrative that keeps you on edge.', False, '2.5', '2023-07-13', 'https://example.com/critic/12/31'),
(12, 73, 'A film that leaves a lasting impression.', True, '0.5', '2020-03-04', 'https://example.com/critic/12/73'),
(12, 9, 'A film that made me dream.', False, NULL, '2018-10-12', 'https://example.com/critic/12/9'),
(12, 55, 'A gripping narrative that keeps you on edge.', True, '7.0', '2024-11-16', 'https://example.com/critic/12/55'),
(12, 13, 'A film that made me think.', True, '3.5', '2018-10-17', 'https://example.com/critic/12/13'),
(12, 4, 'Could have been better.', False, 'D-', '2019-02-11', 'https://example.com/critic/12/4'),
(12, 72, 'A film that struggles to find its footing.', False, '9.5', '2024-03-06', 'https://example.com/critic/12/72'),
(12, 90, 'A film that made me happy.', True, '0.5', '2018-02-08', 'https://example.com/critic/12/90'),
(12, 10, 'I was disappointed.', True, '8.5', '2021-06-24', 'https://example.com/critic/12/10'),
(12, 67, 'A nuanced exploration of genre.', True, '2.0', '2021-10-06', 'https://example.com/critic/12/67'),
(12, 25, 'A film that made me dream.', False, NULL, '2023-06-17', 'https://example.com/critic/12/25'),
(12, 30, 'A bold reimagining of the original material.', True, '0.5', '2018-03-16', 'https://example.com/critic/12/30'),
(12, 48, 'A film that excels in its character development.', False, NULL, '2018-11-09', 'https://example.com/critic/12/48'),
(12, 57, 'A film that made me reflect.', True, '2.5', '2024-11-02', 'https://example.com/critic/12/57'),
(12, 2, 'A gripping narrative that keeps you on edge.', False, NULL, '2018-07-20', 'https://example.com/critic/12/2'),
(12, 87, 'I would not recommend it.', False, '0.5', '2024-05-07', 'https://example.com/critic/12/87'),
(12, 60, 'A film that made me appreciate life.', True, '4.0', '2018-12-05', 'https://example.com/critic/12/60'),
(12, 23, 'A must see for everyone.', False, '4.5', '2018-08-21', 'https://example.com/critic/12/23'),
(12, 61, 'A film that feels like a missed opportunity.', True, '4.5', '2018-04-28', 'https://example.com/critic/12/61'),
(12, 12, 'A fun watch with friends.', True, NULL, '2019-01-29', 'https://example.com/critic/12/12'),
(12, 70, 'A film that made me hope.', True, NULL, '2023-12-01', 'https://example.com/critic/12/70'),
(12, 63, 'A fun watch with friends.', True, '5.5', '2019-02-21', 'https://example.com/critic/12/63'),
(12, 56, 'A film that is a journey through time and space.', True, '1.5', '2024-06-26', 'https://example.com/critic/12/56'),
(12, 77, 'A film that is a journey through time and space.', True, '3.5', '2020-12-29', 'https://example.com/critic/12/77'),
(12, 41, 'A heartfelt story that resonates deeply.', True, '1.5', '2019-05-24', 'https://example.com/critic/12/41'),
(12, 96, 'A visual feast that lacks emotional depth.', True, '0.5', '2020-03-12', 'https://example.com/critic/12/96'),
(12, 16, 'A film that made me feel.', False, '2.5', '2018-12-08', 'https://example.com/critic/12/16'),
(12, 93, 'An exhilarating blend of style and substance.', True, '3.0', '2018-10-20', 'https://example.com/critic/12/93'),
(12, 8, 'A film that made me happy.', True, '2.5', '2022-06-11', 'https://example.com/critic/12/8'),
(12, 5, 'A visual feast that lacks emotional depth.', True, NULL, '2019-08-28', 'https://example.com/critic/12/5'),
(12, 100, 'A film that made me hope.', True, 'D', '2019-03-30', 'https://example.com/critic/12/100'),
(12, 46, 'An absolute masterpiece!', True, NULL, '2021-11-07', 'https://example.com/critic/12/46'),
(12, 82, 'A gripping narrative that keeps you on edge.', False, '2.0', '2024-05-26', 'https://example.com/critic/12/82'),
(12, 94, 'A film that made me hate.', True, '0.5', '2020-12-25', 'https://example.com/critic/12/94'),
(12, 11, 'A cinematic triumph that deserves accolades.', False, '10.0', '2022-07-27', 'https://example.com/critic/12/11'),
(12, 80, 'Surprisingly good!', True, 'B-', '2022-06-02', 'https://example.com/critic/12/80'),
(12, 27, 'A film that is a masterclass in pacing.', False, '9.0', '2020-06-19', 'https://example.com/critic/12/27'),
(12, 15, 'I would not recommend it.', False, '2.0', '2018-08-16', 'https://example.com/critic/12/15'),
(12, 81, 'A film that made me believe.', True, '2.5', '2021-12-23', 'https://example.com/critic/12/81'),
(12, 7, 'A film that excels in its character development.', True, NULL, '2022-08-17', 'https://example.com/critic/12/7'),
(12, 98, 'I was disappointed.', True, 'B-', '2019-08-17', 'https://example.com/critic/12/98'),
(12, 17, 'A film that is a poignant commentary on life.', True, '2.0', '2021-01-24', 'https://example.com/critic/12/17'),
(12, 18, 'A visual feast that lacks emotional depth.', True, '4.0', '2018-12-05', 'https://example.com/critic/12/18'),
(12, 26, 'A nuanced exploration of genre.', False, '4.0', '2019-03-28', 'https://example.com/critic/12/26'),
(12, 89, 'A film that is both entertaining and thought provoking.', True, '3.0', '2021-06-09', 'https://example.com/critic/12/89'),
(12, 68, 'I loved the cinematography.', True, 'D+', '2020-03-27', 'https://example.com/critic/12/68'),
(13, 100, 'A film that pushes boundaries and expectations.', False, 'C-', '2022-07-06', 'https://example.com/critic/13/100'),
(13, 14, 'A film that feels both familiar and fresh.', True, '7.5', '2022-06-02', 'https://example.com/critic/13/14'),
(13, 58, 'An ambitious project that partially succeeds.', True, 'D', '2019-12-03', 'https://example.com/critic/13/58'),
(13, 19, 'A well-crafted thriller with unexpected twists.', True, '4.5', '2021-06-27', 'https://example.com/critic/13/19'),
(13, 38, 'A missed opportunity with a talented cast.', True, 'F-', '2025-03-31', 'https://example.com/critic/13/38'),
(13, 78, 'I loved the cinematography.', True, 'F', '2018-01-08', 'https://example.com/critic/13/78'),
(13, 74, 'Fails to deliver on its intriguing premise.', True, '0.5', '2021-09-26', 'https://example.com/critic/13/74'),
(13, 47, 'A film that is a feast for the senses.', False, '3.5', '2023-09-10', 'https://example.com/critic/13/47'),
(13, 52, 'I didnt get the hype.', True, 'D-', '2020-09-01', 'https://example.com/critic/13/52'),
(13, 87, 'A film that made me happy.', True, '1.5', '2019-05-18', 'https://example.com/critic/13/87'),
(13, 94, 'Great cast and story!', True, '0.5', '2021-08-09', 'https://example.com/critic/13/94'),
(13, 88, 'I loved the cinematography.', False, NULL, '2020-01-31', 'https://example.com/critic/13/88'),
(13, 53, 'Surprisingly good!', True, '1.5', '2022-02-28', 'https://example.com/critic/13/53'),
(13, 30, 'I didnt get the hype.', True, NULL, '2020-07-24', 'https://example.com/critic/13/30'),
(13, 2, 'A cinematic experience that lingers long after.', False, '5.0', '2018-10-20', 'https://example.com/critic/13/2'),
(13, 42, 'An exhilarating blend of style and substance.', True, '1.5', '2023-10-17', 'https://example.com/critic/13/42'),
(13, 82, 'A visual feast that lacks emotional depth.', False, '3.5', '2024-11-07', 'https://example.com/critic/13/82'),
(13, 3, 'A film that made me smile.', True, '1.0', '2024-02-18', 'https://example.com/critic/13/3'),
(13, 69, 'A film that made me hope.', True, NULL, '2022-05-04', 'https://example.com/critic/13/69'),
(13, 16, 'A visual feast that lacks emotional depth.', True, '2.0', '2024-01-23', 'https://example.com/critic/13/16'),
(13, 24, 'A film that made me understand.', True, '2.5', '2018-08-16', 'https://example.com/critic/13/24'),
(13, 9, 'A bit too long for my taste.', True, '2.5', '2020-10-10', 'https://example.com/critic/13/9'),
(13, 62, 'I was disappointed.', True, '1.5', '2022-04-03', 'https://example.com/critic/13/62'),
(13, 46, 'A film that made me reflect.', True, '5.5', '2024-05-24', 'https://example.com/critic/13/46'),
(13, 57, 'A film that is a visual and auditory delight.', True, '5.0', '2018-05-09', 'https://example.com/critic/13/57'),
(13, 43, 'A film that made me hope.', True, '2.5', '2020-10-28', 'https://example.com/critic/13/43'),
(13, 83, 'A visual feast that lacks emotional depth.', True, '3.0', '2024-06-27', 'https://example.com/critic/13/83'),
(13, 18, 'A film that is a blend of humor and drama.', False, NULL, '2018-07-20', 'https://example.com/critic/13/18'),
(13, 33, 'An emotional rollercoaster.', True, 'A+', '2023-11-24', 'https://example.com/critic/13/33'),
(13, 93, 'A film that made me understand.', True, 'B-', '2018-09-30', 'https://example.com/critic/13/93'),
(13, 80, 'A film that made me think.', True, '2.0', '2021-05-23', 'https://example.com/critic/13/80'),
(13, 7, 'Understated performances elevate the film.', False, '2.0', '2024-03-21', 'https://example.com/critic/13/7'),
(13, 66, 'A film that demands your attention.', False, '3.0', '2021-06-06', 'https://example.com/critic/13/66'),
(13, 21, 'A missed opportunity with a talented cast.', False, 'F+', '2024-02-29', 'https://example.com/critic/13/21'),
(13, 34, 'A film that captivates with its originality.', True, NULL, '2020-07-29', 'https://example.com/critic/13/34'),
(13, 75, 'Surprisingly good!', False, '1.0', '2019-12-10', 'https://example.com/critic/13/75'),
(13, 68, 'A film that is a blend of humor and drama.', False, '1.0', '2024-04-27', 'https://example.com/critic/13/68'),
(13, 70, 'An emotional rollercoaster.', True, '2.5', '2023-08-22', 'https://example.com/critic/13/70'),
(13, 63, 'A film that made me understand.', True, '2.5', '2021-04-01', 'https://example.com/critic/13/63'),
(13, 97, 'A film that challenges conventional narratives.', True, '2.5', '2020-06-02', 'https://example.com/critic/13/97'),
(13, 65, 'A return to form for the director.', True, '9.5', '2018-07-13', 'https://example.com/critic/13/65'),
(13, 10, 'An emotional rollercoaster.', True, 'F', '2019-10-07', 'https://example.com/critic/13/10'),
(13, 27, 'A film that is a bold statement on society.', False, 'D+', '2022-09-13', 'https://example.com/critic/13/27'),
(13, 48, 'A film that made me hate.', True, '3.0', '2022-07-10', 'https://example.com/critic/13/48'),
(13, 17, 'A bit too long for my taste.', False, NULL, '2021-04-04', 'https://example.com/critic/13/17'),
(13, 77, 'A bit too long for my taste.', True, NULL, '2021-06-27', 'https://example.com/critic/13/77'),
(13, 45, 'Great cast and story!', True, '5.5', '2020-08-05', 'https://example.com/critic/13/45'),
(13, 23, 'An emotional rollercoaster.', False, '3.0', '2022-06-28', 'https://example.com/critic/13/23'),
(13, 6, 'I would not recommend it.', False, '1.0', '2018-07-04', 'https://example.com/critic/13/6'),
(13, 40, 'A film that made me cry.', False, '0.5', '2019-10-30', 'https://example.com/critic/13/40'),
(13, 28, 'Totally underrated.', True, '5.5', '2024-10-18', 'https://example.com/critic/13/28'),
(13, 64, 'A film that is a feast for the senses.', True, '4.0', '2021-12-23', 'https://example.com/critic/13/64'),
(13, 4, 'I didnt get the hype.', False, NULL, '2018-05-13', 'https://example.com/critic/13/4'),
(13, 95, 'A film that is a bold statement on society.', True, '3.0', '2019-03-30', 'https://example.com/critic/13/95'),
(13, 41, 'A film that demands your attention.', True, '5.0', '2023-05-14', 'https://example.com/critic/13/41'),
(13, 25, 'An emotional rollercoaster.', False, '2.5', '2020-09-04', 'https://example.com/critic/13/25'),
(13, 44, 'A heartfelt story that resonates deeply.', False, '4.0', '2023-04-29', 'https://example.com/critic/13/44'),
(13, 20, 'A beautiful story.', False, NULL, '2024-07-12', 'https://example.com/critic/13/20'),
(13, 96, 'A return to form for the director.', True, NULL, '2019-04-20', 'https://example.com/critic/13/96'),
(13, 61, 'A film that is a journey through time and space.', False, '6.0', '2020-03-07', 'https://example.com/critic/13/61'),
(13, 5, 'Understated performances elevate the film.', True, '4.5', '2024-05-05', 'https://example.com/critic/13/5'),
(13, 92, 'A film that excels in its character development.', True, NULL, '2018-11-30', 'https://example.com/critic/13/92'),
(13, 49, 'A film that struggles to find its footing.', True, 'B', '2023-01-20', 'https://example.com/critic/13/49'),
(13, 37, 'A poignant exploration of human relationships.', True, 'B', '2018-07-03', 'https://example.com/critic/13/37'),
(13, 89, 'A poignant exploration of human relationships.', False, '1.0', '2018-04-10', 'https://example.com/critic/13/89'),
(13, 1, 'A film that made me hate.', True, '5.0', '2020-12-12', 'https://example.com/critic/13/1'),
(13, 22, 'Surprisingly good!', False, 'B+', '2021-06-23', 'https://example.com/critic/13/22'),
(13, 50, 'A bit too long for my taste.', True, '2.0', '2022-12-11', 'https://example.com/critic/13/50'),
(13, 15, 'A film that made me hate.', False, 'A-', '2024-04-06', 'https://example.com/critic/13/15'),
(13, 55, 'I was disappointed.', True, 'A+', '2020-11-30', 'https://example.com/critic/13/55'),
(14, 52, 'A disappointing sequel that lacks originality.', True, '5.0', '2022-05-14', 'https://example.com/critic/14/52'),
(14, 74, 'A film that made me question.', False, '1.5', '2018-03-22', 'https://example.com/critic/14/74'),
(14, 32, 'A missed opportunity with a talented cast.', True, '0.5', '2022-08-02', 'https://example.com/critic/14/32'),
(14, 19, 'A film that is visually stunning but narratively weak.', True, '9.0', '2023-12-14', 'https://example.com/critic/14/19'),
(14, 41, 'A film that is a feast for the senses.', True, NULL, '2024-01-29', 'https://example.com/critic/14/41'),
(14, 17, 'A film that made me understand.', True, '5.5', '2019-11-05', 'https://example.com/critic/14/17'),
(14, 4, 'A film that made me believe.', True, '3.0', '2019-11-26', 'https://example.com/critic/14/4'),
(14, 91, 'Totally underrated.', True, '10.0', '2021-12-23', 'https://example.com/critic/14/91'),
(14, 57, 'A cinematic triumph that deserves accolades.', True, 'D+', '2022-04-30', 'https://example.com/critic/14/57'),
(14, 15, 'A film that made me cry.', True, '2.5', '2019-11-04', 'https://example.com/critic/14/15'),
(14, 11, 'A film that feels like a missed opportunity.', False, '4.0', '2024-03-06', 'https://example.com/critic/14/11'),
(14, 60, 'A film that made me laugh.', True, NULL, '2020-07-13', 'https://example.com/critic/14/60'),
(14, 5, 'A film that is a bold statement on society.', False, '3.0', '2021-10-13', 'https://example.com/critic/14/5'),
(14, 51, 'A classic in the making.', True, 'D-', '2018-05-24', 'https://example.com/critic/14/51'),
(14, 64, 'A film that made me believe.', True, '3.0', '2020-02-12', 'https://example.com/critic/14/64'),
(14, 6, 'A must see for everyone.', False, NULL, '2022-01-13', 'https://example.com/critic/14/6'),
(14, 27, 'A well-crafted thriller with unexpected twists.', True, NULL, '2023-02-28', 'https://example.com/critic/14/27'),
(14, 59, 'An ambitious project that partially succeeds.', False, '5.0', '2023-09-07', 'https://example.com/critic/14/59'),
(14, 20, 'A film that is a blend of humor and drama.', True, NULL, '2020-03-29', 'https://example.com/critic/14/20'),
(14, 89, 'A film that captivates with its originality.', True, 'B+', '2024-05-25', 'https://example.com/critic/14/89'),
(14, 39, 'A film that made me smile.', True, 'D-', '2023-10-16', 'https://example.com/critic/14/39'),
(14, 65, 'A film that made me hope.', False, '1.5', '2023-03-22', 'https://example.com/critic/14/65'),
(14, 40, 'A bold reimagining of the original material.', True, 'A-', '2024-03-15', 'https://example.com/critic/14/40'),
(14, 90, 'A film that made me hope.', False, '2.5', '2022-04-04', 'https://example.com/critic/14/90'),
(14, 61, 'A poignant exploration of human relationships.', True, '5.5', '2022-07-18', 'https://example.com/critic/14/61'),
(14, 58, 'A film that is a journey through time and space.', True, '3.0', '2023-08-18', 'https://example.com/critic/14/58'),
(14, 12, 'An absolute masterpiece!', True, NULL, '2022-11-17', 'https://example.com/critic/14/12'),
(14, 24, 'A film that leaves a lasting impression.', True, '1.0', '2020-04-20', 'https://example.com/critic/14/24'),
(14, 7, 'A bit too long for my taste.', True, NULL, '2020-05-30', 'https://example.com/critic/14/7'),
(14, 55, 'Could have been better.', True, 'F+', '2022-08-15', 'https://example.com/critic/14/55'),
(14, 42, 'A visual feast that lacks emotional depth.', True, '7.0', '2024-09-05', 'https://example.com/critic/14/42'),
(14, 26, 'A film that pushes boundaries and expectations.', True, '5.0', '2024-01-24', 'https://example.com/critic/14/26'),
(14, 77, 'A captivating performance by the lead actor.', False, NULL, '2024-11-29', 'https://example.com/critic/14/77'),
(14, 1, 'A film that made me appreciate life.', True, '7.5', '2025-04-12', 'https://example.com/critic/14/1'),
(14, 33, 'A heartfelt story that resonates deeply.', False, NULL, '2021-02-06', 'https://example.com/critic/14/33'),
(14, 63, 'A well-crafted thriller with unexpected twists.', True, NULL, '2022-04-20', 'https://example.com/critic/14/63'),
(14, 18, 'A film that is a blend of humor and drama.', True, '3.5', '2023-07-14', 'https://example.com/critic/14/18'),
(14, 9, 'A film that pushes boundaries and expectations.', True, NULL, '2020-02-08', 'https://example.com/critic/14/9'),
(14, 81, 'Technically masterful but emotionally distant.', True, NULL, '2021-04-07', 'https://example.com/critic/14/81'),
(14, 78, 'A film that is a rollercoaster of emotions.', True, '5.0', '2020-02-28', 'https://example.com/critic/14/78'),
(14, 99, 'A bit too long for my taste.', False, '5.0', '2020-12-16', 'https://example.com/critic/14/99'),
(14, 97, 'A film that is a bold statement on society.', False, 'D', '2023-03-14', 'https://example.com/critic/14/97'),
(14, 62, 'One of my favorites!', True, '5.5', '2022-05-07', 'https://example.com/critic/14/62'),
(14, 46, 'A heartfelt story that resonates deeply.', True, 'F-', '2023-12-28', 'https://example.com/critic/14/46'),
(14, 66, 'A film that made me hate.', True, '3.0', '2018-06-11', 'https://example.com/critic/14/66'),
(14, 45, 'A nuanced exploration of genre.', True, '1.0', '2022-03-08', 'https://example.com/critic/14/45'),
(14, 70, 'A film that made me understand.', True, NULL, '2018-12-21', 'https://example.com/critic/14/70'),
(14, 29, 'A cinematic experience that lingers long after.', False, '2.5', '2025-03-13', 'https://example.com/critic/14/29'),
(14, 8, 'A cinematic experience that lingers long after.', False, '2.5', '2019-08-29', 'https://example.com/critic/14/8'),
(14, 83, 'A film that made me happy.', False, '0.5', '2019-08-02', 'https://example.com/critic/14/83'),
(14, 73, 'A film that made me laugh.', True, '0.5', '2019-01-05', 'https://example.com/critic/14/73'),
(14, 69, 'A bold reimagining of the original material.', True, 'B+', '2018-09-16', 'https://example.com/critic/14/69'),
(15, 39, 'A film that is a testament to the directors vision.', True, '9.5', '2024-04-01', 'https://example.com/critic/15/39'),
(15, 26, 'A visual feast that lacks emotional depth.', True, '4.0', '2019-08-18', 'https://example.com/critic/15/26'),
(15, 90, 'I didnt get the hype.', True, '0.5', '2018-05-31', 'https://example.com/critic/15/90'),
(15, 79, 'A film that made me dream.', False, NULL, '2018-07-09', 'https://example.com/critic/15/79'),
(15, 96, 'A film that is a feast for the senses.', False, '4.0', '2023-11-23', 'https://example.com/critic/15/96'),
(15, 16, 'A film that is visually stunning but narratively weak.', True, 'D', '2022-05-15', 'https://example.com/critic/15/16'),
(15, 19, 'A poignant exploration of human relationships.', True, '4.0', '2023-11-09', 'https://example.com/critic/15/19'),
(15, 6, 'A film that challenges conventional narratives.', False, 'B-', '2023-12-27', 'https://example.com/critic/15/6'),
(15, 45, 'A film that feels like a missed opportunity.', False, NULL, '2023-11-03', 'https://example.com/critic/15/45'),
(15, 68, 'A film that demands your attention.', False, '1.0', '2018-12-07', 'https://example.com/critic/15/68'),
(15, 32, 'A disappointing sequel that lacks originality.', True, '2.5', '2024-03-12', 'https://example.com/critic/15/32'),
(15, 42, 'A film that resonates with contemporary issues.', False, '2.5', '2025-04-22', 'https://example.com/critic/15/42'),
(15, 34, 'An emotional rollercoaster.', False, '2.5', '2018-11-02', 'https://example.com/critic/15/34'),
(15, 73, 'A cinematic triumph that deserves accolades.', False, '3.5', '2021-01-22', 'https://example.com/critic/15/73'),
(15, 55, 'A film that made me question.', False, '7.0', '2023-05-17', 'https://example.com/critic/15/55'),
(15, 7, 'A film that made me cry.', False, '4.0', '2020-02-20', 'https://example.com/critic/15/7'),
(15, 49, 'An ambitious project that partially succeeds.', True, NULL, '2019-10-13', 'https://example.com/critic/15/49'),
(15, 76, 'A gripping narrative that keeps you on edge.', True, NULL, '2019-11-20', 'https://example.com/critic/15/76'),
(15, 35, 'Not my cup of tea.', True, '0.5', '2021-03-15', 'https://example.com/critic/15/35'),
(15, 56, 'A film that is a bold statement on society.', True, '1.5', '2021-04-07', 'https://example.com/critic/15/56'),
(15, 25, 'A film that made me angry.', False, NULL, '2024-10-28', 'https://example.com/critic/15/25'),
(16, 76, 'A film that is a poignant commentary on life.', True, NULL, '2023-11-20', 'https://example.com/critic/16/76'),
(16, 99, 'A film that resonates with contemporary issues.', False, '9.5', '2023-05-13', 'https://example.com/critic/16/99'),
(16, 4, 'Surprisingly good!', True, '3.5', '2020-05-25', 'https://example.com/critic/16/4'),
(16, 86, 'A film that made me angry.', True, '5.0', '2024-03-21', 'https://example.com/critic/16/86'),
(16, 29, 'A nuanced exploration of genre.', True, 'D', '2021-04-28', 'https://example.com/critic/16/29'),
(16, 57, 'A film that is a rollercoaster of emotions.', True, '6.0', '2024-01-01', 'https://example.com/critic/16/57'),
(16, 35, 'I was disappointed.', False, '5.0', '2024-07-01', 'https://example.com/critic/16/35'),
(16, 59, 'A film that feels like a missed opportunity.', False, '3.5', '2023-02-03', 'https://example.com/critic/16/59'),
(16, 54, 'A film that made me smile.', True, NULL, '2021-01-31', 'https://example.com/critic/16/54'),
(16, 32, 'A film that made me hope.', True, '5.0', '2022-09-10', 'https://example.com/critic/16/32'),
(16, 43, 'A film that made me angry.', True, 'F+', '2024-08-24', 'https://example.com/critic/16/43'),
(16, 67, 'A film that is both entertaining and thought provoking.', True, '1.0', '2020-08-28', 'https://example.com/critic/16/67'),
(16, 88, 'A disappointing sequel that lacks originality.', True, '1.0', '2022-02-19', 'https://example.com/critic/16/88'),
(16, 13, 'A film that made me angry.', False, NULL, '2021-01-31', 'https://example.com/critic/16/13'),
(16, 31, 'A film that feels both familiar and fresh.', True, '1.0', '2024-02-22', 'https://example.com/critic/16/31'),
(16, 75, 'A cinematic experience that lingers long after.', True, NULL, '2018-09-05', 'https://example.com/critic/16/75'),
(16, 70, 'A film that feels like a missed opportunity.', False, '3.5', '2024-08-14', 'https://example.com/critic/16/70'),
(16, 79, 'A film that is a blend of humor and drama.', False, 'D', '2018-11-21', 'https://example.com/critic/16/79'),
(16, 90, 'A film that is a bold statement on society.', True, '3.5', '2018-06-23', 'https://example.com/critic/16/90'),
(16, 22, 'A film that is a bold statement on society.', False, NULL, '2020-09-19', 'https://example.com/critic/16/22'),
(16, 11, 'A film that made me hate.', True, NULL, '2024-09-24', 'https://example.com/critic/16/11'),
(16, 95, 'Great cast and story!', True, '4.0', '2021-04-05', 'https://example.com/critic/16/95'),
(16, 41, 'A cinematic triumph that deserves accolades.', False, '2.0', '2023-12-31', 'https://example.com/critic/16/41'),
(16, 9, 'A film that struggles to find its footing.', False, '1.5', '2025-03-18', 'https://example.com/critic/16/9'),
(16, 69, 'A film that made me hope.', True, NULL, '2023-07-04', 'https://example.com/critic/16/69'),
(16, 78, 'A film that is both entertaining and thought provoking.', False, '3.5', '2023-08-17', 'https://example.com/critic/16/78'),
(16, 15, 'A film that made me smile.', True, '3.0', '2019-01-12', 'https://example.com/critic/16/15'),
(16, 14, 'A well-crafted thriller with unexpected twists.', False, '1.0', '2020-03-26', 'https://example.com/critic/16/14'),
(16, 49, 'A film that is a blend of humor and drama.', False, '8.5', '2022-05-23', 'https://example.com/critic/16/49'),
(16, 87, 'A film that made me hate.', False, '2.0', '2018-04-30', 'https://example.com/critic/16/87'),
(16, 39, 'A classic in the making.', False, 'F', '2023-05-24', 'https://example.com/critic/16/39'),
(16, 92, 'A gripping narrative that keeps you on edge.', True, '4.5', '2018-08-15', 'https://example.com/critic/16/92'),
(16, 61, 'A bit too long for my taste.', True, '7.0', '2024-06-14', 'https://example.com/critic/16/61'),
(16, 24, 'A refreshing take on a classic story.', True, '3.0', '2018-10-22', 'https://example.com/critic/16/24'),
(16, 37, 'A film that made me love.', True, '3.0', '2025-03-09', 'https://example.com/critic/16/37'),
(16, 62, 'A film that is a visual and auditory delight.', False, '2.5', '2023-01-05', 'https://example.com/critic/16/62'),
(16, 58, 'Overhyped in my opinion.', True, NULL, '2024-10-28', 'https://example.com/critic/16/58'),
(16, 56, 'A beautiful story.', True, '10.0', '2022-09-18', 'https://example.com/critic/16/56'),
(16, 42, 'A film that made me dream.', False, '7.5', '2018-11-11', 'https://example.com/critic/16/42'),
(16, 93, 'A missed opportunity with a talented cast.', True, '2.5', '2018-03-16', 'https://example.com/critic/16/93'),
(16, 2, 'A cinematic experience that lingers long after.', True, '4.0', '2018-09-13', 'https://example.com/critic/16/2'),
(16, 21, 'A bold reimagining of the original material.', False, NULL, '2021-05-28', 'https://example.com/critic/16/21'),
(16, 89, 'A cinematic experience that lingers long after.', False, NULL, '2020-11-15', 'https://example.com/critic/16/89'),
(16, 7, 'A film that is a masterclass in pacing.', True, '1.0', '2018-09-08', 'https://example.com/critic/16/7'),
(16, 65, 'Overhyped in my opinion.', False, '0.5', '2022-08-02', 'https://example.com/critic/16/65'),
(16, 64, 'A film that made me appreciate life.', False, '2.0', '2022-05-12', 'https://example.com/critic/16/64'),
(16, 80, 'A classic in the making.', True, '1.0', '2022-01-27', 'https://example.com/critic/16/80'),
(16, 3, 'A beautiful story.', False, 'C+', '2019-07-01', 'https://example.com/critic/16/3'),
(16, 96, 'A film that is a poignant commentary on life.', True, '3.5', '2018-12-27', 'https://example.com/critic/16/96'),
(16, 25, 'Technically masterful but emotionally distant.', True, NULL, '2019-01-12', 'https://example.com/critic/16/25'),
(16, 73, 'Striking visuals but a predictable plot.', False, NULL, '2018-04-10', 'https://example.com/critic/16/73'),
(16, 51, 'A bit too long for my taste.', True, '2.5', '2024-11-19', 'https://example.com/critic/16/51'),
(17, 52, 'A film that is visually stunning but narratively weak.', True, '8.5', '2025-03-24', 'https://example.com/critic/17/52'),
(17, 5, 'A film that made me laugh.', True, '4.0', '2019-10-31', 'https://example.com/critic/17/5'),
(17, 38, 'I was disappointed.', False, 'F-', '2018-04-14', 'https://example.com/critic/17/38'),
(17, 12, 'A film that is a bold statement on society.', True, '3.0', '2023-10-30', 'https://example.com/critic/17/12'),
(17, 92, 'Fails to deliver on its intriguing premise.', True, '1.0', '2019-04-23', 'https://example.com/critic/17/92'),
(17, 25, 'Striking visuals but a predictable plot.', True, '2.5', '2022-06-19', 'https://example.com/critic/17/25'),
(17, 87, 'A film that is a blend of humor and drama.', True, '3.0', '2019-11-20', 'https://example.com/critic/17/87'),
(17, 56, 'A nuanced exploration of genre.', True, '3.5', '2023-05-17', 'https://example.com/critic/17/56'),
(17, 15, 'A classic in the making.', False, '2.5', '2021-07-11', 'https://example.com/critic/17/15'),
(17, 8, 'A missed opportunity with a talented cast.', True, NULL, '2023-09-21', 'https://example.com/critic/17/8'),
(17, 51, 'A missed opportunity with a talented cast.', False, '1.5', '2019-09-01', 'https://example.com/critic/17/51'),
(17, 11, 'A bold reimagining of the original material.', False, '8.0', '2019-05-28', 'https://example.com/critic/17/11'),
(17, 16, 'A film that made me appreciate life.', False, '3.5', '2018-10-03', 'https://example.com/critic/17/16'),
(17, 73, 'An absolute masterpiece!', False, '3.0', '2019-02-23', 'https://example.com/critic/17/73'),
(17, 99, 'A film that struggles to find its footing.', False, '9.0', '2022-02-14', 'https://example.com/critic/17/99'),
(17, 20, 'A disappointing sequel that lacks originality.', True, NULL, '2024-02-29', 'https://example.com/critic/17/20'),
(17, 48, 'A film that made me question.', True, '0.5', '2021-09-11', 'https://example.com/critic/17/48'),
(17, 59, 'A film that feels both familiar and fresh.', False, '1.5', '2023-09-17', 'https://example.com/critic/17/59'),
(17, 71, 'Not my cup of tea.', False, '6.5', '2020-07-14', 'https://example.com/critic/17/71'),
(17, 36, 'A film that is a rollercoaster of emotions.', True, '4.5', '2021-04-17', 'https://example.com/critic/17/36'),
(17, 34, 'A visual feast that lacks emotional depth.', True, '3.5', '2024-09-12', 'https://example.com/critic/17/34'),
(17, 41, 'A film that is a visual and auditory delight.', True, '4.0', '2020-04-07', 'https://example.com/critic/17/41'),
(17, 49, 'An ambitious project that partially succeeds.', True, '4.0', '2023-01-29', 'https://example.com/critic/17/49'),
(17, 95, 'A film that is a feast for the senses.', True, '2.5', '2020-09-22', 'https://example.com/critic/17/95'),
(17, 17, 'A film that made me angry.', False, 'D-', '2023-11-24', 'https://example.com/critic/17/17'),
(17, 98, 'A well-crafted thriller with unexpected twists.', True, NULL, '2018-12-27', 'https://example.com/critic/17/98'),
(17, 35, 'A heartfelt story that resonates deeply.', True, '9.5', '2021-02-25', 'https://example.com/critic/17/35'),
(17, 50, 'A film that made me believe.', True, '0.5', '2018-04-05', 'https://example.com/critic/17/50'),
(17, 74, 'A film that is both entertaining and thought provoking.', True, '2.5', '2019-04-26', 'https://example.com/critic/17/74'),
(17, 65, 'I loved the cinematography.', True, '0.5', '2018-07-09', 'https://example.com/critic/17/65'),
(17, 9, 'A film that feels like a missed opportunity.', False, 'C', '2019-11-15', 'https://example.com/critic/17/9'),
(17, 93, 'A film that captivates with its originality.', False, NULL, '2020-04-14', 'https://example.com/critic/17/93'),
(17, 28, 'I didnt get the hype.', True, 'C', '2023-03-17', 'https://example.com/critic/17/28'),
(17, 79, 'A film that made me smile.', False, '9.0', '2018-10-21', 'https://example.com/critic/17/79'),
(17, 96, 'A film that made me laugh.', True, '1.0', '2024-03-07', 'https://example.com/critic/17/96'),
(17, 91, 'Could have been better.', True, 'D+', '2019-09-30', 'https://example.com/critic/17/91'),
(17, 42, 'One of my favorites!', True, NULL, '2018-01-23', 'https://example.com/critic/17/42'),
(17, 72, 'Surprisingly good!', True, '1.5', '2024-05-05', 'https://example.com/critic/17/72'),
(17, 88, 'A film that made me think.', True, 'D-', '2020-10-13', 'https://example.com/critic/17/88'),
(18, 12, 'Fails to deliver on its intriguing premise.', False, '10.0', '2018-04-22', 'https://example.com/critic/18/12'),
(18, 47, 'A film that made me smile.', True, 'D-', '2023-11-12', 'https://example.com/critic/18/47'),
(18, 21, 'A film that struggles to find its footing.', False, '2.5', '2023-03-20', 'https://example.com/critic/18/21'),
(18, 99, 'A film that is a bold statement on society.', True, '2.5', '2018-02-25', 'https://example.com/critic/18/99'),
(18, 88, 'A poignant exploration of human relationships.', False, '5.0', '2023-05-24', 'https://example.com/critic/18/88'),
(18, 79, 'A cinematic experience that lingers long after.', True, '3.0', '2024-02-13', 'https://example.com/critic/18/79'),
(18, 22, 'The acting was top notch.', True, '4.5', '2024-11-28', 'https://example.com/critic/18/22'),
(18, 46, 'A film that pushes boundaries and expectations.', True, '3.5', '2020-02-27', 'https://example.com/critic/18/46'),
(18, 78, 'I didnt get the hype.', False, '0.5', '2022-05-08', 'https://example.com/critic/18/78'),
(18, 60, 'A film that made me question.', False, '4.0', '2024-06-13', 'https://example.com/critic/18/60'),
(18, 35, 'A visual feast that lacks emotional depth.', False, '0.5', '2020-11-17', 'https://example.com/critic/18/35'),
(18, 41, 'A film that is a journey through time and space.', True, '1.0', '2022-04-25', 'https://example.com/critic/18/41'),
(18, 2, 'A classic in the making.', True, 'F-', '2023-11-02', 'https://example.com/critic/18/2'),
(18, 43, 'A film that feels like a missed opportunity.', False, '0.5', '2024-09-03', 'https://example.com/critic/18/43'),
(18, 90, 'A film that demands your attention.', True, '7.0', '2022-06-29', 'https://example.com/critic/18/90'),
(18, 73, 'A fun watch with friends.', True, '3.5', '2020-11-17', 'https://example.com/critic/18/73'),
(18, 1, 'A film that resonates with contemporary issues.', False, '1.0', '2023-02-18', 'https://example.com/critic/18/1'),
(18, 24, 'A film that is a blend of humor and drama.', True, NULL, '2021-05-18', 'https://example.com/critic/18/24'),
(18, 44, 'A visual feast that lacks emotional depth.', True, '7.5', '2023-06-02', 'https://example.com/critic/18/44'),
(18, 53, 'A cinematic triumph that deserves accolades.', True, 'B+', '2023-08-27', 'https://example.com/critic/18/53'),
(18, 82, 'Fails to deliver on its intriguing premise.', False, '0.5', '2024-05-14', 'https://example.com/critic/18/82'),
(18, 97, 'A film that made me laugh.', True, '1.0', '2023-07-21', 'https://example.com/critic/18/97'),
(18, 76, 'Surprisingly good!', False, '2.0', '2021-10-19', 'https://example.com/critic/18/76'),
(18, 27, 'A film that made me laugh.', False, '3.0', '2022-06-18', 'https://example.com/critic/18/27'),
(18, 74, 'A bit too long for my taste.', False, '6.5', '2024-08-19', 'https://example.com/critic/18/74'),
(18, 14, 'A film that is both entertaining and thought provoking.', True, '4.0', '2023-07-02', 'https://example.com/critic/18/14'),
(18, 62, 'A film that made me dream.', True, '3.5', '2021-12-01', 'https://example.com/critic/18/62'),
(18, 66, 'A bold reimagining of the original material.', True, '3.5', '2018-11-20', 'https://example.com/critic/18/66'),
(18, 15, 'A cinematic experience that lingers long after.', False, 'A-', '2024-09-05', 'https://example.com/critic/18/15'),
(18, 72, 'A film that made me think.', True, NULL, '2021-04-19', 'https://example.com/critic/18/72'),
(18, 81, 'A film that leaves a lasting impression.', True, '4.5', '2024-05-26', 'https://example.com/critic/18/81'),
(18, 40, 'A poignant exploration of human relationships.', True, '1.5', '2021-08-19', 'https://example.com/critic/18/40'),
(18, 48, 'A film that is a blend of humor and drama.', False, '2.0', '2018-09-22', 'https://example.com/critic/18/48'),
(18, 89, 'I was disappointed.', True, '1.0', '2019-03-23', 'https://example.com/critic/18/89'),
(18, 64, 'A film that made me angry.', True, 'A', '2021-01-04', 'https://example.com/critic/18/64'),
(18, 54, 'A fun watch with friends.', False, '4.0', '2024-09-28', 'https://example.com/critic/18/54'),
(18, 77, 'I was disappointed.', True, 'B+', '2023-04-26', 'https://example.com/critic/18/77'),
(18, 34, 'A heartfelt story that resonates deeply.', True, 'C-', '2023-05-01', 'https://example.com/critic/18/34'),
(18, 38, 'A film that is a rollercoaster of emotions.', True, 'C-', '2020-10-03', 'https://example.com/critic/18/38'),
(18, 29, 'Understated performances elevate the film.', True, '0.5', '2024-05-30', 'https://example.com/critic/18/29'),
(18, 36, 'A missed opportunity with a talented cast.', False, '4.0', '2024-05-10', 'https://example.com/critic/18/36'),
(18, 84, 'An emotional rollercoaster.', False, '1.5', '2020-03-10', 'https://example.com/critic/18/84'),
(18, 20, 'A film that made me love.', False, 'D-', '2021-11-22', 'https://example.com/critic/18/20'),
(18, 95, 'A missed opportunity with a talented cast.', True, '1.0', '2018-04-18', 'https://example.com/critic/18/95'),
(18, 10, 'Totally underrated.', True, '1.5', '2018-03-06', 'https://example.com/critic/18/10'),
(18, 7, 'A film that is a visual and auditory delight.', True, '2.0', '2022-08-25', 'https://example.com/critic/18/7'),
(18, 59, 'A film that is a rollercoaster of emotions.', False, '1.0', '2024-08-04', 'https://example.com/critic/18/59'),
(18, 16, 'A film that made me reflect.', True, '0.5', '2021-11-14', 'https://example.com/critic/18/16'),
(18, 18, 'A well-crafted thriller with unexpected twists.', True, '3.5', '2022-11-15', 'https://example.com/critic/18/18'),
(18, 32, 'A film that made me think.', True, '7.5', '2024-01-30', 'https://example.com/critic/18/32'),
(18, 86, 'A poignant exploration of human relationships.', False, NULL, '2024-02-06', 'https://example.com/critic/18/86'),
(18, 63, 'A film that made me hate.', True, NULL, '2020-01-17', 'https://example.com/critic/18/63'),
(18, 30, 'A bold reimagining of the original material.', True, '5.0', '2022-08-08', 'https://example.com/critic/18/30'),
(18, 31, 'A film that is a poignant commentary on life.', True, '2.5', '2023-12-12', 'https://example.com/critic/18/31'),
(18, 4, 'Striking visuals but a predictable plot.', False, 'C', '2019-11-23', 'https://example.com/critic/18/4'),
(18, 3, 'A refreshing take on a classic story.', True, NULL, '2022-09-05', 'https://example.com/critic/18/3'),
(18, 50, 'A refreshing take on a classic story.', True, 'F', '2018-06-20', 'https://example.com/critic/18/50'),
(18, 11, 'A film that demands your attention.', True, '2.5', '2021-04-05', 'https://example.com/critic/18/11'),
(18, 68, 'An absolute masterpiece!', True, '6.0', '2024-05-09', 'https://example.com/critic/18/68'),
(18, 71, 'A film that is a feast for the senses.', False, '2.0', '2024-08-02', 'https://example.com/critic/18/71'),
(18, 57, 'A film that is a testament to the directors vision.', False, 'F+', '2018-10-21', 'https://example.com/critic/18/57'),
(18, 13, 'A film that made me hope.', False, 'D-', '2024-07-16', 'https://example.com/critic/18/13'),
(18, 28, 'Understated performances elevate the film.', False, '6.0', '2019-04-19', 'https://example.com/critic/18/28'),
(18, 19, 'Surprisingly good!', False, '2.5', '2019-01-06', 'https://example.com/critic/18/19'),
(18, 55, 'A refreshing take on a classic story.', True, '4.0', '2018-05-27', 'https://example.com/critic/18/55'),
(18, 23, 'A beautiful story.', True, '10.0', '2021-03-18', 'https://example.com/critic/18/23'),
(18, 61, 'A film that made me angry.', True, NULL, '2022-03-04', 'https://example.com/critic/18/61'),
(18, 96, 'A cinematic triumph that deserves accolades.', False, '3.0', '2024-08-17', 'https://example.com/critic/18/96'),
(18, 83, 'Technically masterful but emotionally distant.', True, '2.5', '2018-08-15', 'https://example.com/critic/18/83'),
(18, 85, 'A must see for everyone.', True, 'C+', '2025-04-25', 'https://example.com/critic/18/85'),
(18, 8, 'A film that made me hate.', True, 'D', '2019-07-23', 'https://example.com/critic/18/8'),
(18, 56, 'A disappointing sequel that lacks originality.', True, '6.0', '2025-01-08', 'https://example.com/critic/18/56'),
(18, 65, 'A film that made me hate.', False, '8.0', '2018-03-05', 'https://example.com/critic/18/65'),
(18, 52, 'A cinematic experience that lingers long after.', False, 'C+', '2024-12-29', 'https://example.com/critic/18/52'),
(18, 51, 'Totally underrated.', False, '4.0', '2023-01-18', 'https://example.com/critic/18/51'),
(18, 33, 'One of my favorites!', True, '3.0', '2021-09-06', 'https://example.com/critic/18/33'),
(18, 26, 'An exhilarating blend of style and substance.', False, '3.0', '2020-09-04', 'https://example.com/critic/18/26'),
(18, 80, 'One of my favorites!', False, '1.5', '2023-06-11', 'https://example.com/critic/18/80'),
(18, 70, 'A film that made me hope.', False, NULL, '2020-02-10', 'https://example.com/critic/18/70'),
(18, 6, 'A film that made me cry.', False, '6.5', '2024-01-21', 'https://example.com/critic/18/6'),
(18, 37, 'I was disappointed.', False, NULL, '2025-02-05', 'https://example.com/critic/18/37'),
(18, 67, 'An exhilarating blend of style and substance.', False, NULL, '2021-05-14', 'https://example.com/critic/18/67'),
(18, 98, 'Technically masterful but emotionally distant.', True, '0.5', '2022-11-21', 'https://example.com/critic/18/98'),
(18, 49, 'A film that made me understand.', True, 'B', '2019-11-27', 'https://example.com/critic/18/49'),
(18, 94, 'An exhilarating blend of style and substance.', True, '7.0', '2023-04-09', 'https://example.com/critic/18/94'),
(18, 69, 'A film that made me question.', True, '4.0', '2024-03-03', 'https://example.com/critic/18/69'),
(18, 9, 'A film that is a rollercoaster of emotions.', True, 'D+', '2021-04-21', 'https://example.com/critic/18/9'),
(18, 92, 'A film that made me think.', False, '9.0', '2025-03-13', 'https://example.com/critic/18/92'),
(18, 25, 'Surprisingly good!', False, '0.5', '2023-03-20', 'https://example.com/critic/18/25'),
(19, 17, 'A film that made me angry.', True, NULL, '2021-08-08', 'https://example.com/critic/19/17'),
(19, 86, 'A film that made me happy.', True, NULL, '2021-02-05', 'https://example.com/critic/19/86'),
(19, 45, 'A film that is a journey through time and space.', True, '2.0', '2018-11-10', 'https://example.com/critic/19/45'),
(19, 7, 'A beautiful story.', True, NULL, '2019-12-25', 'https://example.com/critic/19/7'),
(19, 81, 'A film that captivates with its originality.', True, '3.0', '2021-02-07', 'https://example.com/critic/19/81'),
(19, 50, 'A film that is a bold statement on society.', False, NULL, '2022-04-21', 'https://example.com/critic/19/50'),
(19, 94, 'An absolute masterpiece!', True, '2.0', '2024-08-25', 'https://example.com/critic/19/94'),
(19, 96, 'An ambitious project that partially succeeds.', False, '5.0', '2018-04-26', 'https://example.com/critic/19/96'),
(19, 82, 'A captivating performance by the lead actor.', True, '8.5', '2020-01-12', 'https://example.com/critic/19/82'),
(19, 83, 'A film that excels in its character development.', False, NULL, '2024-12-15', 'https://example.com/critic/19/83'),
(19, 73, 'Fails to deliver on its intriguing premise.', True, '2.0', '2023-04-18', 'https://example.com/critic/19/73'),
(19, 27, 'Great cast and story!', False, NULL, '2020-08-14', 'https://example.com/critic/19/27'),
(19, 43, 'One of my favorites!', False, '1.5', '2022-05-16', 'https://example.com/critic/19/43'),
(19, 36, 'A film that made me love.', True, 'B-', '2024-08-16', 'https://example.com/critic/19/36'),
(19, 26, 'A poignant exploration of human relationships.', True, NULL, '2018-04-24', 'https://example.com/critic/19/26'),
(19, 28, 'A film that made me angry.', True, '0.5', '2019-05-17', 'https://example.com/critic/19/28'),
(19, 63, 'A must see for everyone.', True, NULL, '2025-04-05', 'https://example.com/critic/19/63'),
(19, 79, 'A film that made me laugh.', True, 'B', '2022-09-03', 'https://example.com/critic/19/79'),
(19, 85, 'A film that made me hate.', True, 'D+', '2023-02-04', 'https://example.com/critic/19/85'),
(19, 38, 'A film that made me angry.', True, '0.5', '2019-03-16', 'https://example.com/critic/19/38'),
(19, 2, 'A gripping narrative that keeps you on edge.', True, NULL, '2023-02-18', 'https://example.com/critic/19/2'),
(19, 69, 'A film that made me feel.', True, '0.5', '2024-09-06', 'https://example.com/critic/19/69'),
(19, 65, 'A film that made me reflect.', True, 'C+', '2023-11-03', 'https://example.com/critic/19/65'),
(19, 57, 'A bit too long for my taste.', True, '1.5', '2019-11-29', 'https://example.com/critic/19/57'),
(19, 71, 'Understated performances elevate the film.', True, '5.0', '2024-06-07', 'https://example.com/critic/19/71'),
(19, 58, 'A refreshing take on a classic story.', False, 'A-', '2018-11-04', 'https://example.com/critic/19/58'),
(19, 88, 'A film that is a journey through time and space.', True, '3.5', '2022-09-08', 'https://example.com/critic/19/88'),
(19, 46, 'A bold reimagining of the original material.', True, '4.0', '2021-10-24', 'https://example.com/critic/19/46'),
(19, 23, 'An absolute masterpiece!', True, '1.0', '2024-08-26', 'https://example.com/critic/19/23'),
(19, 35, 'A film that made me angry.', True, NULL, '2023-07-12', 'https://example.com/critic/19/35'),
(19, 14, 'A film that is visually stunning but narratively weak.', True, '3.0', '2020-06-25', 'https://example.com/critic/19/14'),
(19, 93, 'A film that captivates with its originality.', True, '2.5', '2019-08-19', 'https://example.com/critic/19/93'),
(19, 41, 'A film that challenges conventional narratives.', True, NULL, '2023-01-14', 'https://example.com/critic/19/41'),
(19, 68, 'A film that is a bold statement on society.', True, '3.5', '2021-08-16', 'https://example.com/critic/19/68'),
(19, 20, 'I didnt get the hype.', True, '6.0', '2021-08-28', 'https://example.com/critic/19/20'),
(19, 59, 'A film that is a poignant commentary on life.', True, NULL, '2018-07-03', 'https://example.com/critic/19/59'),
(20, 80, 'A film that made me smile.', True, '3.5', '2021-04-23', 'https://example.com/critic/20/80'),
(20, 26, 'A heartfelt story that resonates deeply.', True, '3.0', '2025-03-08', 'https://example.com/critic/20/26'),
(20, 13, 'A gripping narrative that keeps you on edge.', True, '3.0', '2021-04-11', 'https://example.com/critic/20/13'),
(20, 54, 'A film that made me feel.', False, '2.0', '2020-03-21', 'https://example.com/critic/20/54'),
(20, 92, 'A film that made me cry.', True, '2.0', '2021-04-16', 'https://example.com/critic/20/92'),
(20, 69, 'Not my cup of tea.', False, '2.0', '2023-04-05', 'https://example.com/critic/20/69'),
(20, 3, 'A film that made me laugh.', True, '3.5', '2024-06-08', 'https://example.com/critic/20/3'),
(20, 74, 'A disappointing sequel that lacks originality.', True, 'F', '2020-03-19', 'https://example.com/critic/20/74'),
(20, 42, 'A film that is a visual and auditory delight.', True, NULL, '2019-12-02', 'https://example.com/critic/20/42'),
(20, 79, 'A film that made me angry.', True, '3.5', '2020-11-17', 'https://example.com/critic/20/79'),
(20, 16, 'A film that feels like a missed opportunity.', True, '1.0', '2019-12-20', 'https://example.com/critic/20/16'),
(20, 86, 'A film that made me angry.', True, '3.5', '2024-09-14', 'https://example.com/critic/20/86'),
(20, 14, 'A nuanced exploration of genre.', True, 'D-', '2020-06-19', 'https://example.com/critic/20/14'),
(20, 91, 'A beautiful story.', False, '7.0', '2024-11-10', 'https://example.com/critic/20/91'),
(20, 17, 'A missed opportunity with a talented cast.', True, '7.0', '2022-07-23', 'https://example.com/critic/20/17'),
(20, 25, 'A return to form for the director.', True, NULL, '2021-01-18', 'https://example.com/critic/20/25'),
(20, 96, 'An absolute masterpiece!', True, 'B-', '2021-08-13', 'https://example.com/critic/20/96'),
(20, 87, 'Surprisingly good!', False, '7.0', '2019-05-29', 'https://example.com/critic/20/87'),
(20, 7, 'A film that captivates with its originality.', False, '0.5', '2024-05-18', 'https://example.com/critic/20/7'),
(20, 43, 'A visual feast that lacks emotional depth.', True, NULL, '2018-09-16', 'https://example.com/critic/20/43'),
(20, 49, 'A film that made me question.', True, NULL, '2018-07-08', 'https://example.com/critic/20/49'),
(20, 12, 'A well-crafted thriller with unexpected twists.', True, 'F+', '2018-01-10', 'https://example.com/critic/20/12'),
(20, 89, 'A film that struggles to find its footing.', True, NULL, '2019-02-04', 'https://example.com/critic/20/89'),
(20, 98, 'A bold reimagining of the original material.', False, NULL, '2024-07-15', 'https://example.com/critic/20/98'),
(20, 40, 'A poignant exploration of human relationships.', True, '3.0', '2024-06-16', 'https://example.com/critic/20/40'),
(20, 20, 'A visual feast that lacks emotional depth.', False, '2.5', '2019-11-12', 'https://example.com/critic/20/20'),
(20, 99, 'A film that made me smile.', False, '3.5', '2024-05-09', 'https://example.com/critic/20/99'),
(20, 15, 'Not my cup of tea.', True, 'A-', '2022-01-05', 'https://example.com/critic/20/15'),
(20, 38, 'A film that is a blend of humor and drama.', True, '1.0', '2022-05-17', 'https://example.com/critic/20/38'),
(20, 36, 'I loved the cinematography.', True, '3.0', '2021-09-16', 'https://example.com/critic/20/36'),
(20, 35, 'A masterclass in storytelling and direction.', True, NULL, '2022-06-24', 'https://example.com/critic/20/35'),
(20, 6, 'A film that made me smile.', True, NULL, '2022-03-16', 'https://example.com/critic/20/6'),
(20, 57, 'A film that is a poignant commentary on life.', False, '1.5', '2018-02-27', 'https://example.com/critic/20/57'),
(20, 82, 'A bit too long for my taste.', True, '1.0', '2022-08-08', 'https://example.com/critic/20/82'),
(20, 59, 'A film that made me question.', True, NULL, '2021-12-24', 'https://example.com/critic/20/59'),
(20, 28, 'A fun watch with friends.', False, 'D', '2025-04-24', 'https://example.com/critic/20/28'),
(20, 45, 'A film that is both entertaining and thought provoking.', False, '0.5', '2020-04-16', 'https://example.com/critic/20/45'),
(20, 67, 'A gripping narrative that keeps you on edge.', False, NULL, '2020-08-29', 'https://example.com/critic/20/67'),
(20, 53, 'A bit too long for my taste.', True, NULL, '2024-01-14', 'https://example.com/critic/20/53'),
(20, 33, 'A film that made me hate.', True, 'F+', '2020-05-03', 'https://example.com/critic/20/33'),
(20, 29, 'A film that made me hope.', True, '3.0', '2023-05-04', 'https://example.com/critic/20/29'),
(20, 78, 'A film that struggles to find its footing.', False, NULL, '2024-07-03', 'https://example.com/critic/20/78'),
(20, 48, 'An ambitious project that partially succeeds.', True, NULL, '2025-02-20', 'https://example.com/critic/20/48'),
(20, 68, 'Understated performances elevate the film.', False, 'C-', '2021-07-03', 'https://example.com/critic/20/68'),
(20, 37, 'A heartfelt story that resonates deeply.', True, '2.5', '2020-09-23', 'https://example.com/critic/20/37'),
(20, 70, 'A film that made me believe.', True, '3.5', '2024-01-27', 'https://example.com/critic/20/70'),
(20, 64, 'A film that made me angry.', True, NULL, '2019-07-11', 'https://example.com/critic/20/64'),
(20, 65, 'A bit too long for my taste.', True, '1.5', '2019-04-07', 'https://example.com/critic/20/65'),
(21, 18, 'A film that made me hate.', True, '4.5', '2018-09-14', 'https://example.com/critic/21/18'),
(21, 62, 'A film that is a rollercoaster of emotions.', True, NULL, '2018-06-06', 'https://example.com/critic/21/62'),
(21, 35, 'A film that challenges conventional narratives.', True, '3.5', '2025-03-13', 'https://example.com/critic/21/35'),
(21, 36, 'A bold reimagining of the original material.', True, '1.0', '2018-01-23', 'https://example.com/critic/21/36'),
(21, 96, 'A film that is a bold statement on society.', False, '9.0', '2022-12-03', 'https://example.com/critic/21/96'),
(21, 89, 'A film that is a rollercoaster of emotions.', False, '1.0', '2018-01-22', 'https://example.com/critic/21/89'),
(21, 70, 'A film that feels like a missed opportunity.', True, NULL, '2018-02-05', 'https://example.com/critic/21/70'),
(21, 51, 'A film that made me question.', True, '1.0', '2021-12-15', 'https://example.com/critic/21/51'),
(21, 85, 'A film that made me angry.', True, '2.5', '2024-11-04', 'https://example.com/critic/21/85'),
(21, 80, 'A film that made me cry.', False, 'A', '2018-07-28', 'https://example.com/critic/21/80'),
(21, 40, 'A film that made me laugh.', False, 'A-', '2024-10-29', 'https://example.com/critic/21/40'),
(21, 83, 'A film that made me happy.', False, '5.0', '2022-01-24', 'https://example.com/critic/21/83'),
(21, 27, 'Understated performances elevate the film.', True, '1.5', '2021-10-01', 'https://example.com/critic/21/27'),
(21, 64, 'A film that leaves a lasting impression.', True, 'F', '2022-09-29', 'https://example.com/critic/21/64'),
(21, 60, 'Could have been better.', True, '1.5', '2023-02-18', 'https://example.com/critic/21/60'),
(21, 25, 'A film that made me reflect.', False, NULL, '2020-01-17', 'https://example.com/critic/21/25'),
(21, 97, 'A film that leaves a lasting impression.', True, 'B+', '2018-05-08', 'https://example.com/critic/21/97'),
(21, 82, 'A film that made me happy.', True, '8.5', '2020-10-17', 'https://example.com/critic/21/82'),
(21, 47, 'A film that excels in its character development.', True, NULL, '2022-01-05', 'https://example.com/critic/21/47'),
(21, 90, 'A film that is a blend of humor and drama.', False, NULL, '2019-10-03', 'https://example.com/critic/21/90'),
(21, 81, 'A film that made me cry.', False, '8.5', '2019-11-05', 'https://example.com/critic/21/81'),
(21, 48, 'A film that made me love.', True, '0.5', '2025-01-15', 'https://example.com/critic/21/48'),
(21, 20, 'A film that made me dream.', True, '4.0', '2022-09-07', 'https://example.com/critic/21/20'),
(21, 69, 'A film that made me feel.', False, '0.5', '2018-07-01', 'https://example.com/critic/21/69'),
(21, 95, 'Totally underrated.', True, '0.5', '2018-01-14', 'https://example.com/critic/21/95'),
(21, 74, 'A poignant exploration of human relationships.', True, '2.0', '2022-01-14', 'https://example.com/critic/21/74'),
(21, 61, 'A film that made me angry.', False, '0.5', '2022-11-29', 'https://example.com/critic/21/61'),
(21, 75, 'A film that pushes boundaries and expectations.', True, '3.5', '2020-11-02', 'https://example.com/critic/21/75'),
(21, 54, 'A missed opportunity with a talented cast.', False, '1.0', '2023-06-09', 'https://example.com/critic/21/54'),
(21, 12, 'Totally underrated.', True, '4.5', '2018-02-26', 'https://example.com/critic/21/12'),
(21, 100, 'A disappointing sequel that lacks originality.', True, '1.0', '2019-08-04', 'https://example.com/critic/21/100'),
(21, 21, 'A film that leaves a lasting impression.', False, '2.0', '2024-11-26', 'https://example.com/critic/21/21'),
(21, 24, 'A film that made me feel.', True, '8.5', '2018-12-10', 'https://example.com/critic/21/24'),
(21, 32, 'The acting was top notch.', True, '2.5', '2020-06-17', 'https://example.com/critic/21/32'),
(21, 26, 'A gripping narrative that keeps you on edge.', True, NULL, '2019-04-09', 'https://example.com/critic/21/26'),
(21, 94, 'Surprisingly good!', True, '8.0', '2022-11-01', 'https://example.com/critic/21/94'),
(21, 4, 'A film that is a masterclass in pacing.', True, '2.5', '2021-03-03', 'https://example.com/critic/21/4'),
(21, 31, 'A film that is a rollercoaster of emotions.', True, '5.0', '2022-07-06', 'https://example.com/critic/21/31'),
(21, 50, 'Striking visuals but a predictable plot.', True, '5.0', '2018-05-29', 'https://example.com/critic/21/50'),
(21, 5, 'A film that made me smile.', True, NULL, '2022-09-25', 'https://example.com/critic/21/5'),
(21, 17, 'Could have been better.', False, '1.0', '2022-07-02', 'https://example.com/critic/21/17'),
(21, 56, 'A film that is a journey through time and space.', False, '4.0', '2018-07-20', 'https://example.com/critic/21/56'),
(21, 11, 'A film that excels in its character development.', False, '0.5', '2022-09-19', 'https://example.com/critic/21/11'),
(21, 33, 'A film that excels in its character development.', True, NULL, '2018-10-28', 'https://example.com/critic/21/33'),
(21, 30, 'Totally underrated.', False, 'C', '2024-10-08', 'https://example.com/critic/21/30'),
(21, 2, 'A film that made me hope.', True, NULL, '2020-07-26', 'https://example.com/critic/21/2'),
(21, 99, 'A fun watch with friends.', True, '7.5', '2024-08-15', 'https://example.com/critic/21/99'),
(21, 7, 'A cinematic experience that lingers long after.', True, '1.0', '2021-07-20', 'https://example.com/critic/21/7'),
(21, 6, 'A disappointing sequel that lacks originality.', True, 'F', '2020-07-31', 'https://example.com/critic/21/6'),
(21, 84, 'An ambitious project that partially succeeds.', True, 'F+', '2022-04-21', 'https://example.com/critic/21/84'),
(21, 23, 'A visual feast that lacks emotional depth.', True, '1.0', '2022-10-11', 'https://example.com/critic/21/23'),
(21, 76, 'A film that is visually stunning but narratively weak.', True, '1.0', '2019-06-30', 'https://example.com/critic/21/76'),
(21, 37, 'A refreshing take on a classic story.', True, '0.5', '2022-01-10', 'https://example.com/critic/21/37'),
(21, 71, 'A film that made me believe.', True, '4.0', '2021-05-10', 'https://example.com/critic/21/71'),
(21, 1, 'A film that is a feast for the senses.', False, '4.5', '2024-08-26', 'https://example.com/critic/21/1'),
(21, 78, 'A fun watch with friends.', True, '3.0', '2018-06-21', 'https://example.com/critic/21/78'),
(21, 29, 'A refreshing take on a classic story.', True, NULL, '2020-07-08', 'https://example.com/critic/21/29'),
(21, 34, 'A fun watch with friends.', False, NULL, '2023-09-11', 'https://example.com/critic/21/34'),
(21, 38, 'A film that is a bold statement on society.', True, NULL, '2021-10-05', 'https://example.com/critic/21/38'),
(21, 46, 'A disappointing sequel that lacks originality.', True, '6.0', '2023-07-16', 'https://example.com/critic/21/46'),
(21, 13, 'A film that pushes boundaries and expectations.', True, '4.0', '2019-08-16', 'https://example.com/critic/21/13'),
(21, 39, 'A film that captivates with its originality.', True, '1.0', '2022-06-23', 'https://example.com/critic/21/39'),
(21, 45, 'A film that pushes boundaries and expectations.', False, '5.0', '2024-06-09', 'https://example.com/critic/21/45'),
(21, 87, 'A film that captivates with its originality.', True, 'B+', '2018-12-27', 'https://example.com/critic/21/87'),
(21, 41, 'A beautiful story.', False, 'D', '2023-11-22', 'https://example.com/critic/21/41'),
(21, 8, 'A well-crafted thriller with unexpected twists.', True, 'A-', '2025-02-09', 'https://example.com/critic/21/8'),
(21, 63, 'A film that is a poignant commentary on life.', True, 'C-', '2025-03-22', 'https://example.com/critic/21/63'),
(21, 28, 'Not my cup of tea.', False, 'A', '2023-02-09', 'https://example.com/critic/21/28'),
(21, 91, 'I would not recommend it.', True, 'A-', '2018-06-16', 'https://example.com/critic/21/91'),
(21, 93, 'I loved the cinematography.', True, 'D-', '2018-03-31', 'https://example.com/critic/21/93'),
(21, 43, 'A film that is a poignant commentary on life.', True, '2.5', '2024-09-22', 'https://example.com/critic/21/43'),
(21, 73, 'Fails to deliver on its intriguing premise.', True, '0.5', '2024-01-28', 'https://example.com/critic/21/73'),
(21, 65, 'A film that is both entertaining and thought provoking.', True, 'A+', '2020-08-12', 'https://example.com/critic/21/65'),
(21, 57, 'A nuanced exploration of genre.', True, NULL, '2024-03-16', 'https://example.com/critic/21/57'),
(21, 3, 'A film that made me cry.', False, '4.0', '2025-01-01', 'https://example.com/critic/21/3'),
(22, 54, 'I was disappointed.', False, '3.0', '2023-04-25', 'https://example.com/critic/22/54'),
(22, 89, 'An exhilarating blend of style and substance.', True, '3.0', '2018-02-23', 'https://example.com/critic/22/89'),
(22, 28, 'A film that captivates with its originality.', True, 'F', '2023-04-06', 'https://example.com/critic/22/28'),
(22, 60, 'I didnt get the hype.', True, NULL, '2019-05-17', 'https://example.com/critic/22/60'),
(22, 98, 'A film that captivates with its originality.', True, 'D', '2022-07-12', 'https://example.com/critic/22/98'),
(22, 57, 'A film that made me happy.', False, '2.0', '2022-10-30', 'https://example.com/critic/22/57'),
(22, 93, 'A film that resonates with contemporary issues.', False, '7.5', '2023-05-31', 'https://example.com/critic/22/93'),
(22, 8, 'A bold reimagining of the original material.', True, '0.5', '2024-07-04', 'https://example.com/critic/22/8'),
(22, 86, 'Striking visuals but a predictable plot.', True, '2.0', '2024-04-14', 'https://example.com/critic/22/86'),
(22, 64, 'A film that made me laugh.', True, '7.5', '2020-09-26', 'https://example.com/critic/22/64'),
(22, 1, 'Fails to deliver on its intriguing premise.', False, 'B+', '2024-08-19', 'https://example.com/critic/22/1'),
(22, 41, 'A visual feast that lacks emotional depth.', False, '8.5', '2021-09-02', 'https://example.com/critic/22/41'),
(22, 100, 'A film that made me angry.', True, '5.0', '2021-10-19', 'https://example.com/critic/22/100'),
(22, 23, 'Overhyped in my opinion.', True, '7.5', '2023-04-13', 'https://example.com/critic/22/23'),
(23, 92, 'A film that pushes boundaries and expectations.', True, '2.0', '2022-12-09', 'https://example.com/critic/23/92'),
(23, 47, 'A masterclass in storytelling and direction.', True, NULL, '2018-03-28', 'https://example.com/critic/23/47'),
(23, 41, 'A bold reimagining of the original material.', True, '4.5', '2023-12-19', 'https://example.com/critic/23/41'),
(23, 6, 'One of my favorites!', True, '4.5', '2024-01-04', 'https://example.com/critic/23/6'),
(23, 81, 'A missed opportunity with a talented cast.', True, '6.5', '2021-06-06', 'https://example.com/critic/23/81'),
(23, 43, 'A film that captivates with its originality.', False, NULL, '2020-02-27', 'https://example.com/critic/23/43'),
(23, 57, 'A heartfelt story that resonates deeply.', True, NULL, '2023-09-28', 'https://example.com/critic/23/57'),
(23, 74, 'A film that made me reflect.', True, '0.5', '2022-08-09', 'https://example.com/critic/23/74'),
(23, 13, 'A film that demands your attention.', False, '5.0', '2023-09-11', 'https://example.com/critic/23/13'),
(23, 21, 'A film that struggles to find its footing.', True, '9.0', '2018-09-29', 'https://example.com/critic/23/21'),
(23, 68, 'A film that is both entertaining and thought provoking.', False, 'C+', '2018-09-13', 'https://example.com/critic/23/68'),
(23, 10, 'A film that made me dream.', True, '9.5', '2019-11-07', 'https://example.com/critic/23/10'),
(23, 50, 'A film that is a visual and auditory delight.', False, '1.0', '2024-01-06', 'https://example.com/critic/23/50'),
(23, 11, 'An exhilarating blend of style and substance.', True, '2.0', '2018-04-04', 'https://example.com/critic/23/11'),
(23, 39, 'Could have been better.', False, '2.0', '2018-08-29', 'https://example.com/critic/23/39'),
(23, 4, 'The acting was top notch.', True, '2.0', '2021-03-14', 'https://example.com/critic/23/4'),
(23, 37, 'A film that is a journey through time and space.', True, '2.5', '2020-02-23', 'https://example.com/critic/23/37'),
(23, 82, 'I didnt get the hype.', True, NULL, '2022-05-31', 'https://example.com/critic/23/82'),
(23, 80, 'A film that is a feast for the senses.', False, 'B-', '2020-09-28', 'https://example.com/critic/23/80'),
(23, 27, 'A film that made me cry.', False, '1.0', '2021-09-11', 'https://example.com/critic/23/27'),
(23, 45, 'A film that is a feast for the senses.', True, '2.0', '2018-09-23', 'https://example.com/critic/23/45'),
(23, 5, 'A film that made me smile.', True, '5.0', '2022-10-31', 'https://example.com/critic/23/5'),
(23, 61, 'An absolute masterpiece!', True, '3.5', '2018-08-21', 'https://example.com/critic/23/61'),
(23, 53, 'A film that made me love.', True, 'F-', '2020-05-22', 'https://example.com/critic/23/53'),
(23, 30, 'A film that made me angry.', True, '9.5', '2024-06-13', 'https://example.com/critic/23/30'),
(23, 66, 'A beautiful story.', True, NULL, '2019-03-06', 'https://example.com/critic/23/66'),
(23, 70, 'A must see for everyone.', False, NULL, '2024-05-29', 'https://example.com/critic/23/70'),
(24, 40, 'A gripping narrative that keeps you on edge.', False, 'A', '2024-08-16', 'https://example.com/critic/24/40'),
(24, 72, 'A film that leaves a lasting impression.', True, 'C', '2022-03-20', 'https://example.com/critic/24/72'),
(24, 17, 'Understated performances elevate the film.', True, 'B', '2019-04-04', 'https://example.com/critic/24/17'),
(24, 87, 'An emotional rollercoaster.', True, '6.5', '2018-05-04', 'https://example.com/critic/24/87'),
(24, 64, 'A film that is a bold statement on society.', False, 'D', '2020-05-01', 'https://example.com/critic/24/64'),
(24, 5, 'A film that made me question.', True, '2.5', '2018-09-06', 'https://example.com/critic/24/5'),
(24, 80, 'A well-crafted thriller with unexpected twists.', True, NULL, '2021-12-25', 'https://example.com/critic/24/80'),
(24, 94, 'A film that is a rollercoaster of emotions.', True, '1.5', '2019-03-03', 'https://example.com/critic/24/94'),
(24, 24, 'Technically masterful but emotionally distant.', True, '0.5', '2019-10-03', 'https://example.com/critic/24/24'),
(24, 26, 'A bold reimagining of the original material.', True, '9.0', '2024-05-30', 'https://example.com/critic/24/26'),
(24, 97, 'A fun watch with friends.', True, '0.5', '2020-03-10', 'https://example.com/critic/24/97'),
(24, 77, 'A film that made me cry.', True, '0.5', '2021-09-22', 'https://example.com/critic/24/77'),
(24, 32, 'An exhilarating blend of style and substance.', True, NULL, '2024-06-27', 'https://example.com/critic/24/32'),
(24, 33, 'A film that made me angry.', False, '1.0', '2019-01-03', 'https://example.com/critic/24/33'),
(24, 99, 'I loved the cinematography.', True, '1.0', '2022-04-08', 'https://example.com/critic/24/99'),
(24, 85, 'Technically masterful but emotionally distant.', False, '7.5', '2021-06-10', 'https://example.com/critic/24/85'),
(24, 27, 'A film that is a feast for the senses.', True, 'C-', '2018-08-04', 'https://example.com/critic/24/27'),
(24, 93, 'A visual feast that lacks emotional depth.', False, NULL, '2022-04-22', 'https://example.com/critic/24/93'),
(24, 3, 'Technically masterful but emotionally distant.', False, '3.5', '2019-02-05', 'https://example.com/critic/24/3'),
(24, 73, 'A film that made me smile.', True, 'F', '2023-04-13', 'https://example.com/critic/24/73'),
(24, 50, 'A film that captivates with its originality.', False, NULL, '2022-04-02', 'https://example.com/critic/24/50'),
(24, 45, 'Understated performances elevate the film.', True, '5.5', '2020-12-09', 'https://example.com/critic/24/45'),
(24, 79, 'A gripping narrative that keeps you on edge.', True, '0.5', '2019-06-10', 'https://example.com/critic/24/79'),
(24, 1, 'A nuanced exploration of genre.', True, '4.0', '2020-08-21', 'https://example.com/critic/24/1'),
(24, 41, 'I didnt get the hype.', True, 'A+', '2025-01-10', 'https://example.com/critic/24/41'),
(24, 37, 'A must see for everyone.', True, '1.0', '2018-05-06', 'https://example.com/critic/24/37'),
(24, 68, 'I loved the cinematography.', True, NULL, '2022-01-17', 'https://example.com/critic/24/68'),
(24, 39, 'A film that resonates with contemporary issues.', True, 'F-', '2022-11-25', 'https://example.com/critic/24/39'),
(24, 81, 'I would not recommend it.', True, NULL, '2019-05-10', 'https://example.com/critic/24/81'),
(24, 48, 'Technically masterful but emotionally distant.', True, '2.5', '2024-12-12', 'https://example.com/critic/24/48'),
(24, 18, 'A bit too long for my taste.', False, 'D+', '2019-05-07', 'https://example.com/critic/24/18'),
(24, 31, 'A fun watch with friends.', True, '1.5', '2019-12-28', 'https://example.com/critic/24/31'),
(24, 60, 'Fails to deliver on its intriguing premise.', False, NULL, '2024-09-06', 'https://example.com/critic/24/60'),
(24, 74, 'A visual feast that lacks emotional depth.', True, NULL, '2020-08-01', 'https://example.com/critic/24/74'),
(24, 43, 'The acting was top notch.', False, 'A-', '2020-07-08', 'https://example.com/critic/24/43'),
(24, 62, 'A film that made me question.', True, '4.5', '2024-04-27', 'https://example.com/critic/24/62'),
(24, 25, 'Surprisingly good!', False, '2.5', '2022-10-27', 'https://example.com/critic/24/25'),
(24, 76, 'A nuanced exploration of genre.', False, NULL, '2024-05-04', 'https://example.com/critic/24/76'),
(24, 12, 'A film that made me believe.', True, 'B-', '2019-09-17', 'https://example.com/critic/24/12'),
(24, 89, 'A film that made me question.', True, NULL, '2019-12-14', 'https://example.com/critic/24/89'),
(24, 6, 'A gripping narrative that keeps you on edge.', True, NULL, '2022-09-27', 'https://example.com/critic/24/6'),
(24, 53, 'Not my cup of tea.', True, '2.5', '2018-03-29', 'https://example.com/critic/24/53'),
(24, 96, 'A film that pushes boundaries and expectations.', True, '2.0', '2024-12-15', 'https://example.com/critic/24/96'),
(24, 15, 'I would not recommend it.', True, NULL, '2024-04-26', 'https://example.com/critic/24/15'),
(24, 7, 'A film that made me reflect.', True, '3.0', '2025-04-30', 'https://example.com/critic/24/7'),
(24, 13, 'A beautiful story.', True, 'A+', '2020-02-15', 'https://example.com/critic/24/13'),
(24, 67, 'Understated performances elevate the film.', True, '3.0', '2022-04-20', 'https://example.com/critic/24/67'),
(24, 29, 'A film that made me hope.', False, 'C-', '2018-04-02', 'https://example.com/critic/24/29'),
(24, 16, 'A beautiful story.', True, '3.0', '2022-02-02', 'https://example.com/critic/24/16'),
(24, 22, 'A film that is a journey through time and space.', True, '1.5', '2019-02-07', 'https://example.com/critic/24/22'),
(24, 38, 'A film that made me hate.', False, NULL, '2021-05-05', 'https://example.com/critic/24/38'),
(24, 84, 'A bit too long for my taste.', True, '1.5', '2020-09-22', 'https://example.com/critic/24/84'),
(24, 21, 'A film that made me think.', True, '5.0', '2019-09-12', 'https://example.com/critic/24/21'),
(24, 46, 'One of my favorites!', False, '3.5', '2020-06-19', 'https://example.com/critic/24/46'),
(24, 65, 'A captivating performance by the lead actor.', True, NULL, '2021-12-26', 'https://example.com/critic/24/65'),
(24, 56, 'An emotional rollercoaster.', True, '3.0', '2025-04-19', 'https://example.com/critic/24/56'),
(24, 14, 'A film that is a rollercoaster of emotions.', False, '0.5', '2023-11-26', 'https://example.com/critic/24/14'),
(24, 95, 'A film that pushes boundaries and expectations.', True, 'F', '2019-10-24', 'https://example.com/critic/24/95'),
(24, 71, 'The acting was top notch.', False, '3.5', '2019-05-10', 'https://example.com/critic/24/71'),
(24, 30, 'A film that feels both familiar and fresh.', False, '0.5', '2021-11-01', 'https://example.com/critic/24/30'),
(24, 58, 'Fails to deliver on its intriguing premise.', False, '4.5', '2021-05-14', 'https://example.com/critic/24/58'),
(24, 88, 'A film that made me hate.', False, '2.0', '2019-03-19', 'https://example.com/critic/24/88'),
(24, 82, 'A film that made me appreciate life.', False, '4.5', '2021-03-25', 'https://example.com/critic/24/82'),
(24, 10, 'One of my favorites!', True, '1.5', '2022-09-17', 'https://example.com/critic/24/10'),
(24, 35, 'A fun watch with friends.', False, 'F-', '2025-04-14', 'https://example.com/critic/24/35'),
(24, 78, 'Overhyped in my opinion.', True, '0.5', '2018-07-29', 'https://example.com/critic/24/78'),
(24, 28, 'A film that made me hate.', True, '3.5', '2024-01-29', 'https://example.com/critic/24/28'),
(24, 9, 'Striking visuals but a predictable plot.', True, 'A+', '2020-04-07', 'https://example.com/critic/24/9'),
(24, 8, 'An exhilarating blend of style and substance.', True, '2.5', '2023-01-08', 'https://example.com/critic/24/8'),
(24, 75, 'A film that is a journey through time and space.', False, NULL, '2021-06-02', 'https://example.com/critic/24/75'),
(24, 83, 'Fails to deliver on its intriguing premise.', False, '7.5', '2020-12-04', 'https://example.com/critic/24/83'),
(24, 52, 'A film that made me angry.', False, '10.0', '2024-01-15', 'https://example.com/critic/24/52'),
(24, 55, 'A beautiful story.', False, '2.0', '2023-10-29', 'https://example.com/critic/24/55'),
(24, 11, 'Could have been better.', True, '1.0', '2024-04-02', 'https://example.com/critic/24/11'),
(24, 44, 'A missed opportunity with a talented cast.', True, '0.5', '2022-06-05', 'https://example.com/critic/24/44'),
(24, 54, 'Great cast and story!', True, NULL, '2019-09-03', 'https://example.com/critic/24/54'),
(24, 49, 'A film that pushes boundaries and expectations.', False, '2.5', '2018-04-11', 'https://example.com/critic/24/49'),
(24, 23, 'A film that leaves a lasting impression.', True, '10.0', '2021-04-26', 'https://example.com/critic/24/23'),
(24, 86, 'I was disappointed.', False, 'C-', '2022-04-17', 'https://example.com/critic/24/86'),
(24, 63, 'A film that made me question.', True, 'A-', '2019-01-10', 'https://example.com/critic/24/63'),
(24, 4, 'A film that made me understand.', True, '3.0', '2022-03-12', 'https://example.com/critic/24/4'),
(24, 51, 'A film that made me appreciate life.', True, '0.5', '2025-01-01', 'https://example.com/critic/24/51'),
(24, 59, 'A film that is a masterclass in pacing.', True, '0.5', '2019-05-08', 'https://example.com/critic/24/59'),
(24, 47, 'An absolute masterpiece!', True, '3.0', '2018-06-23', 'https://example.com/critic/24/47'),
(24, 69, 'An ambitious project that partially succeeds.', True, '2.0', '2018-05-01', 'https://example.com/critic/24/69'),
(24, 92, 'I didnt get the hype.', True, '1.0', '2018-10-03', 'https://example.com/critic/24/92'),
(24, 91, 'A film that pushes boundaries and expectations.', False, '0.5', '2021-03-05', 'https://example.com/critic/24/91'),
(25, 70, 'A heartfelt story that resonates deeply.', False, 'F+', '2018-05-22', 'https://example.com/critic/25/70'),
(25, 49, 'A film that pushes boundaries and expectations.', True, '3.5', '2018-01-26', 'https://example.com/critic/25/49'),
(25, 51, 'A cinematic experience that lingers long after.', True, '4.0', '2018-07-21', 'https://example.com/critic/25/51'),
(25, 90, 'A film that made me smile.', True, '3.0', '2022-11-08', 'https://example.com/critic/25/90'),
(25, 32, 'Overhyped in my opinion.', False, '4.5', '2025-03-24', 'https://example.com/critic/25/32'),
(25, 46, 'A classic in the making.', True, '5.0', '2018-12-24', 'https://example.com/critic/25/46'),
(25, 64, 'A fun watch with friends.', False, NULL, '2019-03-28', 'https://example.com/critic/25/64'),
(25, 23, 'A masterclass in storytelling and direction.', False, '2.5', '2019-11-04', 'https://example.com/critic/25/23'),
(25, 34, 'A film that is visually stunning but narratively weak.', True, 'B+', '2019-12-01', 'https://example.com/critic/25/34'),
(25, 88, 'A cinematic experience that lingers long after.', True, NULL, '2019-07-02', 'https://example.com/critic/25/88'),
(25, 75, 'An ambitious project that partially succeeds.', False, '4.0', '2021-09-14', 'https://example.com/critic/25/75'),
(25, 15, 'A cinematic experience that lingers long after.', True, '7.5', '2018-12-02', 'https://example.com/critic/25/15'),
(25, 37, 'A film that excels in its character development.', True, 'C+', '2023-08-20', 'https://example.com/critic/25/37'),
(25, 4, 'An emotional rollercoaster.', False, '1.0', '2024-03-13', 'https://example.com/critic/25/4'),
(25, 84, 'A return to form for the director.', True, NULL, '2020-06-02', 'https://example.com/critic/25/84'),
(25, 12, 'I would not recommend it.', False, '6.0', '2018-01-09', 'https://example.com/critic/25/12'),
(25, 91, 'A beautiful story.', True, '4.0', '2018-02-28', 'https://example.com/critic/25/91'),
(25, 24, 'A bold reimagining of the original material.', True, '7.0', '2025-01-20', 'https://example.com/critic/25/24'),
(25, 53, 'A film that is a visual and auditory delight.', True, '5.0', '2018-06-10', 'https://example.com/critic/25/53'),
(25, 99, 'A film that is a visual and auditory delight.', False, 'F', '2020-05-19', 'https://example.com/critic/25/99'),
(25, 43, 'A fun watch with friends.', True, '4.0', '2024-11-28', 'https://example.com/critic/25/43'),
(25, 18, 'The acting was top notch.', True, 'C+', '2021-09-28', 'https://example.com/critic/25/18'),
(25, 27, 'A nuanced exploration of genre.', True, 'A-', '2021-11-20', 'https://example.com/critic/25/27'),
(25, 13, 'Striking visuals but a predictable plot.', False, 'F', '2022-12-30', 'https://example.com/critic/25/13'),
(25, 67, 'A film that is a masterclass in pacing.', True, '5.5', '2022-05-10', 'https://example.com/critic/25/67'),
(25, 72, 'A missed opportunity with a talented cast.', True, '9.0', '2019-11-11', 'https://example.com/critic/25/72'),
(25, 11, 'A film that made me smile.', True, NULL, '2023-12-17', 'https://example.com/critic/25/11'),
(25, 85, 'A classic in the making.', True, '9.0', '2021-09-10', 'https://example.com/critic/25/85'),
(25, 41, 'A film that feels like a missed opportunity.', False, '3.5', '2023-10-10', 'https://example.com/critic/25/41'),
(25, 9, 'A film that made me understand.', True, '3.5', '2021-02-05', 'https://example.com/critic/25/9'),
(25, 93, 'An absolute masterpiece!', False, '0.5', '2024-11-10', 'https://example.com/critic/25/93'),
(25, 26, 'Striking visuals but a predictable plot.', False, '9.5', '2021-01-09', 'https://example.com/critic/25/26'),
(25, 47, 'Great cast and story!', True, '3.0', '2020-07-12', 'https://example.com/critic/25/47'),
(25, 78, 'An exhilarating blend of style and substance.', True, '2.5', '2019-08-27', 'https://example.com/critic/25/78'),
(25, 73, 'A cinematic triumph that deserves accolades.', True, NULL, '2024-03-18', 'https://example.com/critic/25/73'),
(25, 68, 'One of my favorites!', True, 'C', '2024-01-18', 'https://example.com/critic/25/68'),
(25, 54, 'A film that is a poignant commentary on life.', True, '5.5', '2022-06-02', 'https://example.com/critic/25/54'),
(25, 80, 'A masterclass in storytelling and direction.', True, '0.5', '2024-04-29', 'https://example.com/critic/25/80'),
(25, 97, 'I was disappointed.', True, '1.0', '2022-10-06', 'https://example.com/critic/25/97'),
(25, 40, 'A film that made me laugh.', True, NULL, '2018-07-21', 'https://example.com/critic/25/40'),
(25, 74, 'A film that made me angry.', True, '2.0', '2019-04-22', 'https://example.com/critic/25/74'),
(25, 59, 'A film that is a visual and auditory delight.', True, '8.0', '2022-11-02', 'https://example.com/critic/25/59'),
(25, 48, 'Fails to deliver on its intriguing premise.', True, 'D+', '2022-03-08', 'https://example.com/critic/25/48'),
(25, 82, 'A film that made me angry.', False, NULL, '2021-05-17', 'https://example.com/critic/25/82'),
(25, 69, 'A film that made me feel.', True, 'A+', '2018-06-18', 'https://example.com/critic/25/69'),
(25, 96, 'A visual feast that lacks emotional depth.', True, NULL, '2018-05-11', 'https://example.com/critic/25/96'),
(25, 63, 'Great cast and story!', True, 'B+', '2019-02-14', 'https://example.com/critic/25/63'),
(25, 100, 'A film that made me angry.', False, '3.5', '2022-07-10', 'https://example.com/critic/25/100'),
(25, 36, 'A film that made me dream.', True, '3.0', '2019-08-25', 'https://example.com/critic/25/36'),
(25, 6, 'A film that is a testament to the directors vision.', False, '1.0', '2021-09-20', 'https://example.com/critic/25/6'),
(25, 65, 'A beautiful story.', True, '2.5', '2023-09-24', 'https://example.com/critic/25/65'),
(25, 61, 'A film that made me dream.', False, 'C', '2024-12-04', 'https://example.com/critic/25/61'),
(25, 60, 'A must see for everyone.', True, '4.5', '2022-02-15', 'https://example.com/critic/25/60'),
(25, 55, 'A film that is visually stunning but narratively weak.', True, 'F+', '2025-04-25', 'https://example.com/critic/25/55'),
(25, 50, 'The acting was top notch.', False, 'B-', '2019-08-04', 'https://example.com/critic/25/50'),
(25, 92, 'A film that made me smile.', False, '2.0', '2022-03-08', 'https://example.com/critic/25/92'),
(25, 66, 'A captivating performance by the lead actor.', True, '3.5', '2022-06-28', 'https://example.com/critic/25/66'),
(25, 77, 'A film that made me reflect.', True, 'B-', '2019-12-02', 'https://example.com/critic/25/77'),
(25, 86, 'Understated performances elevate the film.', True, 'D+', '2021-11-24', 'https://example.com/critic/25/86'),
(26, 31, 'Could have been better.', True, '3.5', '2024-05-02', 'https://example.com/critic/26/31'),
(26, 24, 'Understated performances elevate the film.', True, '3.5', '2022-12-27', 'https://example.com/critic/26/24'),
(26, 29, 'A must see for everyone.', True, '9.0', '2019-01-07', 'https://example.com/critic/26/29'),
(26, 58, 'A classic in the making.', True, '1.0', '2019-02-20', 'https://example.com/critic/26/58'),
(26, 95, 'Not my cup of tea.', True, 'C+', '2018-09-14', 'https://example.com/critic/26/95'),
(26, 2, 'A film that made me think.', False, NULL, '2018-04-24', 'https://example.com/critic/26/2'),
(26, 83, 'A film that is both entertaining and thought provoking.', True, '9.0', '2022-12-30', 'https://example.com/critic/26/83'),
(26, 62, 'Great cast and story!', True, '3.5', '2018-07-18', 'https://example.com/critic/26/62'),
(26, 65, 'An absolute masterpiece!', False, '3.5', '2025-01-18', 'https://example.com/critic/26/65'),
(26, 71, 'A film that made me appreciate life.', True, '1.5', '2024-06-30', 'https://example.com/critic/26/71'),
(26, 51, 'A fun watch with friends.', True, '6.5', '2022-06-06', 'https://example.com/critic/26/51'),
(26, 9, 'The acting was top notch.', True, '0.5', '2022-12-25', 'https://example.com/critic/26/9'),
(26, 41, 'Not my cup of tea.', True, '0.5', '2024-03-18', 'https://example.com/critic/26/41'),
(26, 100, 'A beautiful story.', False, '4.0', '2023-04-29', 'https://example.com/critic/26/100'),
(26, 10, 'Not my cup of tea.', False, NULL, '2022-05-28', 'https://example.com/critic/26/10'),
(26, 90, 'A film that struggles to find its footing.', True, '2.0', '2021-12-01', 'https://example.com/critic/26/90'),
(26, 7, 'A captivating performance by the lead actor.', True, '3.0', '2023-12-24', 'https://example.com/critic/26/7'),
(26, 85, 'A film that resonates with contemporary issues.', True, 'F-', '2024-09-05', 'https://example.com/critic/26/85'),
(26, 3, 'A film that made me hope.', True, '4.0', '2020-12-05', 'https://example.com/critic/26/3'),
(26, 70, 'A film that made me hope.', False, 'A', '2021-09-16', 'https://example.com/critic/26/70'),
(26, 14, 'A film that is a testament to the directors vision.', True, NULL, '2020-05-06', 'https://example.com/critic/26/14'),
(26, 46, 'A refreshing take on a classic story.', True, 'A', '2022-10-25', 'https://example.com/critic/26/46'),
(26, 23, 'Totally underrated.', True, '2.5', '2020-05-21', 'https://example.com/critic/26/23'),
(26, 67, 'A film that made me angry.', True, NULL, '2023-11-15', 'https://example.com/critic/26/67'),
(26, 82, 'A gripping narrative that keeps you on edge.', True, NULL, '2019-07-09', 'https://example.com/critic/26/82'),
(26, 80, 'A film that is a masterclass in pacing.', False, 'C+', '2018-11-17', 'https://example.com/critic/26/80'),
(26, 54, 'A film that feels like a missed opportunity.', True, '7.5', '2020-09-19', 'https://example.com/critic/26/54'),
(26, 77, 'A beautiful story.', False, 'B+', '2022-11-11', 'https://example.com/critic/26/77'),
(26, 40, 'An ambitious project that partially succeeds.', False, 'B+', '2021-10-02', 'https://example.com/critic/26/40'),
(26, 34, 'Could have been better.', True, NULL, '2024-01-28', 'https://example.com/critic/26/34'),
(26, 75, 'Not my cup of tea.', True, '2.0', '2021-02-12', 'https://example.com/critic/26/75'),
(26, 66, 'A film that leaves a lasting impression.', True, NULL, '2023-04-15', 'https://example.com/critic/26/66'),
(26, 99, 'A film that struggles to find its footing.', True, 'D-', '2024-05-09', 'https://example.com/critic/26/99'),
(26, 27, 'An absolute masterpiece!', True, NULL, '2022-03-21', 'https://example.com/critic/26/27'),
(26, 49, 'Totally underrated.', True, NULL, '2025-01-12', 'https://example.com/critic/26/49'),
(26, 20, 'A film that is a poignant commentary on life.', True, '0.5', '2020-02-29', 'https://example.com/critic/26/20'),
(26, 37, 'A film that challenges conventional narratives.', False, '2.0', '2025-02-27', 'https://example.com/critic/26/37'),
(26, 38, 'A film that is both entertaining and thought provoking.', True, 'C', '2020-06-30', 'https://example.com/critic/26/38'),
(26, 21, 'One of my favorites!', True, 'F', '2022-04-22', 'https://example.com/critic/26/21'),
(27, 88, 'Could have been better.', False, NULL, '2024-07-06', 'https://example.com/critic/27/88'),
(27, 90, 'A film that made me love.', True, 'C', '2020-11-13', 'https://example.com/critic/27/90'),
(27, 80, 'Understated performances elevate the film.', True, '4.0', '2018-03-04', 'https://example.com/critic/27/80'),
(27, 61, 'A must see for everyone.', False, '2.5', '2019-04-09', 'https://example.com/critic/27/61'),
(27, 27, 'A gripping narrative that keeps you on edge.', True, NULL, '2024-10-14', 'https://example.com/critic/27/27'),
(27, 44, 'A refreshing take on a classic story.', False, '2.5', '2021-10-28', 'https://example.com/critic/27/44'),
(27, 39, 'A film that made me understand.', True, '1.5', '2019-09-18', 'https://example.com/critic/27/39'),
(27, 55, 'A film that made me smile.', True, NULL, '2019-06-01', 'https://example.com/critic/27/55'),
(27, 83, 'A film that made me laugh.', True, '0.5', '2023-08-16', 'https://example.com/critic/27/83'),
(27, 23, 'Totally underrated.', True, NULL, '2023-05-27', 'https://example.com/critic/27/23'),
(27, 26, 'An emotional rollercoaster.', True, NULL, '2021-05-19', 'https://example.com/critic/27/26'),
(27, 14, 'A film that is both entertaining and thought provoking.', False, 'D-', '2024-03-16', 'https://example.com/critic/27/14'),
(27, 76, 'A film that made me appreciate life.', True, '1.5', '2018-10-27', 'https://example.com/critic/27/76'),
(27, 89, 'A classic in the making.', True, '2.0', '2024-09-22', 'https://example.com/critic/27/89'),
(27, 53, 'I didnt get the hype.', True, '1.0', '2024-11-08', 'https://example.com/critic/27/53'),
(27, 10, 'A cinematic triumph that deserves accolades.', True, NULL, '2019-01-10', 'https://example.com/critic/27/10'),
(27, 37, 'Striking visuals but a predictable plot.', True, '1.0', '2019-04-01', 'https://example.com/critic/27/37'),
(27, 18, 'A bit too long for my taste.', True, '0.5', '2018-12-01', 'https://example.com/critic/27/18'),
(27, 40, 'I would not recommend it.', True, NULL, '2018-07-29', 'https://example.com/critic/27/40'),
(27, 72, 'A film that made me angry.', True, '2.0', '2021-01-20', 'https://example.com/critic/27/72'),
(27, 16, 'A captivating performance by the lead actor.', True, '1.0', '2019-06-06', 'https://example.com/critic/27/16'),
(27, 73, 'A masterclass in storytelling and direction.', True, '4.5', '2024-06-06', 'https://example.com/critic/27/73'),
(27, 65, 'A film that made me laugh.', True, '2.0', '2018-04-16', 'https://example.com/critic/27/65'),
(27, 63, 'A well-crafted thriller with unexpected twists.', False, '4.5', '2019-01-01', 'https://example.com/critic/27/63'),
(27, 19, 'A film that made me reflect.', True, 'B-', '2025-01-20', 'https://example.com/critic/27/19'),
(27, 71, 'A film that made me dream.', True, '3.0', '2022-01-02', 'https://example.com/critic/27/71'),
(27, 48, 'Could have been better.', True, '4.0', '2018-08-15', 'https://example.com/critic/27/48'),
(27, 34, 'Could have been better.', True, '7.5', '2018-05-26', 'https://example.com/critic/27/34'),
(27, 12, 'I was disappointed.', False, '3.0', '2018-06-21', 'https://example.com/critic/27/12'),
(27, 33, 'A cinematic triumph that deserves accolades.', False, 'C-', '2019-01-03', 'https://example.com/critic/27/33'),
(27, 60, 'Overhyped in my opinion.', True, 'F+', '2021-09-17', 'https://example.com/critic/27/60'),
(27, 93, 'A film that is a bold statement on society.', False, '9.5', '2019-09-20', 'https://example.com/critic/27/93'),
(27, 17, 'A fun watch with friends.', True, NULL, '2021-03-22', 'https://example.com/critic/27/17'),
(27, 50, 'Surprisingly good!', True, '0.5', '2023-12-07', 'https://example.com/critic/27/50'),
(27, 15, 'Not my cup of tea.', False, 'A+', '2022-09-13', 'https://example.com/critic/27/15'),
(27, 68, 'A film that made me question.', True, '1.5', '2022-05-01', 'https://example.com/critic/27/68'),
(27, 85, 'A film that is a rollercoaster of emotions.', True, '2.0', '2024-02-02', 'https://example.com/critic/27/85'),
(27, 84, 'A film that made me question.', True, '2.5', '2020-07-08', 'https://example.com/critic/27/84'),
(27, 91, 'A cinematic experience that lingers long after.', False, '4.0', '2018-07-23', 'https://example.com/critic/27/91'),
(27, 58, 'A classic in the making.', True, '0.5', '2018-10-19', 'https://example.com/critic/27/58'),
(27, 67, 'A film that is a feast for the senses.', True, NULL, '2021-06-28', 'https://example.com/critic/27/67'),
(27, 47, 'An absolute masterpiece!', False, NULL, '2018-05-14', 'https://example.com/critic/27/47'),
(27, 86, 'A film that made me angry.', True, NULL, '2023-02-03', 'https://example.com/critic/27/86'),
(27, 70, 'The acting was top notch.', True, NULL, '2022-01-09', 'https://example.com/critic/27/70'),
(27, 22, 'A cinematic experience that lingers long after.', True, NULL, '2021-11-08', 'https://example.com/critic/27/22'),
(27, 64, 'Technically masterful but emotionally distant.', False, 'B', '2021-07-19', 'https://example.com/critic/27/64'),
(27, 42, 'The acting was top notch.', True, NULL, '2024-10-03', 'https://example.com/critic/27/42'),
(27, 52, 'A film that made me feel.', True, '5.0', '2019-10-31', 'https://example.com/critic/27/52'),
(27, 38, 'A film that captivates with its originality.', False, '1.0', '2022-08-06', 'https://example.com/critic/27/38'),
(27, 36, 'A film that made me question.', True, '7.0', '2020-09-23', 'https://example.com/critic/27/36'),
(27, 92, 'A must see for everyone.', True, 'B', '2023-10-31', 'https://example.com/critic/27/92'),
(27, 100, 'A film that captivates with its originality.', True, '2.5', '2022-04-27', 'https://example.com/critic/27/100'),
(27, 2, 'A film that is a masterclass in pacing.', True, 'C', '2023-08-29', 'https://example.com/critic/27/2'),
(27, 20, 'Surprisingly good!', True, '2.0', '2020-10-23', 'https://example.com/critic/27/20'),
(27, 98, 'An ambitious project that partially succeeds.', True, 'A-', '2024-05-08', 'https://example.com/critic/27/98'),
(27, 51, 'A film that made me appreciate life.', True, '6.0', '2022-07-17', 'https://example.com/critic/27/51'),
(27, 94, 'A film that demands your attention.', True, '9.0', '2018-03-16', 'https://example.com/critic/27/94'),
(27, 69, 'A film that captivates with its originality.', True, NULL, '2020-02-03', 'https://example.com/critic/27/69'),
(27, 24, 'A cinematic experience that lingers long after.', True, NULL, '2024-09-18', 'https://example.com/critic/27/24'),
(27, 97, 'A film that made me understand.', False, '2.0', '2018-07-06', 'https://example.com/critic/27/97'),
(27, 7, 'A film that made me cry.', False, '3.5', '2023-07-14', 'https://example.com/critic/27/7'),
(27, 13, 'A classic in the making.', True, NULL, '2024-12-25', 'https://example.com/critic/27/13'),
(27, 82, 'A bit too long for my taste.', True, '3.0', '2022-07-16', 'https://example.com/critic/27/82'),
(27, 57, 'A film that made me feel.', True, 'A-', '2025-04-24', 'https://example.com/critic/27/57'),
(27, 29, 'A film that is a bold statement on society.', True, '2.5', '2022-02-09', 'https://example.com/critic/27/29'),
(27, 3, 'I would not recommend it.', True, '3.0', '2021-09-13', 'https://example.com/critic/27/3'),
(27, 62, 'I didnt get the hype.', False, 'D-', '2022-05-19', 'https://example.com/critic/27/62'),
(27, 35, 'A film that is a poignant commentary on life.', False, 'D', '2024-02-01', 'https://example.com/critic/27/35'),
(27, 30, 'A fun watch with friends.', True, 'B+', '2023-09-30', 'https://example.com/critic/27/30'),
(27, 78, 'The acting was top notch.', True, NULL, '2022-10-11', 'https://example.com/critic/27/78'),
(27, 46, 'A film that leaves a lasting impression.', True, '9.5', '2022-07-08', 'https://example.com/critic/27/46'),
(27, 28, 'A film that is a blend of humor and drama.', True, '1.0', '2020-02-15', 'https://example.com/critic/27/28'),
(27, 4, 'A film that made me think.', True, '1.5', '2018-04-15', 'https://example.com/critic/27/4'),
(27, 96, 'A film that challenges conventional narratives.', True, 'C-', '2022-06-05', 'https://example.com/critic/27/96'),
(27, 79, 'A film that made me understand.', True, '1.0', '2024-06-28', 'https://example.com/critic/27/79'),
(27, 74, 'A film that made me question.', True, '4.0', '2018-11-01', 'https://example.com/critic/27/74'),
(27, 31, 'A film that made me hope.', True, 'D-', '2019-05-24', 'https://example.com/critic/27/31'),
(27, 75, 'A gripping narrative that keeps you on edge.', True, 'B', '2023-04-09', 'https://example.com/critic/27/75'),
(28, 12, 'The acting was top notch.', False, '2.0', '2021-05-25', 'https://example.com/critic/28/12'),
(28, 18, 'Understated performances elevate the film.', True, 'C+', '2018-05-10', 'https://example.com/critic/28/18'),
(28, 43, 'A film that made me cry.', True, NULL, '2018-08-10', 'https://example.com/critic/28/43'),
(28, 86, 'A film that made me smile.', True, '7.0', '2019-12-29', 'https://example.com/critic/28/86'),
(28, 5, 'A film that is visually stunning but narratively weak.', True, 'D', '2022-06-01', 'https://example.com/critic/28/5'),
(28, 83, 'A film that is a journey through time and space.', False, '1.5', '2023-08-29', 'https://example.com/critic/28/83'),
(28, 90, 'A film that struggles to find its footing.', True, '1.5', '2024-11-24', 'https://example.com/critic/28/90'),
(28, 82, 'Could have been better.', False, NULL, '2021-12-11', 'https://example.com/critic/28/82'),
(28, 49, 'A visual feast that lacks emotional depth.', True, '3.0', '2019-08-01', 'https://example.com/critic/28/49'),
(28, 24, 'A film that captivates with its originality.', False, NULL, '2018-08-18', 'https://example.com/critic/28/24'),
(28, 65, 'A return to form for the director.', True, '3.5', '2018-11-14', 'https://example.com/critic/28/65'),
(28, 63, 'Great cast and story!', True, '1.0', '2023-12-13', 'https://example.com/critic/28/63'),
(28, 39, 'A film that is both entertaining and thought provoking.', True, 'B+', '2024-06-01', 'https://example.com/critic/28/39'),
(28, 29, 'I loved the cinematography.', True, '1.0', '2024-05-10', 'https://example.com/critic/28/29'),
(28, 68, 'A film that challenges conventional narratives.', True, '6.5', '2021-01-17', 'https://example.com/critic/28/68'),
(28, 31, 'A film that made me hate.', True, '4.0', '2023-11-17', 'https://example.com/critic/28/31'),
(28, 93, 'An absolute masterpiece!', True, '0.5', '2023-07-01', 'https://example.com/critic/28/93'),
(28, 7, 'Overhyped in my opinion.', False, '0.5', '2020-07-09', 'https://example.com/critic/28/7'),
(28, 71, 'A film that made me love.', True, '3.5', '2019-07-29', 'https://example.com/critic/28/71'),
(28, 61, 'A cinematic experience that lingers long after.', False, '4.0', '2023-10-27', 'https://example.com/critic/28/61'),
(28, 98, 'A poignant exploration of human relationships.', True, '4.0', '2021-11-08', 'https://example.com/critic/28/98'),
(28, 51, 'A heartfelt story that resonates deeply.', True, 'F-', '2023-05-08', 'https://example.com/critic/28/51'),
(28, 45, 'A film that made me believe.', True, '1.0', '2024-04-07', 'https://example.com/critic/28/45'),
(28, 74, 'A film that pushes boundaries and expectations.', False, '9.5', '2018-06-07', 'https://example.com/critic/28/74'),
(28, 50, 'A film that is both entertaining and thought provoking.', True, 'A', '2021-12-25', 'https://example.com/critic/28/50'),
(28, 77, 'A bold reimagining of the original material.', False, NULL, '2018-06-02', 'https://example.com/critic/28/77'),
(28, 62, 'An emotional rollercoaster.', True, NULL, '2020-05-06', 'https://example.com/critic/28/62'),
(28, 22, 'An emotional rollercoaster.', True, '0.5', '2023-07-20', 'https://example.com/critic/28/22'),
(28, 72, 'A bit too long for my taste.', True, '7.5', '2019-05-12', 'https://example.com/critic/28/72'),
(28, 15, 'A visual feast that lacks emotional depth.', True, '10.0', '2023-01-16', 'https://example.com/critic/28/15'),
(28, 66, 'A cinematic experience that lingers long after.', True, '8.0', '2021-09-05', 'https://example.com/critic/28/66'),
(28, 47, 'A film that is a feast for the senses.', False, 'B+', '2024-08-17', 'https://example.com/critic/28/47'),
(28, 40, 'A missed opportunity with a talented cast.', True, '1.5', '2023-02-12', 'https://example.com/critic/28/40'),
(28, 69, 'The acting was top notch.', True, '9.5', '2020-03-24', 'https://example.com/critic/28/69'),
(28, 52, 'A film that is a testament to the directors vision.', True, '2.0', '2021-03-19', 'https://example.com/critic/28/52'),
(28, 56, 'A film that is a masterclass in pacing.', True, NULL, '2023-07-17', 'https://example.com/critic/28/56'),
(28, 97, 'One of my favorites!', False, 'B-', '2020-02-09', 'https://example.com/critic/28/97'),
(28, 21, 'A film that pushes boundaries and expectations.', False, '5.5', '2019-09-14', 'https://example.com/critic/28/21'),
(28, 91, 'A masterclass in storytelling and direction.', True, 'C-', '2018-07-31', 'https://example.com/critic/28/91'),
(28, 84, 'A film that made me smile.', True, NULL, '2025-03-11', 'https://example.com/critic/28/84'),
(28, 60, 'A film that demands your attention.', True, 'B', '2021-03-25', 'https://example.com/critic/28/60'),
(28, 54, 'Surprisingly good!', False, '2.0', '2018-10-17', 'https://example.com/critic/28/54'),
(28, 46, 'A film that made me smile.', True, NULL, '2021-07-03', 'https://example.com/critic/28/46'),
(28, 58, 'A visual feast that lacks emotional depth.', False, '2.5', '2022-02-11', 'https://example.com/critic/28/58'),
(28, 34, 'One of my favorites!', False, '4.0', '2023-08-31', 'https://example.com/critic/28/34'),
(28, 27, 'A film that struggles to find its footing.', True, 'D', '2022-05-29', 'https://example.com/critic/28/27'),
(28, 37, 'I didnt get the hype.', False, NULL, '2024-03-30', 'https://example.com/critic/28/37'),
(28, 55, 'The acting was top notch.', False, '4.5', '2021-08-06', 'https://example.com/critic/28/55'),
(28, 57, 'Could have been better.', True, 'F', '2025-03-06', 'https://example.com/critic/28/57'),
(28, 59, 'A film that is a masterclass in pacing.', True, 'F-', '2024-04-22', 'https://example.com/critic/28/59'),
(28, 38, 'A return to form for the director.', True, '2.5', '2022-07-09', 'https://example.com/critic/28/38'),
(28, 6, 'A must see for everyone.', True, '5.0', '2025-04-06', 'https://example.com/critic/28/6'),
(28, 95, 'A film that demands your attention.', True, 'A', '2023-01-23', 'https://example.com/critic/28/95'),
(28, 67, 'A film that made me think.', False, '4.0', '2018-07-04', 'https://example.com/critic/28/67'),
(28, 44, 'I loved the cinematography.', True, '7.0', '2020-12-06', 'https://example.com/critic/28/44'),
(28, 35, 'A fun watch with friends.', False, '4.5', '2023-10-14', 'https://example.com/critic/28/35'),
(28, 53, 'Understated performances elevate the film.', False, '3.0', '2021-03-21', 'https://example.com/critic/28/53'),
(28, 13, 'Technically masterful but emotionally distant.', True, '2.0', '2019-09-23', 'https://example.com/critic/28/13'),
(28, 28, 'A film that is a masterclass in pacing.', False, '1.5', '2022-11-05', 'https://example.com/critic/28/28'),
(28, 11, 'A film that made me happy.', False, NULL, '2022-02-02', 'https://example.com/critic/28/11'),
(28, 81, 'A film that is a bold statement on society.', True, '1.5', '2018-01-31', 'https://example.com/critic/28/81'),
(28, 99, 'A film that made me angry.', True, '9.0', '2018-02-28', 'https://example.com/critic/28/99'),
(28, 96, 'A beautiful story.', False, '0.5', '2020-12-04', 'https://example.com/critic/28/96'),
(28, 80, 'A film that captivates with its originality.', True, '1.0', '2021-04-19', 'https://example.com/critic/28/80'),
(28, 14, 'A film that leaves a lasting impression.', True, NULL, '2020-07-31', 'https://example.com/critic/28/14'),
(28, 41, 'A film that made me question.', True, NULL, '2022-09-24', 'https://example.com/critic/28/41'),
(28, 78, 'A film that made me understand.', True, NULL, '2021-01-26', 'https://example.com/critic/28/78'),
(29, 76, 'A film that made me understand.', True, '3.5', '2024-08-13', 'https://example.com/critic/29/76'),
(29, 9, 'A fun watch with friends.', True, '1.5', '2019-05-08', 'https://example.com/critic/29/9'),
(29, 87, 'Not my cup of tea.', False, NULL, '2023-01-20', 'https://example.com/critic/29/87'),
(29, 97, 'Great cast and story!', False, '2.5', '2023-09-04', 'https://example.com/critic/29/97'),
(29, 72, 'An exhilarating blend of style and substance.', False, NULL, '2024-09-09', 'https://example.com/critic/29/72'),
(29, 27, 'A film that is a poignant commentary on life.', True, '2.0', '2025-01-14', 'https://example.com/critic/29/27'),
(29, 81, 'A film that excels in its character development.', True, NULL, '2018-07-09', 'https://example.com/critic/29/81'),
(29, 7, 'A film that made me cry.', False, '4.0', '2024-09-06', 'https://example.com/critic/29/7'),
(29, 23, 'Great cast and story!', True, '0.5', '2021-03-28', 'https://example.com/critic/29/23'),
(29, 40, 'A film that is a feast for the senses.', True, '9.5', '2018-03-08', 'https://example.com/critic/29/40'),
(29, 86, 'A refreshing take on a classic story.', True, '1.5', '2022-04-03', 'https://example.com/critic/29/86'),
(29, 88, 'A film that made me reflect.', False, '1.5', '2021-10-10', 'https://example.com/critic/29/88'),
(29, 25, 'A return to form for the director.', True, '2.0', '2022-05-16', 'https://example.com/critic/29/25'),
(29, 55, 'Technically masterful but emotionally distant.', True, 'F+', '2024-10-13', 'https://example.com/critic/29/55'),
(29, 94, 'Fails to deliver on its intriguing premise.', True, 'D-', '2023-07-28', 'https://example.com/critic/29/94'),
(29, 36, 'A film that leaves a lasting impression.', False, '3.0', '2023-12-11', 'https://example.com/critic/29/36'),
(29, 63, 'A film that is a journey through time and space.', False, '6.0', '2019-04-21', 'https://example.com/critic/29/63'),
(29, 42, 'An exhilarating blend of style and substance.', True, '2.5', '2023-04-22', 'https://example.com/critic/29/42'),
(29, 24, 'A poignant exploration of human relationships.', True, NULL, '2021-01-13', 'https://example.com/critic/29/24'),
(29, 82, 'A film that is a testament to the directors vision.', True, '0.5', '2024-09-27', 'https://example.com/critic/29/82'),
(29, 99, 'A film that made me love.', True, '2.5', '2022-07-31', 'https://example.com/critic/29/99'),
(29, 85, 'A return to form for the director.', True, '2.0', '2022-04-17', 'https://example.com/critic/29/85'),
(29, 65, 'A film that is a feast for the senses.', True, '1.0', '2023-02-01', 'https://example.com/critic/29/65'),
(29, 57, 'Overhyped in my opinion.', False, NULL, '2023-10-17', 'https://example.com/critic/29/57'),
(29, 20, 'Technically masterful but emotionally distant.', True, '3.5', '2019-11-09', 'https://example.com/critic/29/20'),
(29, 84, 'A return to form for the director.', True, '6.0', '2022-10-29', 'https://example.com/critic/29/84'),
(29, 100, 'A beautiful story.', True, 'D+', '2021-01-14', 'https://example.com/critic/29/100'),
(29, 21, 'A film that made me hope.', False, '4.0', '2018-02-18', 'https://example.com/critic/29/21'),
(29, 77, 'The acting was top notch.', False, '3.0', '2023-10-18', 'https://example.com/critic/29/77'),
(29, 64, 'I didnt get the hype.', True, '4.0', '2021-05-16', 'https://example.com/critic/29/64'),
(29, 11, 'A film that made me feel.', True, '5.0', '2023-02-04', 'https://example.com/critic/29/11'),
(29, 74, 'A visual feast that lacks emotional depth.', True, '6.5', '2024-11-27', 'https://example.com/critic/29/74'),
(29, 67, 'A bit too long for my taste.', True, '5.0', '2019-11-22', 'https://example.com/critic/29/67'),
(29, 45, 'A film that is a poignant commentary on life.', True, NULL, '2023-05-23', 'https://example.com/critic/29/45'),
(29, 6, 'A film that excels in its character development.', True, '5.0', '2022-12-28', 'https://example.com/critic/29/6'),
(29, 10, 'A film that made me smile.', True, '7.5', '2018-05-17', 'https://example.com/critic/29/10'),
(29, 38, 'A film that captivates with its originality.', True, '0.5', '2022-07-08', 'https://example.com/critic/29/38'),
(29, 31, 'A film that leaves a lasting impression.', False, NULL, '2020-10-29', 'https://example.com/critic/29/31'),
(29, 91, 'A film that made me reflect.', True, '0.5', '2022-06-25', 'https://example.com/critic/29/91'),
(29, 61, 'An ambitious project that partially succeeds.', True, 'D+', '2021-08-07', 'https://example.com/critic/29/61'),
(29, 80, 'An emotional rollercoaster.', True, '5.0', '2022-10-07', 'https://example.com/critic/29/80'),
(29, 54, 'A film that leaves a lasting impression.', False, NULL, '2020-03-29', 'https://example.com/critic/29/54'),
(29, 93, 'A film that is a visual and auditory delight.', True, 'B-', '2023-05-17', 'https://example.com/critic/29/93'),
(29, 14, 'A well-crafted thriller with unexpected twists.', True, NULL, '2020-08-25', 'https://example.com/critic/29/14'),
(29, 56, 'A masterclass in storytelling and direction.', False, '5.5', '2021-11-03', 'https://example.com/critic/29/56'),
(29, 28, 'Surprisingly good!', True, '8.0', '2020-10-11', 'https://example.com/critic/29/28'),
(29, 48, 'A poignant exploration of human relationships.', True, 'C-', '2019-11-30', 'https://example.com/critic/29/48'),
(29, 5, 'A missed opportunity with a talented cast.', True, '1.5', '2020-04-12', 'https://example.com/critic/29/5'),
(29, 46, 'A cinematic triumph that deserves accolades.', True, 'F-', '2023-11-09', 'https://example.com/critic/29/46'),
(29, 13, 'A nuanced exploration of genre.', True, '2.5', '2018-07-15', 'https://example.com/critic/29/13'),
(29, 90, 'A disappointing sequel that lacks originality.', True, '8.0', '2024-08-05', 'https://example.com/critic/29/90'),
(29, 17, 'A film that captivates with its originality.', True, 'F', '2019-06-06', 'https://example.com/critic/29/17'),
(29, 8, 'A refreshing take on a classic story.', False, 'A-', '2022-11-26', 'https://example.com/critic/29/8'),
(29, 2, 'An emotional rollercoaster.', True, '0.5', '2020-11-29', 'https://example.com/critic/29/2'),
(29, 43, 'A film that made me laugh.', False, NULL, '2020-04-07', 'https://example.com/critic/29/43'),
(29, 95, 'A film that made me understand.', True, NULL, '2021-10-12', 'https://example.com/critic/29/95'),
(29, 60, 'I loved the cinematography.', False, 'F-', '2022-07-22', 'https://example.com/critic/29/60'),
(30, 36, 'A poignant exploration of human relationships.', True, NULL, '2019-03-18', 'https://example.com/critic/30/36'),
(30, 54, 'A film that made me question.', True, '10.0', '2021-03-24', 'https://example.com/critic/30/54'),
(30, 64, 'Not my cup of tea.', True, NULL, '2022-12-22', 'https://example.com/critic/30/64'),
(30, 28, 'A missed opportunity with a talented cast.', True, 'A-', '2023-01-27', 'https://example.com/critic/30/28'),
(30, 48, 'A film that made me believe.', True, 'B+', '2018-08-30', 'https://example.com/critic/30/48'),
(30, 82, 'Totally underrated.', False, '4.5', '2018-02-19', 'https://example.com/critic/30/82'),
(30, 5, 'Totally underrated.', False, NULL, '2022-07-21', 'https://example.com/critic/30/5'),
(30, 26, 'A film that captivates with its originality.', True, '8.5', '2023-03-26', 'https://example.com/critic/30/26'),
(30, 67, 'A film that is a masterclass in pacing.', False, '3.0', '2021-11-20', 'https://example.com/critic/30/67'),
(30, 85, 'A return to form for the director.', False, '2.5', '2018-03-17', 'https://example.com/critic/30/85'),
(30, 88, 'A beautiful story.', False, '6.0', '2024-01-21', 'https://example.com/critic/30/88'),
(30, 91, 'A film that made me smile.', True, NULL, '2021-07-21', 'https://example.com/critic/30/91'),
(30, 57, 'A film that made me think.', False, NULL, '2020-01-15', 'https://example.com/critic/30/57'),
(30, 80, 'An ambitious project that partially succeeds.', True, NULL, '2021-12-18', 'https://example.com/critic/30/80'),
(30, 20, 'A film that feels both familiar and fresh.', True, NULL, '2023-05-02', 'https://example.com/critic/30/20'),
(30, 31, 'A film that resonates with contemporary issues.', True, NULL, '2019-10-25', 'https://example.com/critic/30/31'),
(30, 53, 'I loved the cinematography.', True, '0.5', '2024-10-30', 'https://example.com/critic/30/53'),
(30, 83, 'I was disappointed.', True, NULL, '2020-10-12', 'https://example.com/critic/30/83'),
(30, 96, 'A film that pushes boundaries and expectations.', True, '1.5', '2020-03-01', 'https://example.com/critic/30/96'),
(30, 41, 'A refreshing take on a classic story.', True, '3.0', '2021-09-20', 'https://example.com/critic/30/41'),
(30, 50, 'A film that made me think.', False, '3.0', '2024-12-31', 'https://example.com/critic/30/50'),
(30, 46, 'Totally underrated.', True, 'B-', '2023-07-17', 'https://example.com/critic/30/46'),
(30, 24, 'A film that is a bold statement on society.', True, '4.0', '2025-02-13', 'https://example.com/critic/30/24'),
(30, 42, 'Surprisingly good!', True, NULL, '2024-08-28', 'https://example.com/critic/30/42'),
(30, 89, 'Totally underrated.', False, 'C', '2020-01-01', 'https://example.com/critic/30/89'),
(30, 98, 'A film that feels like a missed opportunity.', False, '5.0', '2020-07-17', 'https://example.com/critic/30/98'),
(30, 35, 'An absolute masterpiece!', True, '0.5', '2024-08-07', 'https://example.com/critic/30/35'),
(30, 62, 'A film that is a blend of humor and drama.', True, '0.5', '2024-10-24', 'https://example.com/critic/30/62'),
(30, 92, 'A disappointing sequel that lacks originality.', False, 'D+', '2019-08-07', 'https://example.com/critic/30/92'),
(30, 9, 'A film that is a masterclass in pacing.', True, '0.5', '2021-09-19', 'https://example.com/critic/30/9'),
(30, 32, 'A film that made me question.', True, '7.0', '2019-03-23', 'https://example.com/critic/30/32'),
(30, 79, 'A bold reimagining of the original material.', True, 'B', '2019-03-23', 'https://example.com/critic/30/79'),
(30, 18, 'A film that made me appreciate life.', True, '8.0', '2024-02-18', 'https://example.com/critic/30/18'),
(30, 15, 'A film that is both entertaining and thought provoking.', False, '3.5', '2018-05-23', 'https://example.com/critic/30/15'),
(30, 51, 'A film that is visually stunning but narratively weak.', True, '0.5', '2021-03-14', 'https://example.com/critic/30/51'),
(30, 38, 'A film that made me happy.', True, NULL, '2020-04-15', 'https://example.com/critic/30/38'),
(30, 76, 'A film that made me love.', False, 'C', '2020-09-28', 'https://example.com/critic/30/76'),
(30, 73, 'I loved the cinematography.', False, NULL, '2019-08-11', 'https://example.com/critic/30/73'),
(30, 19, 'A film that is a poignant commentary on life.', True, 'D', '2024-08-08', 'https://example.com/critic/30/19'),
(30, 99, 'An exhilarating blend of style and substance.', True, '1.5', '2018-12-24', 'https://example.com/critic/30/99'),
(30, 6, 'A fun watch with friends.', True, '2.5', '2020-05-01', 'https://example.com/critic/30/6'),
(30, 16, 'The acting was top notch.', True, '8.5', '2023-06-21', 'https://example.com/critic/30/16'),
(30, 59, 'A film that is a blend of humor and drama.', True, 'F-', '2025-02-17', 'https://example.com/critic/30/59'),
(30, 72, 'A film that challenges conventional narratives.', True, '5.5', '2022-08-19', 'https://example.com/critic/30/72'),
(30, 27, 'A film that made me laugh.', True, '0.5', '2022-07-17', 'https://example.com/critic/30/27'),
(30, 60, 'A film that made me angry.', False, NULL, '2024-12-28', 'https://example.com/critic/30/60'),
(30, 86, 'A classic in the making.', True, '4.0', '2019-07-26', 'https://example.com/critic/30/86'),
(30, 45, 'I loved the cinematography.', False, NULL, '2024-01-18', 'https://example.com/critic/30/45'),
(30, 52, 'A film that is a journey through time and space.', False, 'B', '2024-04-12', 'https://example.com/critic/30/52'),
(30, 66, 'A bit too long for my taste.', True, '1.0', '2024-07-16', 'https://example.com/critic/30/66'),
(30, 29, 'A return to form for the director.', True, '2.5', '2018-07-28', 'https://example.com/critic/30/29'),
(30, 63, 'Could have been better.', True, '6.0', '2021-12-24', 'https://example.com/critic/30/63'),
(30, 11, 'A film that made me love.', False, '0.5', '2024-04-09', 'https://example.com/critic/30/11'),
(30, 22, 'A film that pushes boundaries and expectations.', True, NULL, '2020-01-22', 'https://example.com/critic/30/22'),
(30, 87, 'Fails to deliver on its intriguing premise.', True, '3.5', '2021-12-19', 'https://example.com/critic/30/87'),
(30, 47, 'Surprisingly good!', True, NULL, '2022-03-20', 'https://example.com/critic/30/47'),
(30, 21, 'A must see for everyone.', True, '2.0', '2022-10-09', 'https://example.com/critic/30/21'),
(30, 77, 'A film that excels in its character development.', True, '3.0', '2024-11-21', 'https://example.com/critic/30/77'),
(30, 43, 'A film that is a blend of humor and drama.', True, '3.5', '2020-03-28', 'https://example.com/critic/30/43'),
(30, 30, 'A film that is a blend of humor and drama.', True, '2.5', '2022-04-04', 'https://example.com/critic/30/30'),
(30, 14, 'A gripping narrative that keeps you on edge.', True, '2.5', '2019-07-31', 'https://example.com/critic/30/14'),
(30, 49, 'A film that is a bold statement on society.', True, '1.5', '2021-08-29', 'https://example.com/critic/30/49'),
(30, 40, 'A film that made me think.', True, NULL, '2020-12-19', 'https://example.com/critic/30/40'),
(30, 34, 'A nuanced exploration of genre.', False, 'A-', '2023-11-23', 'https://example.com/critic/30/34'),
(30, 70, 'Totally underrated.', False, NULL, '2020-05-06', 'https://example.com/critic/30/70'),
(30, 8, 'A film that is a poignant commentary on life.', True, 'D-', '2023-04-02', 'https://example.com/critic/30/8'),
(30, 100, 'Could have been better.', False, '4.0', '2021-09-05', 'https://example.com/critic/30/100'),
(30, 33, 'A film that made me question.', False, '3.0', '2020-08-31', 'https://example.com/critic/30/33'),
(30, 93, 'A film that excels in its character development.', True, NULL, '2021-07-15', 'https://example.com/critic/30/93'),
(30, 10, 'A film that is a feast for the senses.', False, '4.0', '2022-07-20', 'https://example.com/critic/30/10'),
(30, 3, 'A missed opportunity with a talented cast.', False, '2.0', '2019-09-12', 'https://example.com/critic/30/3'),
(30, 58, 'A film that is both entertaining and thought provoking.', True, '3.5', '2024-01-13', 'https://example.com/critic/30/58'),
(30, 23, 'I would not recommend it.', True, NULL, '2024-04-10', 'https://example.com/critic/30/23'),
(30, 68, 'A film that made me understand.', False, NULL, '2025-02-08', 'https://example.com/critic/30/68'),
(30, 1, 'A film that pushes boundaries and expectations.', True, '4.5', '2025-02-01', 'https://example.com/critic/30/1'),
(30, 12, 'A film that made me cry.', False, NULL, '2024-02-01', 'https://example.com/critic/30/12'),
(30, 78, 'A film that captivates with its originality.', False, '1.0', '2021-04-12', 'https://example.com/critic/30/78'),
(30, 69, 'A must see for everyone.', True, '4.0', '2021-02-23', 'https://example.com/critic/30/69'),
(30, 7, 'Fails to deliver on its intriguing premise.', False, NULL, '2024-01-17', 'https://example.com/critic/30/7');


-- users	
INSERT INTO users (name, registration_date) VALUES 
('Projectionist', '2018-09-05'),
('DirectorCut', '2019-04-18'),
('PopcornTime', '2019-11-27'),
('SilverScreen', '2020-06-08'),
('FilmNoirFan', '2020-12-01'),
('ActionJackson', '2021-03-19'),
('RomComLover', '2021-08-11'),
('ScifiGeek', '2022-01-25'),
('HorrorFan', '2022-05-17'),
('IndieFilmBuff', '2022-09-30'),
('IndieFlickFan', '2015-08-03'),
('BlockbusterBro', '2016-10-19'),
('RomComJunkie', '2017-02-28'),
('ActionAddict', '2018-06-12'),
('ThrillerHunter', '2019-09-22'),
('DramaQueen88', '2020-01-10'),
('CinephileMax', '2014-12-05'),
('HorrorNerd', '2015-07-17'),
('FilmJunkie85', '2016-03-26'),
('OscarChaser', '2017-08-31'),
('ForeignFilmFan', '2018-04-11'),
('PopcornCritic', '2019-11-06'),
('CinemaSnob', '2020-07-20'),
('ToonWatcher', '2015-05-15'),
('ClassicReelz', '2016-01-21'),
('BingeReviewer', '2017-06-09'),
('SciFiScout', '2018-03-04'),
('ArtHouseFan', '2019-10-13'),
('MovieWhizKid', '2020-05-25'),
('SilverScreenSam', '2015-09-01'),
('TVandFilmGeek', '2016-11-17'),
('MidnightReels', '2017-04-03'),
('CouchCritic', '2018-08-23'),
('StreamingSeeker', '2019-01-09'),
('MovieMuse', '2020-06-30'),
('FilmFiesta', '2014-10-10'),
('CritiqueQueen', '2015-11-22'),
('DocuAddict', '2016-08-08'),
('MovieAddict007', '2017-12-16'),
('ReelManiac', '2018-09-27'),
('WatchPartyHost', '2019-02-14'),
('TrilogyTracker', '2020-08-18'),
('MovieManiaMike', '2015-04-30'),
('CozyCinema', '2016-06-13'),
('DirectorDreamer', '2017-10-29'),
('SceneStealer', '2018-01-05'),
('IndieVibesOnly', '2019-05-21'),
('FranchiseFollower', '2020-03-03'),
('FilmBuffBri', '2014-11-11'),
('OpeningNightFan', '2015-01-27'),
('MarathonReviewer', '2016-02-09'),
('GenreGuru', '2017-11-11'),
('ChickFlickCritic', '2018-05-18'),
('PremiereGoer', '2019-07-07'),
('SeriesWatcherX', '2020-10-24'),
('SitcomStan', '2015-06-20'),
('CinemaCraver', '2016-12-01'),
('SpoilerAlert22', '2017-03-13'),
('EpicSceneLover', '2018-07-07'),
('BehindTheLens', '2019-06-29'),
('RewatchRater', '2020-09-15'),
('TheCriticNextDoor', '2014-09-09'),
('SilentCinemaFan', '2015-02-18'),
('SuperheroSavvy', '2016-05-11'),
('MysteryWatcher', '2017-09-22'),
('BoxOfficeBuff', '2018-12-04'),
('FlicksAndFeels', '2019-08-08'),
('TheFinalCut', '2020-11-29'),
('CreditsRoller', '2015-03-07'),
('FlashbackFilms', '2016-04-04'),
('MovieNostalgia', '2017-01-30'),
('OnTheBigScreen', '2018-02-22'),
('FanTheoryNerd', '2019-03-12'),
('CultClassicFan', '2020-04-04'),
('TheMovieMind', '2015-01-12'),
('PlotTwistPro', '2016-04-08'),
('ScriptSniffer', '2017-07-19'),
('SoundtrackSoul', '2018-10-05'),
('FrameByFrame', '2019-01-25'),
('GoldenAgeFan', '2020-03-17'),
('MovieMixer', '2014-12-29'),
('OscarBuzzDude', '2015-05-04'),
('FilmCompass', '2016-09-23'),
('BingeCritique', '2017-11-30'),
('CinemaSoulmate', '2018-06-14'),
('DocuFanatic', '2019-08-19'),
('ReelTalker', '2020-12-21'),
('MovieSnackie', '2015-07-09'),
('RetroCinephile', '2016-11-15'),
('SceneSleuth', '2017-02-18'),
('DramaDetective', '2018-03-26'),
('ArthouseGuru', '2019-05-09'),
('CliffhangerHunter', '2020-06-06'),
('BlockbusterBilly', '2014-10-01'),
('RomanceRater', '2015-03-03'),
('IndieIcon', '2016-08-14'),
('PopcornMaster', '2017-06-22'),
('OpeningCreditsFan', '2018-01-07'),
('ScreenScout', '2019-07-27'),
('HomeTheaterNerd', '2020-10-02'),
('DystopiaWatcher', '2015-06-01'),
('FilmFestFan', '2016-02-12'),
('CinemaCarnivore', '2017-04-21'),
('CriticInTheMaking', '2018-09-10'),
('MovieMaven', '2019-02-17'),
('EpicSagaFan', '2020-08-25'),
('FilmNibbler', '2014-09-19'),
('CineSnackLover', '2015-12-01'),
('FantasyFilmFan', '2016-10-16'),
('SitcomCritter', '2017-03-09'),
('AnimatedSoul', '2018-11-05'),
('WeekendWatcher', '2019-04-30'),
('NightOwlReels', '2020-01-19'),
('FilmRoomFan', '2015-10-28'),
('SeriesAddict27', '2016-05-25'),
('CreditsCrawler', '2017-08-03'),
('TheRealRater', '2018-02-20'),
('TragedyTaster', '2019-06-18'),
('BigScreenBeast', '2020-09-01'),
('CharacterCritic', '2015-11-14'),
('ThePlotPilot', '2016-07-03'),
('EndCreditsLover', '2017-12-22'),
('MellowMovieGuy', '2018-05-11'),
('MellowMovieGuy', '2018-05-11'),
('CinemaLover', '2020-01-15'),
('FilmFanatic', '2019-03-22'),
('Cinephile', '2021-07-30'),
('MovieBuff', '2022-06-25'),
('ReelTalker', '2023-08-28'),
('ScreenSavant', '2024-10-04'),
('FlickFan', '2018-12-14'),
('DirectorDude', '2020-11-21'),
('PlotTwistPro', '2021-09-30'),
('TheSilentViewer', '2019-10-15'),
('FilmFiend', '2022-07-18'),
('Cinephile', '2023-05-14'),
('MovieManiac', '2024-03-09'),
('ReelFanatic', '2018-08-11'),
('CinemaSavant', '2019-02-22'),
('FilmCritic', '2020-12-26'),
('MovieNerd', '2021-11-18'),
('ScreenJunkie', '2022-01-14'),
('Cinephile', '2023-03-30'),
('FilmBuff', '2024-04-20'),
('MovieGeek', '2018-07-19'),
('ReelEnthusiast', '2019-11-10'),
('CinemaAddict', '2020-05-15'),
('FilmLover', '2021-08-22'),
('MovieCritic', '2022-09-12'),
('ScreenFanatic', '2023-10-30'),
('Cinephile', '2024-02-14'),
('FilmBuff', '2018-03-25'),
('MovieAficionado', '2019-06-20'),
('ReelWatcher', '2020-08-15'),
('CinemaEnthusiast', '2021-12-01'),
('FilmJunkie', '2022-04-18'),
('MovieLover', '2023-07-22'),
('ScreenCritic', '2024-01-10'),
('Cinephile', '2018-11-30'),
('FilmFan', '2019-05-05'),
('MovieBuff', '2020-09-20'),
('ReelCritic', '2021-03-14'),
('CinemaJunkie', '2022-10-28'),
('FilmEnthusiast', '2023-02-19'),
('MovieWatcher', '2024-06-12'),
('ScreenGeek', '2018-04-22'),
('Cinephile', '2019-08-17'),
('FilmAficionado', '2020-12-11'),
('MovieCritic', '2021-07-05'),
('ReelFan', '2022-11-14'),
('CinemaLover', '2023-01-29'),
('FilmBuff', '2024-03-18'),
('MovieGeek', '2018-02-10'),
('ReelWatcher', '2019-09-03'),
('CinemaSavant', '2020-06-27'),
('FilmNerd', '2021-10-21'),
('MovieEnthusiast', '2022-08-16'),
('ScreenFan', '2023-04-11'),
('Cinephile', '2024-05-26'),
('FilmCritic', '2018-01-17'),
('MovieJunkie', '2019-12-08'),
('ReelAddict', '2020-03-21'),
('CinemaGeek', '2021-11-09'),
('FilmWatcher', '2022-02-14'),
('MovieFanatic', '2023-06-05'),
('ScreenAficionado', '2024-07-19'),
('CinemaBuff', '2018-10-01'),
('FilmSavant', '2019-04-12'),
('MovieEnthusiast', '2020-11-18'),
('ReelCritic', '2021-05-23'),
('CinemaNerd', '2022-09-07'),
('FilmGeek', '2023-01-02'),
('MovieAddict', '2024-08-30'),
('ScreenJunkie', '2018-12-20'),
('CinemaFan', '2019-07-14'),
('FilmBuff', '2020-02-16'),
('MovieBuff', '2020-09-20'),
('ReelCritic', '2021-03-14'),
('CinemaJunkie', '2022-10-28'),
('FilmEnthusiast', '2023-02-19'),
('MovieWatcher', '2024-06-12'),
('ScreenGeek', '2018-04-22'),
('Cinephile', '2019-08-17'),
('FilmAficionado', '2020-12-11'),
('MovieCritic', '2021-07-05'),
('MovieSavant', '2021-06-10'),
('ReelGeek', '2022-03-26'),
('CinemaCritic', '2023-10-08'),
('FilmAddict', '2024-12-15'),
('MovieNerd', '2018-05-27'),
('ReelFanatic', '2019-11-01'),
('CinemaWatcher', '2020-08-22'),
('FilmEnthusiast', '2021-04-17'),
('MovieJunkie', '2022-01-13'),
('ScreenGeek', '2023-09-24'),
('Cinephile', '2024-02-05'),
('FilmCritic', '2018-03-08'),
('MovieBuff', '2019-10-19'),
('ReelWatcher', '2020-12-30'),
('CinemaAficionado', '2021-07-15'),
('FilmFanatic', '2022-11-11'),
('MovieGeek', '2023-05-01'),
('ScreenSavant', '2024-06-21'),
('Cinephile', '2018-09-12'),
('FilmJunkie', '2019-01-18'),
('MovieManiac', '2020-04-29'),
('ReelEnthusiast', '2021-08-07'),
('CinemaAddict', '2022-02-26'),
('FilmLover', '2023-03-15'),
('MovieCritic', '2024-10-11'),
('ScreenFanatic', '2018-06-13'),
('Cinephile', '2019-12-21'),
('FilmBuff', '2020-05-30'),
('MovieAficionado', '2021-09-17'),
('MovieBuff42', '2015-03-12'),
('CinemaLover99', '2016-07-22'),
('FilmFanatic', '2017-01-15'),
('ReelWatcher', '2017-05-30'),
('ScreenQueen', '2018-02-14'),
('Projectionist', '2018-09-05'),
('DirectorCut', '2019-04-18'),
('PopcornTime', '2019-11-27'),
('SilverScreen', '2020-06-08'),
('FilmNoirFan', '2020-12-01'),
('ActionJackson', '2021-03-19'),
('RomComLover', '2021-08-11'),
('ScifiGeek', '2022-01-25'),
('HorrorFan', '2022-05-17'),
('IndieFilmBuff', '2022-09-30'),
('IndieFlickFan', '2015-08-03'),
('BlockbusterBro', '2016-10-19'),
('RomComJunkie', '2017-02-28'),
('ActionAddict', '2018-06-12'),
('ThrillerHunter', '2019-09-22'),
('DramaQueen88', '2020-01-10'),
('CinephileMax', '2014-12-05'),
('HorrorNerd', '2015-07-17'),
('FilmJunkie85', '2016-03-26'),
('OscarChaser', '2017-08-31'),
('ForeignFilmFan', '2018-04-11'),
('PopcornCritic', '2019-11-06'),
('CinemaSnob', '2020-07-20'),
('ToonWatcher', '2015-05-15'),
('ClassicReelz', '2016-01-21'),
('BingeReviewer', '2017-06-09'),
('SciFiScout', '2018-03-04'),
('ArtHouseFan', '2019-10-13'),
('MovieWhizKid', '2020-05-25'),
('SilverScreenSam', '2015-09-01'),
('TVandFilmGeek', '2016-11-17'),
('MidnightReels', '2017-04-03'),
('CouchCritic', '2018-08-23'),
('StreamingSeeker', '2019-01-09'),
('MovieMuse', '2020-06-30'),
('FilmFiesta', '2014-10-10'),
('CritiqueQueen', '2015-11-22'),
('DocuAddict', '2016-08-08'),
('MovieAddict007', '2017-12-16'),
('ReelManiac', '2018-09-27'),
('WatchPartyHost', '2019-02-14'),
('TrilogyTracker', '2020-08-18'),
('MovieManiaMike', '2015-04-30'),
('CozyCinema', '2016-06-13'),
('DirectorDreamer', '2017-10-29'),
('SceneStealer', '2018-01-05'),
('IndieVibesOnly', '2019-05-21'),
('FranchiseFollower', '2020-03-03'),
('FilmBuffBri', '2014-11-11'),
('OpeningNightFan', '2015-01-27'),
('MarathonReviewer', '2016-02-09'),
('GenreGuru', '2017-11-11'),
('ChickFlickCritic', '2018-05-18'),
('PremiereGoer', '2019-07-07'),
('SeriesWatcherX', '2020-10-24'),
('SitcomStan', '2015-06-20'),
('CinemaCraver', '2016-12-01'),
('SpoilerAlert22', '2017-03-13'),
('EpicSceneLover', '2018-07-07'),
('BehindTheLens', '2019-06-29'),
('RewatchRater', '2020-09-15'),
('TheCriticNextDoor', '2014-09-09'),
('SilentCinemaFan', '2015-02-18'),
('SuperheroSavvy', '2016-05-11'),
('MysteryWatcher', '2017-09-22'),
('BoxOfficeBuff', '2018-12-04'),
('FlicksAndFeels', '2019-08-08'),
('TheFinalCut', '2020-11-29'),
('CreditsRoller', '2015-03-07'),
('FlashbackFilms', '2016-04-04'),
('MovieNostalgia', '2017-01-30'),
('OnTheBigScreen', '2018-02-22'),
('FanTheoryNerd', '2019-03-12'),
('CultClassicFan', '2020-04-04'),
('TheMovieMind', '2015-01-12'),
('PlotTwistPro', '2016-04-08'),
('ScriptSniffer', '2017-07-19'),
('SoundtrackSoul', '2018-10-05'),
('FrameByFrame', '2019-01-25'),
('GoldenAgeFan', '2020-03-17'),
('MovieMixer', '2014-12-29'),
('OscarBuzzDude', '2015-05-04'),
('FilmCompass', '2016-09-23'),
('BingeCritique', '2017-11-30'),
('CinemaSoulmate', '2018-06-14'),
('DocuFanatic', '2019-08-19'),
('ReelTalker', '2020-12-21'),
('MovieSnackie', '2015-07-09'),
('RetroCinephile', '2016-11-15'),
('SceneSleuth', '2017-02-18'),
('DramaDetective', '2018-03-26'),
('MovieBuff42', '2015-03-12'),
('CinemaLover99', '2016-07-22'),
('FilmFanatic', '2017-01-15'),
('ReelWatcher', '2017-05-30'),
('ScreenQueen', '2018-02-14'),
('Projectionist', '2018-09-05'),
('DirectorCut', '2019-04-18'),
('PopcornTime', '2019-11-27'),
('SilverScreen', '2020-06-08'),
('FilmNoirFan', '2020-12-01'),
('ActionJackson', '2021-03-19'),
('RomComLover', '2021-08-11'),
('ScifiGeek', '2022-01-25'),
('HorrorFan', '2022-05-17'),
('IndieFilmBuff', '2022-09-30'),
('IndieFlickFan', '2015-08-03'),
('BlockbusterBro', '2016-10-19'),
('RomComJunkie', '2017-02-28'),
('ActionAddict', '2018-06-12'),
('ThrillerHunter', '2019-09-22'),
('DramaQueen88', '2020-01-10'),
('CinephileMax', '2014-12-05'),
('HorrorNerd', '2015-07-17'),
('FilmJunkie85', '2016-03-26'),
('OscarChaser', '2017-08-31'),
('ForeignFilmFan', '2018-04-11'),
('PopcornCritic', '2019-11-06'),
('CinemaSnob', '2020-07-20'),
('ToonWatcher', '2015-05-15'),
('ClassicReelz', '2016-01-21'),
('BingeReviewer', '2017-06-09'),
('SciFiScout', '2018-03-04'),
('ArtHouseFan', '2019-10-13'),
('MovieWhizKid', '2020-05-25'),
('SilverScreenSam', '2015-09-01'),
('TVandFilmGeek', '2016-11-17'),
('MidnightReels', '2017-04-03'),
('CouchCritic', '2018-08-23'),
('StreamingSeeker', '2019-01-09'),
('MovieMuse', '2020-06-30'),
('FilmFiesta', '2014-10-10'),
('CritiqueQueen', '2015-11-22'),
('DocuAddict', '2016-08-08'),
('MovieAddict007', '2017-12-16'),
('ReelManiac', '2018-09-27'),
('WatchPartyHost', '2019-02-14'),
('TrilogyTracker', '2020-08-18'),
('MovieManiaMike', '2015-04-30'),
('CozyCinema', '2016-06-13'),
('DirectorDreamer', '2017-10-29'),
('SceneStealer', '2018-01-05'),
('IndieVibesOnly', '2019-05-21'),
('FranchiseFollower', '2020-03-03'),
('FilmBuffBri', '2014-11-11'),
('OpeningNightFan', '2015-01-27'),
('MarathonReviewer', '2016-02-09'),
('GenreGuru', '2017-11-11'),
('ChickFlickCritic', '2018-05-18'),
('PremiereGoer', '2019-07-07'),
('SeriesWatcherX', '2020-10-24'),
('SitcomStan', '2015-06-20'),
('CinemaCraver', '2016-12-01'),
('SpoilerAlert22', '2017-03-13'),
('EpicSceneLover', '2018-07-07'),
('BehindTheLens', '2019-06-29'),
('RewatchRater', '2020-09-15'),
('TheCriticNextDoor', '2014-09-09'),
('SilentCinemaFan', '2015-02-18'),
('SuperheroSavvy', '2016-05-11'),
('MysteryWatcher', '2017-09-22'),
('BoxOfficeBuff', '2018-12-04'),
('FlicksAndFeels', '2019-08-08'),
('TheFinalCut', '2020-11-29'),
('CreditsRoller', '2015-03-07'),
('FlashbackFilms', '2016-04-04'),
('MovieNostalgia', '2017-01-30'),
('OnTheBigScreen', '2018-02-22'),
('FanTheoryNerd', '2019-03-12'),
('CultClassicFan', '2020-04-04'),
('TheMovieMind', '2015-01-12'),
('PlotTwistPro', '2016-04-08'),
('ScriptSniffer', '2017-07-19'),
('SoundtrackSoul', '2018-10-05'),
('FrameByFrame', '2019-01-25'),
('GoldenAgeFan', '2020-03-17'),
('MovieMixer', '2014-12-29'),
('OscarBuzzDude', '2015-05-04'),
('FilmCompass', '2016-09-23'),
('BingeCritique', '2017-11-30'),
('CinemaSoulmate', '2018-06-14'),
('DocuFanatic', '2019-08-19'),
('ReelTalker', '2020-12-21'),
('MovieSnackie', '2015-07-09'),
('RetroCinephile', '2016-11-15'),
('SceneSleuth', '2017-02-18'),
('DramaDetective', '2018-03-26'),
('MovieBuff42', '2015-03-12'),
('CinemaLover99', '2016-07-22'),
('FilmFanatic', '2017-01-15'),
('ReelWatcher', '2017-05-30'),
('ScreenQueen', '2018-02-14'),
('Projectionist', '2018-09-05'),
('DirectorCut', '2019-04-18'),
('PopcornTime', '2019-11-27'),
('SilverScreen', '2020-06-08'),
('FilmNoirFan', '2020-12-01'),
('ActionJackson', '2021-03-19'),
('RomComLover', '2021-08-11'),
('ScifiGeek', '2022-01-25'),
('HorrorFan', '2022-05-17'),
('IndieFilmBuff', '2022-09-30'),
('IndieFlickFan', '2015-08-03'),
('BlockbusterBro', '2016-10-19'),
('RomComJunkie', '2017-02-28'),
('ActionAddict', '2018-06-12'),
('ThrillerHunter', '2019-09-22'),
('DramaQueen88', '2020-01-10'),
('CinephileMax', '2014-12-05'),
('HorrorNerd', '2015-07-17'),
('FilmJunkie85', '2016-03-26'),
('OscarChaser', '2017-08-31'),
('ForeignFilmFan', '2018-04-11'),
('PopcornCritic', '2019-11-06'),
('CinemaSnob', '2020-07-20'),
('ToonWatcher', '2015-05-15'),
('ClassicReelz', '2016-01-21'),
('BingeReviewer', '2017-06-09'),
('SciFiScout', '2018-03-04'),
('ArtHouseFan', '2019-10-13'),
('MovieWhizKid', '2020-05-25'),
('SilverScreenSam', '2015-09-01'),
('TVandFilmGeek', '2016-11-17'),
('MidnightReels', '2017-04-03'),
('CouchCritic', '2018-08-23'),
('StreamingSeeker', '2019-01-09'),
('MovieMuse', '2020-06-30'),
('FilmFiesta', '2014-10-10'),
('CritiqueQueen', '2015-11-22'),
('DocuAddict', '2016-08-08'),
('MovieAddict007', '2017-12-16'),
('ReelManiac', '2018-09-27'),
('WatchPartyHost', '2019-02-14'),
('TrilogyTracker', '2020-08-18'),
('MovieManiaMike', '2015-04-30'),
('CozyCinema', '2016-06-13'),
('DirectorDreamer', '2017-10-29'),
('SceneStealer', '2018-01-05'),
('IndieVibesOnly', '2019-05-21'),
('FranchiseFollower', '2020-03-03'),
('FilmBuffBri', '2014-11-11'),
('OpeningNightFan', '2015-01-27'),
('MarathonReviewer', '2016-02-09'),
('GenreGuru', '2017-11-11'),
('ChickFlickCritic', '2018-05-18'),
('PremiereGoer', '2019-07-07'),
('SeriesWatcherX', '2020-10-24'),
('SitcomStan', '2015-06-20'),
('CinemaCraver', '2016-12-01'),
('SpoilerAlert22', '2017-03-13'),
('EpicSceneLover', '2018-07-07'),
('BehindTheLens', '2019-06-29'),
('RewatchRater', '2020-09-15'),
('TheCriticNextDoor', '2014-09-09'),
('SilentCinemaFan', '2015-02-18'),
('SuperheroSavvy', '2016-05-11'),
('MysteryWatcher', '2017-09-22'),
('BoxOfficeBuff', '2018-12-04'),
('FlicksAndFeels', '2019-08-08'),
('TheFinalCut', '2020-11-29'),
('CreditsRoller', '2015-03-07'),
('FlashbackFilms', '2016-04-04'),
('MovieNostalgia', '2017-01-30'),
('OnTheBigScreen', '2018-02-22'),
('FanTheoryNerd', '2019-03-12'),
('CultClassicFan', '2020-04-04'),
('TheMovieMind', '2015-01-12'),
('PlotTwistPro', '2016-04-08'),
('ScriptSniffer', '2017-07-19'),
('SoundtrackSoul', '2018-10-05'),
('FrameByFrame', '2019-01-25'),
('GoldenAgeFan', '2020-03-17'),
('MovieMixer', '2014-12-29'),
('OscarBuzzDude', '2015-05-04'),
('FilmCompass', '2016-09-23'),
('BingeCritique', '2017-11-30'),
('CinemaSoulmate', '2018-06-14'),
('DocuFanatic', '2019-08-19'),
('ReelTalker', '2020-12-21'),
('MovieSnackie', '2015-07-09'),
('RetroCinephile', '2016-11-15'),
('SceneSleuth', '2017-02-18'),
('DramaDetective', '2018-03-26'),
('MovieBuff42', '2015-03-12'),
('CinemaLover99', '2016-07-22'),
('FilmFanatic', '2017-01-15'),
('ReelWatcher', '2017-05-30'),
('ScreenQueen', '2018-02-14'),
('Projectionist', '2018-09-05'),
('DirectorCut', '2019-04-18'),
('PopcornTime', '2019-11-27'),
('SilverScreen', '2020-06-08'),
('FilmNoirFan', '2020-12-01'),
('ActionJackson', '2021-03-19'),
('RomComLover', '2021-08-11'),
('ScifiGeek', '2022-01-25'),
('HorrorFan', '2022-05-17'),
('IndieFilmBuff', '2022-09-30'),
('IndieFlickFan', '2015-08-03'),
('BlockbusterBro', '2016-10-19'),
('RomComJunkie', '2017-02-28'),
('ActionAddict', '2018-06-12'),
('ThrillerHunter', '2019-09-22'),
('DramaQueen88', '2020-01-10'),
('CinephileMax', '2014-12-05'),
('HorrorNerd', '2015-07-17'),
('FilmJunkie85', '2016-03-26'),
('OscarChaser', '2017-08-31'),
('ForeignFilmFan', '2018-04-11'),
('PopcornCritic', '2019-11-06'),
('CinemaSnob', '2020-07-20'),
('ToonWatcher', '2015-05-15'),
('ClassicReelz', '2016-01-21'),
('BingeReviewer', '2017-06-09'),
('SciFiScout', '2018-03-04'),
('ArtHouseFan', '2019-10-13'),
('MovieWhizKid', '2020-05-25'),
('SilverScreenSam', '2015-09-01'),
('TVandFilmGeek', '2016-11-17'),
('MidnightReels', '2017-04-03'),
('CouchCritic', '2018-08-23'),
('StreamingSeeker', '2019-01-09'),
('MovieMuse', '2020-06-30'),
('FilmFiesta', '2014-10-10'),
('CritiqueQueen', '2015-11-22'),
('DocuAddict', '2016-08-08'),
('MovieAddict007', '2017-12-16'),
('ReelManiac', '2018-09-27'),
('WatchPartyHost', '2019-02-14'),
('TrilogyTracker', '2020-08-18'),
('MovieManiaMike', '2015-04-30'),
('CozyCinema', '2016-06-13'),
('DirectorDreamer', '2017-10-29'),
('SceneStealer', '2018-01-05'),
('IndieVibesOnly', '2019-05-21'),
('FranchiseFollower', '2020-03-03'),
('FilmBuffBri', '2014-11-11'),
('OpeningNightFan', '2015-01-27'),
('MarathonReviewer', '2016-02-09'),
('GenreGuru', '2017-11-11'),
('ChickFlickCritic', '2018-05-18'),
('PremiereGoer', '2019-07-07'),
('SeriesWatcherX', '2020-10-24'),
('SitcomStan', '2015-06-20'),
('CinemaCraver', '2016-12-01'),
('SpoilerAlert22', '2017-03-13'),
('EpicSceneLover', '2018-07-07'),
('BehindTheLens', '2019-06-29'),
('RewatchRater', '2020-09-15'),
('TheCriticNextDoor', '2014-09-09'),
('SilentCinemaFan', '2015-02-18'),
('SuperheroSavvy', '2016-05-11'),
('MysteryWatcher', '2017-09-22'),
('BoxOfficeBuff', '2018-12-04'),
('FlicksAndFeels', '2019-08-08'),
('TheFinalCut', '2020-11-29'),
('CreditsRoller', '2015-03-07'),
('FlashbackFilms', '2016-04-04'),
('MovieNostalgia', '2017-01-30'),
('OnTheBigScreen', '2018-02-22'),
('FanTheoryNerd', '2019-03-12'),
('CultClassicFan', '2020-04-04'),
('TheMovieMind', '2015-01-12'),
('PlotTwistPro', '2016-04-08'),
('ScriptSniffer', '2017-07-19'),
('SoundtrackSoul', '2018-10-05'),
('FrameByFrame', '2019-01-25'),
('GoldenAgeFan', '2020-03-17'),
('MovieMixer', '2014-12-29'),
('OscarBuzzDude', '2015-05-04'),
('FilmCompass', '2016-09-23'),
('BingeCritique', '2017-11-30'),
('CinemaSoulmate', '2018-06-14'),
('DocuFanatic', '2019-08-19'),
('ReelTalker', '2020-12-21'),
('MovieSnackie', '2015-07-09'),
('RetroCinephile', '2016-11-15'),
('SceneSleuth', '2017-02-18'),
('DramaDetective', '2018-03-26'),
('MovieBuff42', '2015-03-12'),
('CinemaLover99', '2016-07-22'),
('FilmFanatic', '2017-01-15'),
('ReelWatcher', '2017-05-30'),
('ScreenQueen', '2018-02-14'),
('Projectionist', '2018-09-05'),
('DirectorCut', '2019-04-18'),
('PopcornTime', '2019-11-27'),
('SilverScreen', '2020-06-08'),
('FilmNoirFan', '2020-12-01'),
('ActionJackson', '2021-03-19'),
('RomComLover', '2021-08-11'),
('ScifiGeek', '2022-01-25'),
('HorrorFan', '2022-05-17'),
('IndieFilmBuff', '2022-09-30'),
('IndieFlickFan', '2015-08-03'),
('BlockbusterBro', '2016-10-19'),
('RomComJunkie', '2017-02-28'),
('ActionAddict', '2018-06-12'),
('ThrillerHunter', '2019-09-22'),
('DramaQueen88', '2020-01-10'),
('CinephileMax', '2014-12-05'),
('HorrorNerd', '2015-07-17'),
('FilmJunkie85', '2016-03-26'),
('OscarChaser', '2017-08-31'),
('ForeignFilmFan', '2018-04-11'),
('PopcornCritic', '2019-11-06'),
('CinemaSnob', '2020-07-20'),
('ToonWatcher', '2015-05-15'),
('ClassicReelz', '2016-01-21'),
('BingeReviewer', '2017-06-09'),
('SciFiScout', '2018-03-04'),
('ArtHouseFan', '2019-10-13'),
('MovieWhizKid', '2020-05-25'),
('SilverScreenSam', '2015-09-01'),
('TVandFilmGeek', '2016-11-17'),
('MidnightReels', '2017-04-03'),
('CouchCritic', '2018-08-23'),
('StreamingSeeker', '2019-01-09'),
('MovieMuse', '2020-06-30'),
('FilmFiesta', '2014-10-10'),
('CritiqueQueen', '2015-11-22'),
('DocuAddict', '2016-08-08'),
('MovieAddict007', '2017-12-16'),
('ReelManiac', '2018-09-27'),
('WatchPartyHost', '2019-02-14'),
('TrilogyTracker', '2020-08-18'),
('MovieManiaMike', '2015-04-30'),
('CozyCinema', '2016-06-13'),
('DirectorDreamer', '2017-10-29'),
('SceneStealer', '2018-01-05'),
('IndieVibesOnly', '2019-05-21'),
('FranchiseFollower', '2020-03-03'),
('FilmBuffBri', '2014-11-11'),
('OpeningNightFan', '2015-01-27'),
('MarathonReviewer', '2016-02-09'),
('GenreGuru', '2017-11-11'),
('ChickFlickCritic', '2018-05-18'),
('PremiereGoer', '2019-07-07'),
('SeriesWatcherX', '2020-10-24'),
('SitcomStan', '2015-06-20'),
('CinemaCraver', '2016-12-01');



-- user_reviews
INSERT INTO user_reviews (feature_id, user_id, review_text, score, review_date, is_verified) VALUES
  (1, 111, 'A film that made me reflect.', 3.5, '2022-11-19', True),
  (1, 16, 'A film that made me question.', 4.0, '2022-05-06', True),
  (1, 45, 'A classic in the making.', 5.0, '2021-06-04', True),
  (1, 19, 'An emotional rollercoaster.', 0.5, '2020-06-29', True),
  (1, 109, 'A film that is both entertaining and thought provoking.', 4.5, '2024-01-05', True),
  (1, 77, 'A heartfelt story that resonates deeply.', 5.0, '2022-12-17', True),
  (1, 6, 'An ambitious project that partially succeeds.', 4.0, '2024-04-05', True),
  (1, 49, 'A classic in the making.', 1.0, '2021-01-24', True),
  (1, 22, 'A beautiful story.', 3.5, '2024-04-07', False),
  (1, 85, 'A film that is a blend of humor and drama.', 4.0, '2023-03-20', False),
  (1, 36, 'A film that is visually stunning but narratively weak.', 4.0, '2024-03-26', True),
  (1, 89, 'A film that is visually stunning but narratively weak.', 4.0, '2018-03-09', True),
  (1, 112, 'A cinematic experience that lingers long after.', 2.5, '2020-01-04', True),
  (1, 95, 'Striking visuals but a predictable plot.', 4.0, '2022-10-18', True),
  (1, 78, 'A refreshing take on a classic story.', 2.5, '2018-09-22', True),
  (1, 42, 'A refreshing take on a classic story.', 4.0, '2022-12-14', True),
  (1, 54, 'A film that is a journey through time and space.', 0.5, '2020-04-06', True),
  (1, 24, 'Fails to deliver on its intriguing premise.', 3.5, '2025-02-03', True),
  (1, 75, 'Striking visuals but a predictable plot.', 5.0, '2018-10-27', True),
  (1, 34, 'Overhyped in my opinion.', 4.0, '2019-04-18', True),
  (1, 125, 'Loved it, would watch again!', 3.5, '2020-01-25', True),
  (1, 14, 'A film that resonates with contemporary issues.', 4.0, '2023-11-24', True),
  (1, 108, 'A cinematic experience that lingers long after.', 4.0, '2023-12-11', True),
  (1, 83, 'Totally underrated.', 1.0, '2022-05-31', True),
  (1, 26, 'A film that feels both familiar and fresh.', 4.0, '2020-02-12', True),
  (1, 18, 'A film that feels both familiar and fresh.', 4.5, '2022-01-30', True),
  (1, 101, 'Surprisingly good!', 1.5, '2021-12-23', True),
  (1, 91, 'An exhilarating blend of style and substance.', 5.0, '2025-04-02', True),
  (2, 81, 'A film that made me think.', 4.0, '2023-11-19', True),
  (2, 122, 'A film that made me dream.', 5.0, '2018-02-23', False),
  (2, 100, 'Not my cup of tea.', 4.5, '2019-08-09', True),
  (2, 93, 'A film that pushes boundaries and expectations.', 3.0, '2023-02-28', False),
  (2, 29, 'Understated performances elevate the film.', 4.0, '2024-04-11', True),
  (2, 111, 'A film that is a testament to the directors vision.', 4.0, '2021-10-10', True),
  (2, 104, 'Ambitious in scope, though occasionally uneven.', 0.5, '2023-07-19', True),
  (2, 24, 'A film that made me hate.', 3.5, '2021-01-04', True),
  (2, 39, 'A nuanced exploration of genre.', 1.0, '2018-09-26', True),
  (2, 13, 'A film that struggles to find its footing.', 1.5, '2022-07-23', True),
  (2, 116, 'A film that made me laugh.', 4.0, '2019-10-09', True),
  (2, 74, 'A return to form for the director.', 4.5, '2023-06-10', True),
  (2, 53, 'A gripping narrative that keeps you on edge.', 3.5, '2018-07-24', True),
  (2, 35, 'Great cast and story!', 2.0, '2024-11-27', True),
  (2, 68, 'Loved it, would watch again!', 5.0, '2020-04-14', True),
  (2, 18, 'A film that made me believe.', 3.5, '2021-09-09', True),
  (2, 43, 'A cinematic triumph that deserves accolades.', 3.5, '2018-03-07', True),
  (2, 4, 'I was disappointed.', 4.5, '2022-08-25', True),
  (2, 50, 'A bold reimagining of the original material.', 4.0, '2018-01-14', True),
  (2, 10, 'I loved the cinematography.', 3.5, '2021-08-11', True),
  (2, 112, 'A refreshing take on a classic story.', 4.5, '2021-03-28', False),
  (2, 96, 'A film that made me love.', 5.0, '2023-12-01', True),
  (2, 117, 'A film that captivates with its originality.', 2.5, '2021-05-21', True),
  (2, 56, 'A film that made me think.', 3.5, '2020-12-30', False),
  (2, 31, 'A classic in the making.', 1.5, '2025-04-23', True),
  (2, 23, 'A beautiful story.', 2.5, '2024-05-09', True),
  (2, 21, 'A film that is a rollercoaster of emotions.', 3.5, '2020-11-26', False),
  (2, 9, 'A film that is a bold statement on society.', 4.0, '2020-03-22', True),
  (2, 2, 'Understated performances elevate the film.', 5.0, '2021-07-13', False),
  (2, 98, 'A film that made me happy.', 3.5, '2018-06-15', True),
  (2, 89, 'Overhyped in my opinion.', 5.0, '2022-04-21', True),
  (2, 64, 'A film that made me dream.', 4.5, '2024-12-01', False),
  (2, 72, 'Striking visuals but a predictable plot.', 3.5, '2025-02-13', True),
  (2, 99, 'An exhilarating blend of style and substance.', 2.5, '2019-05-12', True),
  (2, 27, 'A film that is a poignant commentary on life.', 5.0, '2020-12-28', True),
  (2, 80, 'A film that is a journey through time and space.', 4.0, '2020-05-12', True),
  (2, 114, 'A masterclass in storytelling and direction.', 2.5, '2024-10-29', True),
  (2, 94, 'Fails to deliver on its intriguing premise.', 4.5, '2021-12-17', True),
  (2, 6, 'A film that struggles to find its footing.', 1.0, '2023-08-26', True),
  (2, 38, 'A film that made me dream.', 4.5, '2024-09-25', False),
  (2, 15, 'Loved it, would watch again!', 4.5, '2022-12-11', True),
  (2, 101, 'A visual feast that lacks emotional depth.', 3.5, '2023-09-10', True),
  (2, 125, 'A film that made me reflect.', 4.0, '2023-03-03', True),
  (2, 42, 'A film that made me believe.', 4.0, '2020-06-02', True),
  (2, 19, 'I loved the cinematography.', 0.5, '2021-08-10', True),
  (2, 85, 'Ambitious in scope, though occasionally uneven.', 3.0, '2018-04-23', True),
  (2, 124, 'A film that made me appreciate life.', 5.0, '2021-06-06', True),
  (2, 32, 'A film that is a bold statement on society.', 4.5, '2018-06-20', True),
  (2, 30, 'A film that made me angry.', 3.5, '2020-07-22', True),
  (2, 61, 'A heartfelt story that resonates deeply.', 4.0, '2020-03-11', True),
  (2, 5, 'Overhyped in my opinion.', 4.5, '2023-06-13', False),
  (2, 91, 'A bold reimagining of the original material.', 1.0, '2019-07-09', False),
  (2, 79, 'A fun watch with friends.', 4.0, '2018-01-18', True),
  (2, 115, 'A film that is a visual and auditory delight.', 2.0, '2022-06-04', True),
  (2, 55, 'A film that is a feast for the senses.', 4.0, '2020-12-04', True),
  (2, 86, 'A film that made me hate.', 4.0, '2018-11-24', True),
  (2, 63, 'A film that feels both familiar and fresh.', 4.5, '2023-04-16', True),
  (2, 90, 'A film that is a feast for the senses.', 5.0, '2022-06-29', True),
  (2, 12, 'A film that is a rollercoaster of emotions.', 4.5, '2021-12-23', True),
  (2, 54, 'Could have been better.', 4.0, '2018-08-25', False),
  (2, 48, 'A film that is a masterclass in pacing.', 4.5, '2022-05-11', True),
  (2, 44, 'A film that is a feast for the senses.', 4.0, '2019-05-25', True),
  (2, 71, 'The acting was top notch.', 5.0, '2024-07-28', False),
  (2, 123, 'A film that made me understand.', 0.5, '2020-08-03', True),
  (2, 103, 'A film that challenges conventional narratives.', 4.0, '2022-03-29', True),
  (2, 8, 'I was disappointed.', 4.0, '2022-01-04', True),
  (2, 92, 'A disappointing sequel that lacks originality.', 4.5, '2025-02-20', False),
  (2, 95, 'A film that made me angry.', 4.5, '2023-03-31', True),
  (2, 97, 'A film that is both entertaining and thought provoking.', 5.0, '2024-10-19', True),
  (2, 58, 'A well-crafted thriller with unexpected twists.', 3.5, '2024-12-26', True),
  (2, 16, 'A film that made me dream.', 3.5, '2019-07-24', True),
  (2, 70, 'A film that captivates with its originality.', 4.5, '2023-08-06', True),
  (2, 57, 'A refreshing take on a classic story.', 4.0, '2022-01-15', True),
  (2, 7, 'A film that made me angry.', 3.5, '2022-04-17', False),
  (2, 106, 'A film that is a journey through time and space.', 3.5, '2024-06-02', True),
  (2, 60, 'A return to form for the director.', 5.0, '2024-01-24', True),
  (2, 3, 'Loved it, would watch again!', 0.5, '2023-09-30', True),
  (2, 119, 'A film that captivates with its originality.', 5.0, '2020-04-18', True),
  (2, 109, 'Meh, it was okay.', 3.0, '2020-03-28', True),
  (2, 62, 'A film that made me laugh.', 4.0, '2021-09-26', True),
  (2, 84, 'Technically masterful but emotionally distant.', 2.0, '2021-03-06', True),
  (2, 28, 'Fails to deliver on its intriguing premise.', 4.0, '2022-09-12', True),
  (2, 59, 'A film that made me feel.', 3.0, '2022-01-01', True),
  (2, 40, 'Ambitious in scope, though occasionally uneven.', 4.5, '2023-10-21', False),
  (2, 26, 'A film that is a blend of humor and drama.', 5.0, '2024-04-30', True),
  (2, 82, 'A film that made me hope.', 2.5, '2024-08-24', True),
  (2, 105, 'A visual feast that lacks emotional depth.', 3.5, '2019-11-09', True),
  (2, 110, 'A film that challenges conventional narratives.', 4.5, '2025-01-12', True),
  (2, 83, 'A film that made me cry.', 4.0, '2024-01-04', True),
  (2, 102, 'A film that leaves a lasting impression.', 4.5, '2022-09-12', False),
  (2, 1, 'I loved the cinematography.', 5.0, '2021-09-14', True),
  (2, 22, 'Overhyped in my opinion.', 5.0, '2024-04-09', True),
  (2, 75, 'A masterclass in storytelling and direction.', 5.0, '2022-07-22', False),
  (2, 20, 'A bit too long for my taste.', 0.5, '2022-02-11', True),
  (2, 73, 'A film that made me cry.', 4.0, '2020-08-07', True),
  (2, 49, 'A film that is a rollercoaster of emotions.', 3.5, '2020-12-11', True),
  (2, 113, 'A film that made me question.', 4.0, '2022-11-23', True),
  (2, 69, 'An absolute masterpiece!', 3.5, '2025-02-11', False),
  (2, 118, 'A well-crafted thriller with unexpected twists.', 3.5, '2022-03-14', True),
  (2, 11, 'One of my favorites!', 1.5, '2020-11-10', True),
  (2, 77, 'A film that made me question.', 0.5, '2018-07-17', True),
  (2, 37, 'Technically masterful but emotionally distant.', 4.5, '2023-05-18', True),
  (2, 107, 'Meh, it was okay.', 4.0, '2021-11-02', True),
  (2, 88, 'A film that is a poignant commentary on life.', 2.5, '2018-06-24', True),
  (2, 76, 'A film that is both entertaining and thought provoking.', 3.0, '2022-10-17', True),
  (2, 46, 'A film that feels both familiar and fresh.', 4.0, '2021-03-06', True),
  (2, 121, 'A heartfelt story that resonates deeply.', 1.0, '2019-12-19', True),
  (2, 52, 'Loved it, would watch again!', 2.5, '2021-02-08', True),
  (2, 47, 'A film that made me love.', 4.0, '2019-12-29', True),
  (2, 78, 'A film that is a bold statement on society.', 4.0, '2022-12-30', True),
  (2, 41, 'Loved it, would watch again!', 3.5, '2023-01-25', True),
  (2, 34, 'A refreshing take on a classic story.', 1.5, '2021-07-16', True),
  (2, 25, 'A film that demands your attention.', 4.5, '2019-09-24', True),
  (2, 17, 'I didnt get the hype.', 1.0, '2024-06-07', True),
  (2, 45, 'A classic in the making.', 5.0, '2021-04-22', True),
  (2, 33, 'Overhyped in my opinion.', 1.0, '2023-05-05', False),
  (2, 36, 'A disappointing sequel that lacks originality.', 2.0, '2020-10-15', True),
  (2, 67, 'A film that captivates with its originality.', 4.5, '2022-09-24', True),
  (2, 120, 'A cinematic experience that lingers long after.', 5.0, '2021-03-16', True),
  (2, 51, 'Fails to deliver on its intriguing premise.', 3.5, '2023-12-13', True),
  (3, 59, 'A film that excels in its character development.', 3.0, '2019-04-19', False),
  (3, 82, 'A film that made me laugh.', 5.0, '2021-11-15', True),
  (3, 56, 'One of my favorites!', 4.0, '2022-05-17', True),
  (3, 68, 'A fun watch with friends.', 1.5, '2021-07-02', True),
  (3, 35, 'A film that made me angry.', 0.5, '2022-07-18', True),
  (3, 32, 'A film that demands your attention.', 3.5, '2020-11-27', True),
  (3, 90, 'Overhyped in my opinion.', 4.0, '2022-12-10', True),
  (3, 72, 'One of my favorites!', 3.0, '2019-08-13', True),
  (3, 70, 'A film that made me cry.', 3.5, '2025-01-18', True),
  (3, 113, 'A film that is a masterclass in pacing.', 4.5, '2024-03-16', True),
  (3, 103, 'A film that is a journey through time and space.', 2.5, '2021-04-10', True),
  (3, 79, 'Could have been better.', 2.0, '2021-10-30', True),
  (3, 93, 'A film that made me feel.', 1.0, '2023-10-19', True),
  (3, 45, 'A film that made me think.', 4.0, '2024-11-04', True),
  (3, 95, 'A nuanced exploration of genre.', 5.0, '2018-10-08', True),
  (3, 80, 'A film that made me dream.', 3.5, '2018-10-07', False),
  (3, 1, 'Fails to deliver on its intriguing premise.', 3.5, '2018-01-02', True),
  (3, 69, 'A missed opportunity with a talented cast.', 5.0, '2024-12-04', True),
  (3, 21, 'A film that made me question.', 5.0, '2018-06-10', True),
  (3, 84, 'A bit slow, but worth it.', 1.0, '2019-04-03', True),
  (3, 60, 'A film that challenges conventional narratives.', 4.0, '2023-02-17', False),
  (3, 31, 'A film that made me believe.', 4.0, '2019-11-22', True),
  (3, 118, 'A film that is a masterclass in pacing.', 1.0, '2022-05-03', True),
  (3, 16, 'A film that made me think.', 4.5, '2023-04-05', True),
  (3, 115, 'A film that made me hate.', 4.5, '2021-03-16', True),
  (3, 122, 'A well-crafted thriller with unexpected twists.', 5.0, '2023-05-07', True),
  (3, 27, 'A film that is a blend of humor and drama.', 1.5, '2022-09-26', True),
  (3, 28, 'A film that made me angry.', 4.0, '2024-10-26', True),
  (3, 112, 'A film that made me angry.', 4.5, '2024-09-01', True),
  (3, 120, 'Overhyped in my opinion.', 4.5, '2022-05-25', False),
  (3, 11, 'An absolute masterpiece!', 4.0, '2018-11-03', True),
  (3, 105, 'A film that is a bold statement on society.', 5.0, '2019-10-31', True),
  (3, 74, 'A film that made me love.', 2.5, '2020-02-27', True),
  (3, 39, 'Totally underrated.', 4.0, '2020-12-09', False),
  (3, 47, 'The acting was top notch.', 4.0, '2019-05-18', True),
  (3, 12, 'An exhilarating blend of style and substance.', 5.0, '2020-10-02', True),
  (3, 77, 'A film that made me believe.', 4.0, '2022-09-23', True),
  (3, 110, 'The acting was top notch.', 4.5, '2018-10-26', True),
  (3, 124, 'A film that is a poignant commentary on life.', 3.0, '2020-06-21', True),
  (3, 50, 'A film that made me feel.', 5.0, '2018-09-02', True),
  (3, 4, 'Great cast and story!', 3.5, '2024-12-27', True),
  (3, 24, 'A missed opportunity with a talented cast.', 5.0, '2020-01-09', True),
  (3, 67, 'A classic in the making.', 4.5, '2023-11-16', True),
  (3, 96, 'A film that made me appreciate life.', 5.0, '2018-11-18', False),
  (3, 117, 'A film that is visually stunning but narratively weak.', 3.5, '2024-01-29', False),
  (3, 86, 'Overhyped in my opinion.', 3.5, '2022-02-23', True),
  (3, 101, 'A film that is a journey through time and space.', 3.5, '2019-10-19', True),
  (3, 97, 'A film that is a blend of humor and drama.', 4.5, '2021-03-08', True),
  (3, 20, 'Fails to deliver on its intriguing premise.', 3.0, '2019-08-23', True),
  (3, 34, 'I didnt get the hype.', 4.0, '2020-10-19', True),
  (3, 88, 'Understated performances elevate the film.', 5.0, '2022-06-08', True),
  (3, 33, 'An absolute masterpiece!', 2.0, '2018-07-26', True),
  (3, 116, 'A film that is visually stunning but narratively weak.', 4.0, '2019-12-10', False),
  (3, 81, 'A film that made me understand.', 4.5, '2020-09-14', True),
  (3, 3, 'Overhyped in my opinion.', 1.0, '2024-10-01', False),
  (3, 121, 'A film that made me feel.', 5.0, '2019-11-29', True),
  (3, 41, 'A film that made me angry.', 3.5, '2020-12-27', True),
  (3, 111, 'A beautiful story.', 5.0, '2022-11-01', False),
  (3, 119, 'A film that made me feel.', 1.5, '2018-07-21', True),
  (3, 18, 'A film that resonates with contemporary issues.', 4.5, '2018-04-02', True),
  (3, 36, 'An emotional rollercoaster.', 3.5, '2024-08-25', True),
  (3, 63, 'A film that is both entertaining and thought provoking.', 3.0, '2021-03-21', True),
  (3, 73, 'A film that is visually stunning but narratively weak.', 4.0, '2024-04-11', True),
  (3, 107, 'A film that made me appreciate life.', 0.5, '2018-03-14', True),
  (3, 14, 'A film that excels in its character development.', 4.0, '2021-11-23', True),
  (3, 6, 'An ambitious project that partially succeeds.', 4.0, '2021-12-23', False),
  (3, 8, 'A film that is a journey through time and space.', 3.5, '2018-08-19', True),
  (3, 91, 'A film that is a journey through time and space.', 4.0, '2022-04-24', True),
  (3, 29, 'A film that is visually stunning but narratively weak.', 4.5, '2019-10-21', True),
  (3, 108, 'Striking visuals but a predictable plot.', 1.5, '2024-12-06', False),
  (3, 26, 'A film that demands your attention.', 4.5, '2022-10-13', True),
  (3, 62, 'A return to form for the director.', 4.0, '2020-12-19', True),
  (3, 123, 'Loved it, would watch again!', 5.0, '2022-02-18', True),
  (3, 15, 'A film that pushes boundaries and expectations.', 5.0, '2018-12-14', True),
  (3, 54, 'I was disappointed.', 5.0, '2018-02-13', True),
  (3, 52, 'A film that is a rollercoaster of emotions.', 0.5, '2021-05-01', False),
  (3, 76, 'A film that challenges conventional narratives.', 3.5, '2025-03-24', True),
  (3, 48, 'I didnt get the hype.', 4.5, '2020-05-21', True),
  (3, 23, 'A film that is a poignant commentary on life.', 3.0, '2020-09-26', True),
  (3, 71, 'A nuanced exploration of genre.', 3.5, '2018-01-25', True),
  (3, 99, 'A cinematic experience that lingers long after.', 3.5, '2022-04-20', True),
  (3, 102, 'A film that made me think.', 5.0, '2023-01-17', True),
  (3, 19, 'I didnt get the hype.', 1.0, '2020-02-17', False),
  (4, 42, 'An ambitious project that partially succeeds.', 4.0, '2023-06-28', True),
  (4, 73, 'Understated performances elevate the film.', 3.5, '2019-08-15', True),
  (4, 94, 'A beautiful story.', 3.5, '2019-05-06', True),
  (4, 64, 'A film that made me cry.', 4.5, '2023-11-27', True),
  (4, 101, 'A return to form for the director.', 3.5, '2020-07-08', True),
  (4, 10, 'A beautiful story.', 1.5, '2019-01-21', True),
  (4, 52, 'A film that made me feel.', 1.0, '2022-04-23', True),
  (4, 29, 'Could have been better.', 4.0, '2021-06-21', False),
  (4, 14, 'A cinematic experience that lingers long after.', 2.0, '2021-01-01', True),
  (4, 25, 'Meh, it was okay.', 1.0, '2019-09-27', False),
  (4, 100, 'Not my cup of tea.', 5.0, '2024-07-29', True),
  (4, 79, 'Technically masterful but emotionally distant.', 2.5, '2020-12-29', True),
  (4, 90, 'A missed opportunity with a talented cast.', 2.0, '2019-11-20', True),
  (4, 8, 'A film that is both entertaining and thought provoking.', 4.0, '2020-01-11', False),
  (4, 109, 'A film that made me smile.', 5.0, '2018-09-06', True),
  (4, 17, 'A film that is a bold statement on society.', 4.5, '2022-10-20', True),
  (4, 59, 'A captivating performance by the lead actor.', 4.5, '2019-11-09', True),
  (4, 71, 'A film that made me happy.', 4.0, '2023-08-21', True),
  (4, 122, 'A bit slow, but worth it.', 3.5, '2018-10-02', True),
  (4, 75, 'Fails to deliver on its intriguing premise.', 4.5, '2023-10-20', True),
  (4, 114, 'A film that made me reflect.', 4.5, '2021-12-28', True),
  (4, 32, 'A film that made me reflect.', 4.0, '2021-05-21', True),
  (4, 83, 'A return to form for the director.', 5.0, '2023-08-30', True),
  (4, 35, 'A disappointing sequel that lacks originality.', 4.5, '2024-05-12', True),
  (4, 86, 'A film that is a feast for the senses.', 4.5, '2021-09-05', True),
  (4, 21, 'A film that is a poignant commentary on life.', 4.5, '2020-07-25', True),
  (4, 95, 'A heartfelt story that resonates deeply.', 4.0, '2018-05-24', True),
  (4, 27, 'Overhyped in my opinion.', 4.0, '2022-04-08', True),
  (4, 37, 'One of my favorites!', 5.0, '2021-05-13', False),
  (4, 2, 'A film that made me happy.', 2.0, '2021-02-01', False),
  (4, 23, 'A gripping narrative that keeps you on edge.', 4.0, '2019-12-09', False),
  (4, 117, 'A film that is a bold statement on society.', 4.0, '2019-06-08', True),
  (4, 5, 'A must see for everyone.', 3.5, '2022-11-09', False),
  (4, 72, 'A film that made me hate.', 4.5, '2023-05-30', False),
  (4, 38, 'A film that made me happy.', 3.5, '2019-05-21', False),
  (4, 6, 'A film that resonates with contemporary issues.', 2.5, '2022-11-14', True),
  (4, 66, 'Fails to deliver on its intriguing premise.', 3.5, '2021-11-21', True),
  (4, 104, 'A film that made me believe.', 0.5, '2021-01-26', True),
  (4, 84, 'A film that resonates with contemporary issues.', 4.5, '2018-10-23', False),
  (4, 74, 'The acting was top notch.', 3.5, '2025-04-12', True),
  (4, 89, 'A return to form for the director.', 4.5, '2022-09-01', True),
  (4, 11, 'A film that made me hope.', 1.0, '2021-08-22', True),
  (4, 54, 'A film that is a testament to the directors vision.', 4.5, '2020-10-16', False),
  (4, 55, 'A film that feels like a missed opportunity.', 4.0, '2024-11-24', True),
  (4, 1, 'A cinematic triumph that deserves accolades.', 4.5, '2024-06-07', True),
  (4, 7, 'Striking visuals but a predictable plot.', 4.5, '2025-01-19', True),
  (4, 68, 'A must see for everyone.', 0.5, '2018-04-08', True),
  (4, 96, 'Technically masterful but emotionally distant.', 3.5, '2023-08-25', True),
  (4, 69, 'A film that made me dream.', 5.0, '2019-05-13', True),
  (4, 88, 'A film that feels both familiar and fresh.', 3.5, '2021-09-03', True),
  (4, 43, 'A disappointing sequel that lacks originality.', 3.0, '2020-11-09', True),
  (4, 26, 'Ambitious in scope, though occasionally uneven.', 2.5, '2023-05-27', True),
  (4, 110, 'A missed opportunity with a talented cast.', 5.0, '2024-03-18', True),
  (4, 97, 'A return to form for the director.', 4.0, '2020-01-29', True),
  (4, 12, 'A masterclass in storytelling and direction.', 5.0, '2023-08-12', True),
  (4, 18, 'A gripping narrative that keeps you on edge.', 4.5, '2018-09-20', True),
  (4, 30, 'The acting was top notch.', 3.0, '2021-12-24', True),
  (4, 34, 'A cinematic experience that lingers long after.', 4.0, '2021-10-30', False),
  (4, 98, 'A film that made me understand.', 1.5, '2020-04-19', False),
  (4, 49, 'A film that made me question.', 4.0, '2019-09-26', True),
  (4, 50, 'Ambitious in scope, though occasionally uneven.', 4.0, '2024-01-19', True),
  (4, 3, 'Technically masterful but emotionally distant.', 3.5, '2023-09-02', True),
  (4, 61, 'A film that feels both familiar and fresh.', 4.0, '2021-11-02', True),
  (4, 123, 'A film that leaves a lasting impression.', 3.5, '2018-10-02', True),
  (4, 51, 'A film that made me smile.', 5.0, '2020-08-04', True),
  (4, 99, 'A film that is a feast for the senses.', 5.0, '2023-01-02', True),
  (4, 15, 'A film that challenges conventional narratives.', 1.0, '2020-03-04', True),
  (4, 4, 'A film that leaves a lasting impression.', 4.0, '2022-02-19', True),
  (4, 33, 'A masterclass in storytelling and direction.', 3.5, '2022-08-03', True),
  (4, 65, 'Totally underrated.', 3.5, '2023-02-22', True),
  (4, 107, 'An exhilarating blend of style and substance.', 3.0, '2020-02-20', True),
  (4, 16, 'A film that made me angry.', 3.0, '2022-10-19', True),
  (4, 116, 'I loved the cinematography.', 4.0, '2022-07-01', True),
  (4, 40, 'A disappointing sequel that lacks originality.', 4.0, '2020-11-21', True),
  (4, 41, 'A film that is both entertaining and thought provoking.', 0.5, '2023-02-16', True),
  (4, 62, 'A heartfelt story that resonates deeply.', 0.5, '2024-01-05', False),
  (4, 121, 'A film that made me reflect.', 4.5, '2022-04-01', True),
  (4, 57, 'A film that made me angry.', 4.5, '2022-03-21', False),
  (4, 78, 'A film that captivates with its originality.', 3.5, '2020-04-16', True),
  (4, 105, 'A film that feels like a missed opportunity.', 5.0, '2019-03-06', True),
  (4, 28, 'Challenging, provocative, and ultimately rewarding.', 4.5, '2018-11-05', True),
  (4, 22, 'Technically masterful but emotionally distant.', 2.0, '2024-03-12', True),
  (4, 36, 'A bit slow, but worth it.', 5.0, '2020-11-22', True),
  (4, 108, 'A must see for everyone.', 3.5, '2020-12-10', True),
  (4, 91, 'A masterclass in storytelling and direction.', 4.5, '2023-04-13', True),
  (4, 85, 'A film that captivates with its originality.', 5.0, '2020-11-27', True),
  (4, 112, 'An emotional rollercoaster.', 3.5, '2020-05-28', True),
  (4, 120, 'A well-crafted thriller with unexpected twists.', 3.0, '2023-12-27', True),
  (4, 113, 'A masterclass in storytelling and direction.', 4.5, '2018-08-05', True),
  (4, 80, 'Surprisingly good!', 2.0, '2019-04-12', True),
  (4, 87, 'A classic in the making.', 3.5, '2018-02-28', False),
  (4, 60, 'A film that is a testament to the directors vision.', 1.5, '2019-07-31', False),
  (4, 67, 'A classic in the making.', 4.5, '2022-12-15', True),
  (4, 58, 'A classic in the making.', 4.0, '2023-09-07', True),
  (4, 118, 'A fun watch with friends.', 3.5, '2023-06-29', True),
  (4, 9, 'An ambitious project that partially succeeds.', 2.5, '2018-08-09', True),
  (4, 92, 'Striking visuals but a predictable plot.', 2.5, '2020-08-24', True),
  (4, 46, 'A bold reimagining of the original material.', 4.5, '2019-12-13', True),
  (4, 81, 'A gripping narrative that keeps you on edge.', 5.0, '2019-03-28', True),
  (4, 39, 'The acting was top notch.', 5.0, '2023-01-25', True),
  (5, 95, 'A film that is a masterclass in pacing.', 3.5, '2024-09-02', True),
  (5, 61, 'A film that is a poignant commentary on life.', 3.0, '2021-07-15', True),
  (5, 25, 'A film that made me feel.', 4.0, '2023-08-24', True),
  (5, 64, 'A film that made me appreciate life.', 1.5, '2022-07-29', True),
  (5, 74, 'A bit too long for my taste.', 4.5, '2024-04-15', True),
  (5, 48, 'A film that resonates with contemporary issues.', 5.0, '2020-02-08', True),
  (5, 103, 'A bit slow, but worth it.', 5.0, '2024-09-15', False),
  (5, 107, 'I loved the cinematography.', 5.0, '2023-02-24', False),
  (5, 34, 'A classic in the making.', 4.0, '2025-03-16', True),
  (5, 38, 'A film that made me hate.', 0.5, '2022-02-18', True),
  (5, 75, 'I loved the cinematography.', 4.0, '2022-01-05', True),
  (5, 108, 'Striking visuals but a predictable plot.', 3.0, '2024-01-02', True),
  (5, 49, 'Could have been better.', 4.5, '2024-06-17', True),
  (5, 120, 'A classic in the making.', 3.5, '2019-12-13', True),
  (5, 669, 'A film that made me hate.', 0.5, '2022-02-18', True),
  (5, 129, 'I loved the cinematography.', 4.0, '2022-01-05', True),
  (5, 27, 'Striking visuals but a predictable plot.', 3.0, '2024-01-02', True),
  (5, 298, 'Could have been better.', 4.5, '2024-06-17', True),
  (5, 267, 'A classic in the making.', 3.5, '2019-12-13', True),
  (5, 245, 'A film that made me hate.', 0.5, '2022-02-18', True),
  (5, 159, 'I loved the cinematography.', 4.0, '2022-01-05', True),
  (5, 119, 'Striking visuals but a predictable plot.', 3.0, '2024-01-02', True),
  (5, 580, 'Could have been better.', 4.5, '2024-06-17', True),
  (5, 101, 'A classic in the making.', 3.5, '2019-12-13', True),
  (5, 628, 'A film that made me hate.', 0.5, '2022-02-18', True),
  (5, 455, 'I loved the cinematography.', 4.0, '2022-01-05', True),
  (5, 36, 'Striking visuals but a predictable plot.', 3.0, '2024-01-02', True),
  (5, 33, 'Could have been better.', 4.5, '2024-06-17', True),
  (5, 113, 'A classic in the making.', 3.5, '2019-12-13', True),
  (5, 42, 'A missed opportunity with a talented cast.', 4.0, '2023-09-18', True),
  (5, 10, 'A film that leaves a lasting impression.', 5.0, '2021-02-23', False),
  (5, 114, 'A film that made me believe.', 5.0, '2022-06-09', True),
  (5, 12, 'A missed opportunity with a talented cast.', 3.5, '2023-09-11', True),
  (5, 92, 'Not my cup of tea.', 5.0, '2024-08-12', False),
  (5, 55, 'A film that pushes boundaries and expectations.', 5.0, '2021-12-05', True),
  (5, 53, 'A missed opportunity with a talented cast.', 0.5, '2022-12-30', True),
  (5, 93, 'An ambitious project that partially succeeds.', 3.5, '2023-02-13', True),
  (5, 65, 'A film that made me love.', 4.0, '2024-11-19', True),
  (5, 35, 'A film that made me believe.', 5.0, '2020-09-08', False),
  (5, 66, 'A heartfelt story that resonates deeply.', 2.0, '2021-04-16', True),
  (5, 56, 'An absolute masterpiece!', 3.5, '2025-03-03', True),
  (5, 6, 'An absolute masterpiece!', 4.5, '2025-02-24', True),
  (5, 118, 'Surprisingly good!', 3.5, '2022-01-07', True),
  (5, 261, 'A film that demands your attention.', 1.0, '2023-01-03', True),
  (5, 50, 'A fun watch with friends.', 3.5, '2020-09-16', False),
  (5, 62, 'Could have been better.', 2.5, '2023-07-15', True),
  (5, 84, 'A film that made me cry.', 4.0, '2022-05-07', True),
  (5, 102, 'A film that is a bold statement on society.', 4.0, '2018-09-24', True),
  (5, 94, 'Not my cup of tea.', 4.5, '2020-04-15', False),
  (5, 110, 'Challenging, provocative, and ultimately rewarding.', 4.0, '2023-02-03', True),
  (5, 58, 'A gripping narrative that keeps you on edge.', 3.5, '2024-03-18', False),
  (5, 77, 'A film that is a blend of humor and drama.', 3.5, '2018-08-29', True),
  (5, 7, 'A film that made me reflect.', 3.0, '2023-04-18', True),
  (5, 111, 'A captivating performance by the lead actor.', 4.0, '2021-11-10', True),
  (5, 88, 'An absolute masterpiece!', 2.5, '2023-06-01', True),
  (5, 18, 'An emotional rollercoaster.', 2.0, '2018-01-19', True),
  (5, 122, 'An emotional rollercoaster.', 2.5, '2022-05-14', True),
  (5, 112, 'Fails to deliver on its intriguing premise.', 2.5, '2024-08-07', True),
  (5, 47, 'Challenging, provocative, and ultimately rewarding.', 2.5, '2023-09-14', True),
  (5, 9, 'Surprisingly good!', 2.0, '2022-05-13', True),
  (5, 294, 'A film that made me smile.', 2.5, '2018-05-19', False),
  (5, 46, 'A bit too long for my taste.', 2.5, '2022-05-21', False),
  (5, 59, 'I would not recommend it.', 2.5, '2020-03-11', True),
  (5, 60, 'A film that is a feast for the senses.', 2.0, '2023-06-27', True),
  (5, 16, 'A film that is a visual and auditory delight.', 2.5, '2018-10-12', True),
  (5, 28, 'A film that made me angry.', 2.5, '2019-05-08', True),
  (5, 8, 'A film that made me feel.', 2.0, '2020-01-11', False),
  (5, 105, 'A cinematic experience that lingers long after.', 2.0, '2021-07-06', False),
  (5, 584, 'A film that made me angry.', 2.5, '2022-10-07', False),
  (5, 115, 'A missed opportunity with a talented cast.', 2.5, '2021-06-13', True),
  (5, 15, 'I didnt get the hype.', 2.0, '2025-03-09', True),
  (5, 26, 'A film that made me reflect.', 2.5, '2021-03-29', True),
  (5, 23, 'A poignant exploration of human relationships.', 2.0, '2023-05-19', True),
  (5, 68, 'A film that excels in its character development.', 2.5, '2020-04-22', False),
  (5, 78, 'A film that demands your attention.', 2.5, '2023-11-06', True),
  (5, 30, 'Surprisingly good!', 1.0, '2021-05-28', False),
  (5, 17, 'A film that made me think.', 1.0, '2018-05-05', True),
  (5, 91, 'Totally underrated.', 2.5, '2023-12-24', True),
  (5, 87, 'Loved it, would watch again!', 2.5, '2020-12-24', True),
  (5, 5, 'I was disappointed.', 2.5, '2023-09-25', False),
  (5, 45, 'A film that is a blend of humor and drama.', 2.0, '2022-11-25', False),
  (5, 81, 'An ambitious project that partially succeeds.', 5.0, '2024-09-14', True),
  (5, 70, 'A film that made me think.', 3.0, '2018-02-09', True),
  (5, 11, 'A return to form for the director.', 3.0, '2019-01-22', True),
  (5, 125, 'A film that made me think.', 3.0, '2023-01-02', True),
  (5, 13, 'A film that is a rollercoaster of emotions.', 3.0, '2020-05-18', False),
  (5, 106, 'A film that demands your attention.', 2.5, '2023-04-03', True),
  (5, 71, 'Loved it, would watch again!', 2.5, '2025-01-20', True),
  (5, 109, 'A film that feels both familiar and fresh.', 3.0, '2020-08-29', False),
  (5, 44, 'Fails to deliver on its intriguing premise.', 1.0, '2020-07-23', True),
  (5, 123, 'A film that made me think.', 0.5, '2020-08-28', True),
  (5, 100, 'A film that leaves a lasting impression.', 2.0, '2025-04-15', True),
  (5, 96, 'A return to form for the director.', 2.0, '2024-08-15', True),
  (5, 4, 'A film that made me feel.', 2.5, '2023-01-25', True),
  (5, 19, 'A film that excels in its character development.', 2.0, '2022-07-27', True),
  (5, 80, 'A film that made me smile.', 1.0, '2022-03-09', False),
  (5, 90, 'A film that feels both familiar and fresh.', 2.5, '2024-01-06', True),
  (5, 51, 'A captivating performance by the lead actor.', 2.0, '2025-03-09', True),
  (5, 296, 'A film that resonates with contemporary issues.', 2.0, '2018-09-12', True),
  (5, 79, 'Striking visuals but a predictable plot.', 3.0, '2019-08-12', True),
  (5, 29, 'A film that made me hate.', 1.5, '2018-01-15', False),
  (5, 99, 'A film that demands your attention.', 2.5, '2022-12-17', True),
  (5, 83, 'I would not recommend it.', 2.0, '2018-04-14', True),
  (5, 76, 'Could have been better.', 2.5, '2018-08-01', True),
  (5, 72, 'A film that made me angry.', 2.0, '2022-02-16', False),
  (5, 22, 'A film that made me reflect.', 2.5, '2022-05-20', True),
  (5, 40, 'A film that captivates with its originality.', 2.5, '2022-02-10', True),
  (5, 665, 'A gripping narrative that keeps you on edge.', 2.5, '2023-12-15', True),
  (5, 52, 'A film that made me angry.', 2.0, '2020-02-08', False),
  (5, 89, 'Striking visuals but a predictable plot.', 3.0, '2020-09-22', True),
  (5, 31, 'A well-crafted thriller with unexpected twists.', 2.0, '2025-02-27', True),
  (5, 43, 'A film that pushes boundaries and expectations.', 3.0, '2018-06-02', False),
  (5, 32, 'Totally underrated.', 4.5, '2022-11-16', True),
  (5, 20, 'A film that is a testament to the directors vision.', 3.0, '2018-08-10', True),
  (5, 104, 'A film that made me smile.', 2.0, '2021-01-31', True),
  (5, 54, 'A film that feels like a missed opportunity.', 0.5, '2019-03-13', False),
  (5, 21, 'I didnt get the hype.', 5.0, '2020-03-20', True),
  (5, 82, 'Could have been better.', 4.5, '2018-08-21', False),
  (5, 69, 'A cinematic experience that lingers long after.', 1.5, '2020-02-16', False),
  (5, 544, 'A heartfelt story that resonates deeply.', 4.5, '2022-12-03', True),
  (5, 2, 'A film that made me believe.', 3.5, '2018-02-11', True),
  (5, 41, 'A film that pushes boundaries and expectations.', 1.5, '2024-10-18', True),
  (5, 116, 'A film that is a blend of humor and drama.', 1.5, '2024-08-30', True),
  (5, 98, 'A heartfelt story that resonates deeply.', 3.5, '2021-06-28', True),
  (5, 57, 'A film that made me appreciate life.', 5.0, '2021-07-27', True),
  (5, 86, 'A captivating performance by the lead actor.', 4.5, '2023-06-16', True),
  (5, 24, 'Striking visuals but a predictable plot.', 4.5, '2020-11-09', True),
  (5, 124, 'A film that made me hate.', 5.0, '2020-07-24', True),
  (5, 97, 'A film that resonates with contemporary issues.', 1.0, '2022-06-20', True),
  (5, 14, 'A film that struggles to find its footing.', 3.5, '2019-07-28', True),
  (6, 41, 'Overhyped in my opinion.', 2.0, '2024-06-08', True),
  (6, 88, 'A film that made me love.', 4.5, '2025-04-11', True),
  (6, 51, 'A film that pushes boundaries and expectations.', 5.0, '2024-12-04', True),
  (6, 62, 'A film that made me understand.', 0.5, '2020-11-08', True),
  (6, 16, 'Technically masterful but emotionally distant.', 2.5, '2022-03-11', True),
  (6, 7, 'A bold reimagining of the original material.', 4.5, '2023-11-17', True),
  (6, 38, 'A film that is a blend of humor and drama.', 4.0, '2024-07-04', True),
  (7, 54, 'A film that is visually stunning but narratively weak.', 5.0, '2018-08-29', True),
  (7, 75, 'A film that is a rollercoaster of emotions.', 4.5, '2018-09-10', False),
  (7, 76, 'A film that is a bold statement on society.', 5.0, '2019-09-19', True),
  (7, 58, 'A nuanced exploration of genre.', 2.5, '2023-06-19', True),
  (8, 105, 'A film that struggles to find its footing.', 4.0, '2025-01-16', True),
  (8, 61, 'A bit slow, but worth it.', 4.0, '2022-10-16', True),
  (8, 22, 'A heartfelt story that resonates deeply.', 5.0, '2022-02-07', True),
  (8, 84, 'A refreshing take on a classic story.', 1.0, '2020-02-23', True),
  (8, 43, 'A beautiful story.', 3.5, '2021-08-20', True),
  (8, 45, 'A cinematic experience that lingers long after.', 3.5, '2020-03-27', False),
  (8, 122, 'A film that made me angry.', 5.0, '2021-05-03', True),
  (8, 56, 'A film that made me dream.', 3.5, '2019-04-07', True),
  (8, 114, 'A film that is a feast for the senses.', 5.0, '2022-10-23', True),
  (8, 107, 'A film that is a blend of humor and drama.', 4.5, '2018-03-03', True),
  (9, 94, 'An exhilarating blend of style and substance.', 4.0, '2021-05-27', True),
  (9, 46, 'A film that is visually stunning but narratively weak.', 4.5, '2018-03-16', True),
  (9, 45, 'A captivating performance by the lead actor.', 3.0, '2018-11-10', False),
  (9, 80, 'A bold reimagining of the original material.', 3.5, '2022-01-02', True),
  (9, 95, 'A captivating performance by the lead actor.', 4.0, '2023-11-25', True),
  (9, 93, 'The acting was top notch.', 4.0, '2018-05-13', True),
  (9, 4, 'The acting was top notch.', 1.5, '2021-05-30', True),
  (9, 74, 'Understated performances elevate the film.', 3.5, '2023-02-23', False),
  (9, 19, 'A well-crafted thriller with unexpected twists.', 3.5, '2019-09-25', True),
  (9, 42, 'A fun watch with friends.', 4.5, '2023-04-13', False),
  (9, 121, 'A film that is both entertaining and thought provoking.', 1.0, '2019-11-01', True),
  (9, 107, 'A gripping narrative that keeps you on edge.', 4.5, '2023-10-08', True),
  (9, 116, 'A poignant exploration of human relationships.', 3.5, '2022-09-07', True),
  (9, 114, 'A film that is a bold statement on society.', 4.0, '2023-11-01', True),
  (9, 118, 'An exhilarating blend of style and substance.', 5.0, '2021-04-11', True),
  (9, 64, 'A film that resonates with contemporary issues.', 1.5, '2021-11-13', True),
  (9, 13, 'A film that made me smile.', 4.0, '2019-06-09', True),
  (9, 113, 'A film that captivates with its originality.', 4.0, '2022-09-08', True),
  (9, 31, 'I didnt get the hype.', 4.5, '2019-10-12', False),
  (9, 104, 'A film that made me angry.', 4.5, '2021-12-02', True),
  (9, 65, 'I would not recommend it.', 4.5, '2023-02-13', True),
  (9, 10, 'I was disappointed.', 5.0, '2022-03-03', True),
  (9, 75, 'A film that is a blend of humor and drama.', 4.0, '2023-06-24', True),
  (9, 108, 'Surprisingly good!', 3.0, '2019-11-17', True),
  (9, 54, 'A heartfelt story that resonates deeply.', 5.0, '2018-08-06', True),
  (9, 7, 'A film that is a poignant commentary on life.', 5.0, '2023-10-27', False),
  (9, 105, 'Totally underrated.', 3.5, '2022-10-25', True),
  (10, 51, 'Not my cup of tea.', 5.0, '2021-04-29', True),
  (10, 116, 'Totally underrated.', 3.5, '2021-02-28', True),
  (10, 56, 'A bold reimagining of the original material.', 4.0, '2025-01-24', True),
  (10, 119, 'A film that feels both familiar and fresh.', 4.5, '2019-12-26', True),
  (10, 66, 'I didnt get the hype.', 3.5, '2022-02-25', True),
  (10, 16, 'A film that made me hate.', 4.0, '2024-11-12', True),
  (10, 89, 'I loved the cinematography.', 4.0, '2021-10-28', True),
  (10, 32, 'A film that is a visual and auditory delight.', 0.5, '2019-03-25', True),
  (10, 21, 'Totally underrated.', 4.0, '2020-06-09', True),
  (10, 105, 'A captivating performance by the lead actor.', 4.5, '2019-08-07', True),
  (10, 121, 'An absolute masterpiece!', 3.0, '2022-04-22', False),
  (10, 18, 'Understated performances elevate the film.', 4.0, '2024-03-12', True),
  (10, 82, 'A film that demands your attention.', 1.0, '2020-05-08', False),
  (10, 59, 'A film that made me angry.', 2.0, '2022-02-06', True),
  (10, 53, 'A film that struggles to find its footing.', 4.0, '2021-01-30', True),
  (10, 26, 'An emotional rollercoaster.', 0.5, '2021-07-23', True),
  (10, 62, 'Totally underrated.', 3.5, '2018-05-27', False),
  (10, 57, 'A refreshing take on a classic story.', 4.5, '2023-02-11', True),
  (10, 74, 'A cinematic experience that lingers long after.', 4.5, '2020-06-21', True),
  (10, 46, 'A film that is a bold statement on society.', 2.0, '2025-03-31', True),
  (10, 100, 'A film that made me appreciate life.', 0.5, '2021-10-14', True),
  (10, 97, 'A bit too long for my taste.', 4.5, '2022-03-11', True),
  (10, 20, 'An emotional rollercoaster.', 2.0, '2021-06-12', True),
  (10, 125, 'A film that made me think.', 4.5, '2024-02-11', True),
  (10, 33, 'A film that made me happy.', 4.5, '2022-07-12', True),
  (10, 31, 'Loved it, would watch again!', 1.0, '2022-12-24', True),
  (10, 93, 'I didnt get the hype.', 3.5, '2020-08-24', True),
  (10, 69, 'A bold reimagining of the original material.', 4.0, '2019-03-03', True),
  (10, 27, 'An emotional rollercoaster.', 4.0, '2020-09-09', False),
  (10, 24, 'A captivating performance by the lead actor.', 3.5, '2021-11-28', True),
  (10, 110, 'A film that made me hope.', 4.0, '2024-09-03', False),
  (10, 68, 'A well-crafted thriller with unexpected twists.', 4.0, '2023-09-20', False),
  (10, 117, 'A film that made me appreciate life.', 4.0, '2023-07-27', True),
  (10, 29, 'An ambitious project that partially succeeds.', 4.5, '2022-12-29', True),
  (10, 38, 'Fails to deliver on its intriguing premise.', 5.0, '2024-04-05', True),
  (10, 12, 'A film that made me happy.', 5.0, '2021-12-16', True),
  (10, 85, 'An absolute masterpiece!', 3.0, '2019-11-15', True),
  (10, 14, 'A film that captivates with its originality.', 4.5, '2022-03-05', True),
  (10, 77, 'A film that made me understand.', 3.5, '2018-05-31', True),
  (10, 84, 'A classic in the making.', 3.5, '2018-12-06', True),
  (10, 91, 'A film that is a feast for the senses.', 4.5, '2023-07-09', True),
  (10, 25, 'Not my cup of tea.', 4.5, '2020-05-18', False),
  (10, 43, 'I was disappointed.', 4.0, '2019-03-08', True),
  (10, 113, 'A film that made me angry.', 4.0, '2021-07-27', True),
  (10, 41, 'Understated performances elevate the film.', 5.0, '2022-05-17', True),
  (10, 65, 'A film that captivates with its originality.', 4.5, '2020-11-11', True),
  (10, 5, 'Technically masterful but emotionally distant.', 2.0, '2023-05-31', True),
  (10, 94, 'An absolute masterpiece!', 3.5, '2018-09-09', False),
  (10, 118, 'A film that is a journey through time and space.', 4.5, '2020-05-12', True),
  (10, 106, 'A return to form for the director.', 2.0, '2024-03-06', True),
  (10, 45, 'A film that made me question.', 2.5, '2023-05-31', True),
  (10, 87, 'A film that resonates with contemporary issues.', 3.0, '2023-05-02', True),
  (10, 48, 'A film that made me laugh.', 2.5, '2021-10-01', True),
  (10, 58, 'A film that is a journey through time and space.', 4.5, '2024-03-21', False),
  (10, 42, 'The acting was top notch.', 5.0, '2018-02-28', True),
  (10, 78, 'Surprisingly good!', 4.5, '2018-04-25', True),
  (10, 96, 'A film that made me love.', 4.0, '2022-02-27', True),
  (10, 9, 'A return to form for the director.', 5.0, '2022-05-05', True),
  (10, 10, 'A film that made me reflect.', 1.0, '2019-11-30', False),
  (10, 61, 'An absolute masterpiece!', 4.5, '2024-09-06', True),
  (10, 115, 'Understated performances elevate the film.', 4.0, '2018-06-27', True),
  (10, 122, 'A film that is both entertaining and thought provoking.', 1.5, '2021-12-21', True),
  (10, 6, 'A film that made me question.', 4.5, '2023-12-06', True),
  (10, 101, 'An ambitious project that partially succeeds.', 1.5, '2021-07-22', True),
  (10, 15, 'I loved the cinematography.', 4.0, '2024-05-20', True),
  (10, 103, 'A film that is a bold statement on society.', 0.5, '2019-09-15', False),
  (10, 30, 'A film that made me question.', 1.0, '2023-02-13', True),
  (10, 37, 'A film that made me understand.', 4.0, '2023-11-21', True),
  (10, 1, 'A film that excels in its character development.', 4.5, '2019-09-10', True),
  (10, 111, 'A cinematic experience that lingers long after.', 1.0, '2021-11-06', True),
  (10, 83, 'A film that made me love.', 5.0, '2024-09-26', True),
  (10, 49, 'An emotional rollercoaster.', 0.5, '2023-09-03', True),
  (10, 70, 'Striking visuals but a predictable plot.', 4.0, '2025-04-17', True),
  (10, 35, 'A cinematic triumph that deserves accolades.', 4.0, '2022-08-01', False),
  (10, 99, 'Ambitious in scope, though occasionally uneven.', 5.0, '2022-05-03', False),
  (10, 72, 'A fun watch with friends.', 4.0, '2019-07-11', False),
  (11, 40, 'Striking visuals but a predictable plot.', 1.5, '2020-06-07', False),
  (11, 38, 'A film that feels both familiar and fresh.', 0.5, '2021-10-10', True),
  (11, 56, 'A gripping narrative that keeps you on edge.', 1.5, '2021-10-07', True),
  (11, 31, 'A film that is a visual and auditory delight.', 4.0, '2019-07-19', True),
  (11, 89, 'A must see for everyone.', 2.0, '2024-06-09', True),
  (11, 45, 'A film that is a feast for the senses.', 5.0, '2019-01-09', True),
  (11, 113, 'A nuanced exploration of genre.', 5.0, '2021-05-14', True),
  (11, 83, 'A bit slow, but worth it.', 4.5, '2018-10-03', True),
  (11, 37, 'A film that made me reflect.', 4.0, '2024-12-08', True),
  (11, 22, 'A poignant exploration of human relationships.', 4.5, '2022-09-08', True),
  (11, 118, 'A film that is a testament to the directors vision.', 3.5, '2018-05-05', True),
  (11, 28, 'A refreshing take on a classic story.', 1.0, '2022-10-10', False),
  (11, 59, 'A film that pushes boundaries and expectations.', 2.0, '2021-04-26', False),
  (11, 54, 'A captivating performance by the lead actor.', 5.0, '2019-02-11', True),
  (11, 91, 'A film that leaves a lasting impression.', 4.0, '2022-04-21', True),
  (11, 95, 'An absolute masterpiece!', 3.5, '2023-06-12', False),
  (11, 117, 'A must see for everyone.', 5.0, '2024-05-23', False),
  (11, 67, 'A visual feast that lacks emotional depth.', 5.0, '2021-02-13', True),
  (11, 78, 'A film that made me appreciate life.', 4.5, '2023-10-30', False),
  (11, 90, 'A film that is a blend of humor and drama.', 4.0, '2020-03-21', True),
  (11, 55, 'A film that is a visual and auditory delight.', 4.5, '2020-11-22', True),
  (11, 50, 'A film that made me cry.', 4.0, '2022-01-13', True),
  (11, 27, 'A missed opportunity with a talented cast.', 4.0, '2021-09-10', True),
  (11, 51, 'A film that is both entertaining and thought provoking.', 4.0, '2021-08-02', False),
  (11, 9, 'A return to form for the director.', 3.5, '2024-04-25', True),
  (11, 33, 'A film that made me understand.', 5.0, '2020-04-15', True),
  (11, 16, 'A well-crafted thriller with unexpected twists.', 2.0, '2020-10-31', True),
  (11, 4, 'Totally underrated.', 2.5, '2023-05-08', False),
  (11, 39, 'A film that is a visual and auditory delight.', 4.5, '2018-10-24', True),
  (39, 116, 'A missed opportunity with a talented cast.', 5.0, '2018-11-30', True),
  (39, 19, 'A film that is a journey through time and space.', 3.5, '2023-03-18', True),
  (39, 105, 'Meh, it was okay.', 1.0, '2022-06-19', False),
  (39, 28, 'I would not recommend it.', 3.5, '2022-12-15', True),
  (39, 56, 'A bit slow, but worth it.', 4.0, '2022-11-26', True),
  (39, 96, 'Ambitious in scope, though occasionally uneven.', 4.0, '2018-01-02', True),
  (39, 65, 'A film that is a feast for the senses.', 1.0, '2021-05-18', True),
  (39, 2, 'A film that is both entertaining and thought provoking.', 4.0, '2023-07-16', False),
  (40, 33, 'A film that made me believe.', 3.5, '2022-02-09', True),
  (40, 112, 'A bit slow, but worth it.', 1.5, '2020-03-03', False),
  (40, 102, 'A film that leaves a lasting impression.', 3.5, '2022-04-01', True),
  (40, 94, 'I was disappointed.', 5.0, '2021-01-05', True),
  (40, 88, 'Ambitious in scope, though occasionally uneven.', 4.5, '2022-09-04', True),
  (40, 5, 'A film that is a blend of humor and drama.', 5.0, '2020-03-30', True),
  (40, 121, 'I loved the cinematography.', 2.5, '2018-04-15', True),
  (40, 59, 'An ambitious project that partially succeeds.', 4.0, '2023-09-21', True),
  (40, 25, 'An exhilarating blend of style and substance.', 4.0, '2023-05-30', True),
  (40, 51, 'Challenging, provocative, and ultimately rewarding.', 3.0, '2023-09-23', True),
  (40, 99, 'A film that is a journey through time and space.', 5.0, '2024-06-27', True),
  (40, 80, 'A film that made me angry.', 2.0, '2019-03-25', False),
  (40, 26, 'One of my favorites!', 1.0, '2021-06-21', True),
  (40, 115, 'A film that made me happy.', 3.5, '2024-09-11', True),
  (40, 74, 'A film that made me laugh.', 3.0, '2020-05-05', True),
  (40, 103, 'A film that is a journey through time and space.', 5.0, '2018-06-30', True),
  (40, 65, 'A film that demands your attention.', 4.0, '2020-04-22', True),
  (40, 27, 'Great cast and story!', 4.5, '2024-05-14', True),
  (40, 39, 'A fun watch with friends.', 4.5, '2023-05-20', False),
  (40, 69, 'A heartfelt story that resonates deeply.', 2.0, '2019-04-05', False),
  (40, 13, 'A film that made me love.', 5.0, '2024-07-05', False),
  (40, 114, 'A must see for everyone.', 3.5, '2023-02-02', False),
  (40, 109, 'A film that is a poignant commentary on life.', 3.0, '2022-02-02', True),
  (40, 31, 'A poignant exploration of human relationships.', 5.0, '2019-05-25', False),
  (40, 93, 'A film that struggles to find its footing.', 3.5, '2024-06-01', True),
  (40, 32, 'A film that is a testament to the directors vision.', 3.0, '2022-06-05', True),
  (40, 2, 'Overhyped in my opinion.', 3.5, '2018-06-12', False),
  (40, 118, 'A gripping narrative that keeps you on edge.', 5.0, '2021-11-23', True),
  (40, 91, 'A gripping narrative that keeps you on edge.', 0.5, '2018-08-27', True),
  (40, 89, 'Ambitious in scope, though occasionally uneven.', 3.0, '2022-12-18', True),
  (40, 107, 'A film that made me think.', 5.0, '2021-06-01', True),
  (41, 111, 'Loved it, would watch again!', 4.0, '2025-03-02', True),
  (41, 66, 'A film that made me understand.', 1.0, '2020-08-05', True),
  (41, 118, 'Surprisingly good!', 1.5, '2020-09-17', True),
  (41, 69, 'A film that is a poignant commentary on life.', 3.5, '2022-03-25', True),
  (41, 67, 'I would not recommend it.', 2.5, '2018-11-05', True),
  (41, 42, 'A beautiful story.', 4.0, '2018-03-12', False),
  (41, 16, 'A film that excels in its character development.', 2.0, '2018-08-08', False),
  (41, 93, 'Striking visuals but a predictable plot.', 0.5, '2018-07-07', True),
  (41, 121, 'Understated performances elevate the film.', 4.0, '2019-09-30', True),
  (41, 56, 'An absolute masterpiece!', 4.5, '2022-07-27', False),
  (41, 87, 'A film that made me appreciate life.', 3.5, '2020-12-26', True),
  (41, 110, 'Understated performances elevate the film.', 5.0, '2019-09-26', False),
  (41, 53, 'A film that made me smile.', 4.5, '2020-01-05', True),
  (41, 105, 'A bit slow, but worth it.', 5.0, '2018-03-22', True),
  (41, 123, 'I loved the cinematography.', 3.5, '2019-11-29', True),
  (41, 22, 'A nuanced exploration of genre.', 5.0, '2021-05-08', True),
  (41, 29, 'A film that excels in its character development.', 4.0, '2022-01-23', True),
  (41, 98, 'A film that made me angry.', 4.0, '2020-02-18', False),
  (41, 89, 'A film that made me dream.', 4.0, '2024-03-05', False),
  (41, 84, 'A must see for everyone.', 3.5, '2022-01-16', False),
  (41, 7, 'An absolute masterpiece!', 5.0, '2023-11-09', True),
  (41, 8, 'A film that made me smile.', 3.5, '2019-03-29', True),
  (41, 62, 'I was disappointed.', 0.5, '2023-08-14', True),
  (41, 21, 'A beautiful story.', 2.5, '2021-09-26', True),
  (41, 95, 'Not my cup of tea.', 3.5, '2019-09-14', True),
  (41, 122, 'A film that feels both familiar and fresh.', 4.5, '2024-12-04', True),
  (41, 124, 'A film that made me laugh.', 5.0, '2022-01-12', False),
  (41, 104, 'A bit slow, but worth it.', 2.0, '2019-08-31', True),
  (41, 50, 'A poignant exploration of human relationships.', 5.0, '2018-11-05', True),
  (41, 88, 'Overhyped in my opinion.', 0.5, '2021-07-06', True),
  (41, 6, 'A film that made me angry.', 3.0, '2023-07-10', False),
  (41, 76, 'A cinematic triumph that deserves accolades.', 5.0, '2024-01-26', True),
  (41, 115, 'Understated performances elevate the film.', 3.5, '2022-12-04', True),
  (41, 82, 'A film that made me love.', 4.5, '2019-02-10', True),
  (41, 77, 'The acting was top notch.', 4.0, '2023-08-21', True),
  (41, 68, 'A film that resonates with contemporary issues.', 3.5, '2022-05-16', True),
  (41, 35, 'The acting was top notch.', 0.5, '2022-07-06', True),
  (41, 86, 'A gripping narrative that keeps you on edge.', 4.5, '2021-08-10', True),
  (41, 54, 'A film that made me think.', 1.0, '2023-06-26', True),
  (41, 47, 'A film that is a journey through time and space.', 3.0, '2019-09-30', True),
  (41, 43, 'Overhyped in my opinion.', 1.5, '2019-07-13', True),
  (41, 58, 'Understated performances elevate the film.', 1.0, '2021-05-30', True),
  (41, 1, 'A missed opportunity with a talented cast.', 2.0, '2022-11-26', False),
  (41, 120, 'A film that is a testament to the directors vision.', 2.0, '2024-05-29', False),
  (41, 72, 'A film that is a blend of humor and drama.', 2.0, '2018-03-30', True),
  (41, 28, 'A film that is a masterclass in pacing.', 1.0, '2018-01-02', True),
  (41, 60, 'A film that is a rollercoaster of emotions.', 3.0, '2018-06-04', True),
  (41, 30, 'A visual feast that lacks emotional depth.', 0.5, '2022-11-28', True),
  (41, 34, 'A film that feels like a missed opportunity.', 4.0, '2024-03-18', True),
  (41, 113, 'A film that is a journey through time and space.', 1.0, '2019-06-16', True),
  (41, 12, 'A poignant exploration of human relationships.', 4.5, '2018-10-15', True),
  (41, 36, 'A film that is visually stunning but narratively weak.', 4.0, '2024-11-26', False),
  (41, 70, 'I didnt get the hype.', 4.0, '2021-06-26', True),
  (41, 106, 'I didnt get the hype.', 4.5, '2023-03-23', True),
  (41, 23, 'An exhilarating blend of style and substance.', 4.0, '2018-01-30', False),
  (41, 25, 'A film that resonates with contemporary issues.', 3.0, '2023-11-12', True),
  (41, 41, 'A film that made me smile.', 2.0, '2023-04-29', True),
  (41, 63, 'A film that resonates with contemporary issues.', 3.5, '2018-06-16', True),
  (41, 20, 'A bit too long for my taste.', 3.5, '2020-04-05', True),
  (41, 38, 'A film that made me love.', 4.5, '2023-07-11', True),
  (41, 19, 'A film that challenges conventional narratives.', 4.5, '2022-03-11', True),
  (41, 57, 'A heartfelt story that resonates deeply.', 3.5, '2020-11-17', False),
  (41, 52, 'A film that made me love.', 4.5, '2020-01-10', False),
  (41, 108, 'A film that made me reflect.', 5.0, '2020-01-06', True),
  (41, 99, 'Technically masterful but emotionally distant.', 4.5, '2020-12-10', True),
  (41, 101, 'A poignant exploration of human relationships.', 4.0, '2022-02-18', True),
  (41, 40, 'A gripping narrative that keeps you on edge.', 1.0, '2020-07-22', True),
  (41, 37, 'Challenging, provocative, and ultimately rewarding.', 3.5, '2020-07-13', True),
  (41, 14, 'Great cast and story!', 0.5, '2022-01-15', True),
  (41, 112, 'A film that made me angry.', 5.0, '2020-04-07', True),
  (41, 17, 'A film that made me happy.', 5.0, '2018-07-16', True),
  (41, 65, 'A film that is a rollercoaster of emotions.', 3.5, '2020-06-15', True),
  (41, 11, 'A poignant exploration of human relationships.', 4.0, '2018-07-12', False),
  (41, 81, 'A bold reimagining of the original material.', 4.5, '2025-01-30', False),
  (41, 51, 'I didnt get the hype.', 2.0, '2023-04-08', True),
  (42, 101, 'A film that demands your attention.', 3.5, '2025-01-02', True),
  (42, 120, 'A film that is a testament to the directors vision.', 4.5, '2020-12-02', True),
  (42, 57, 'A film that made me think.', 4.5, '2024-03-18', True),
  (42, 55, 'A film that made me smile.', 3.5, '2023-06-06', True),
  (42, 11, 'A heartfelt story that resonates deeply.', 1.0, '2024-04-19', True),
  (42, 2, 'Technically masterful but emotionally distant.', 5.0, '2020-10-13', True),
  (42, 76, 'A film that made me think.', 3.0, '2023-05-17', True),
  (42, 94, 'A film that made me believe.', 4.5, '2018-05-16', True),
  (42, 33, 'A film that demands your attention.', 1.5, '2018-09-21', True),
  (42, 23, 'A poignant exploration of human relationships.', 1.0, '2022-04-18', True),
  (43, 25, 'A film that made me angry.', 4.5, '2018-08-12', False),
  (43, 8, 'A film that made me hope.', 4.0, '2018-05-09', True),
  (43, 109, 'Meh, it was okay.', 2.5, '2019-02-07', True),
  (43, 112, 'A film that is a rollercoaster of emotions.', 4.0, '2018-08-31', True),
  (43, 26, 'A film that made me hate.', 5.0, '2025-02-23', False),
  (43, 76, 'A bold reimagining of the original material.', 5.0, '2024-02-02', False),
  (43, 43, 'Technically masterful but emotionally distant.', 2.0, '2020-01-07', False),
  (43, 22, 'One of my favorites!', 2.5, '2024-06-02', True),
  (43, 30, 'A film that is a poignant commentary on life.', 3.5, '2019-11-03', True),
  (43, 32, 'A film that made me reflect.', 3.5, '2020-07-26', True),
  (43, 78, 'A film that made me understand.', 2.5, '2020-08-29', False),
  (43, 16, 'A film that is a masterclass in pacing.', 1.0, '2024-10-13', True),
  (43, 120, 'A film that is a blend of humor and drama.', 3.5, '2025-01-29', False),
  (43, 122, 'A film that made me dream.', 4.5, '2018-07-23', True),
  (43, 84, 'A film that is a rollercoaster of emotions.', 4.0, '2020-02-15', True),
  (43, 73, 'A film that made me hate.', 1.5, '2024-01-10', False),
  (43, 88, 'A nuanced exploration of genre.', 3.5, '2024-10-19', True),
  (43, 46, 'A classic in the making.', 4.5, '2021-08-20', True),
  (43, 42, 'I loved the cinematography.', 5.0, '2022-01-12', True),
  (43, 13, 'A film that resonates with contemporary issues.', 5.0, '2023-08-19', False),
  (43, 6, 'A beautiful story.', 4.0, '2020-02-01', True),
  (43, 71, 'A film that made me cry.', 3.5, '2022-04-05', True),
  (44, 33, 'A cinematic experience that lingers long after.', 4.0, '2022-07-28', True),
  (44, 72, 'Understated performances elevate the film.', 5.0, '2021-01-06', True),
  (44, 86, 'The acting was top notch.', 4.0, '2024-12-07', False),
  (44, 6, 'A film that made me angry.', 3.5, '2022-08-28', False),
  (44, 17, 'A bold reimagining of the original material.', 3.5, '2024-04-14', True),
  (44, 24, 'Totally underrated.', 3.5, '2025-01-29', True),
  (44, 19, 'A film that made me happy.', 4.0, '2020-01-06', True),
  (44, 57, 'A visual feast that lacks emotional depth.', 4.0, '2018-10-21', True),
  (44, 104, 'A film that made me hate.', 5.0, '2020-02-04', True),
  (44, 75, 'A film that excels in its character development.', 5.0, '2020-01-09', True),
  (44, 51, 'I didnt get the hype.', 4.5, '2024-06-24', True),
  (44, 31, 'Totally underrated.', 5.0, '2024-01-07', True),
  (44, 73, 'A film that resonates with contemporary issues.', 3.5, '2024-09-22', True),
  (44, 42, 'A refreshing take on a classic story.', 4.5, '2019-06-01', True),
  (44, 115, 'A film that made me think.', 5.0, '2018-05-14', True),
  (44, 47, 'I loved the cinematography.', 3.5, '2023-02-17', True),
  (44, 61, 'A film that is a feast for the senses.', 4.0, '2024-12-24', True),
  (44, 79, 'A film that made me appreciate life.', 4.0, '2025-03-09', True),
  (44, 125, 'A bit too long for my taste.', 5.0, '2024-08-04', True),
  (44, 106, 'A film that feels both familiar and fresh.', 5.0, '2022-07-05', True),
  (44, 34, 'Fails to deliver on its intriguing premise.', 3.5, '2020-09-01', False),
  (44, 109, 'A film that made me laugh.', 3.5, '2020-11-26', False),
  (44, 77, 'A disappointing sequel that lacks originality.', 4.5, '2018-07-04', False),
  (44, 16, 'A film that made me reflect.', 4.0, '2024-01-16', True),
  (44, 71, 'A missed opportunity with a talented cast.', 4.0, '2022-01-06', True),
  (44, 76, 'A film that made me question.', 4.5, '2023-02-13', True),
  (44, 3, 'A cinematic triumph that deserves accolades.', 4.5, '2021-02-09', False),
  (44, 1, 'A film that resonates with contemporary issues.', 4.5, '2023-11-06', True),
  (44, 90, 'A film that made me dream.', 5.0, '2021-12-13', True),
  (44, 100, 'A film that struggles to find its footing.', 5.0, '2024-05-08', False),
  (44, 95, 'A fun watch with friends.', 4.0, '2019-03-09', True),
  (44, 48, 'A film that is a poignant commentary on life.', 4.0, '2024-04-04', True),
  (44, 78, 'An exhilarating blend of style and substance.', 4.5, '2019-01-04', True),
  (44, 55, 'An ambitious project that partially succeeds.', 4.0, '2019-09-15', True),
  (44, 107, 'An absolute masterpiece!', 3.0, '2020-11-19', True),
  (44, 80, 'A cinematic triumph that deserves accolades.', 3.5, '2024-04-29', True),
  (44, 22, 'A film that made me angry.', 4.5, '2023-12-25', False),
  (44, 110, 'A film that made me angry.', 5.0, '2023-01-14', True),
  (44, 64, 'A film that is a journey through time and space.', 4.5, '2024-03-09', True),
  (44, 99, 'A film that is both entertaining and thought provoking.', 3.5, '2024-11-27', True),
  (44, 117, 'An emotional rollercoaster.', 4.5, '2023-04-05', True),
  (44, 8, 'A poignant exploration of human relationships.', 4.0, '2020-02-02', True),
  (44, 29, 'I was disappointed.', 4.5, '2024-08-16', True),
  (44, 5, 'A film that is a poignant commentary on life.', 4.0, '2019-02-23', True),
  (44, 30, 'A bold reimagining of the original material.', 4.0, '2019-06-22', True),
  (44, 43, 'Meh, it was okay.', 4.5, '2024-05-18', True),
  (44, 91, 'A film that made me cry.', 3.5, '2020-07-11', True),
  (44, 101, 'Totally underrated.', 3.5, '2022-03-19', False),
  (44, 60, 'A film that made me angry.', 3.5, '2022-06-15', True),
  (44, 49, 'A visual feast that lacks emotional depth.', 4.5, '2021-03-30', False),
  (44, 85, 'A bit slow, but worth it.', 4.5, '2021-10-10', True),
  (44, 15, 'A missed opportunity with a talented cast.', 4.5, '2024-02-11', True),
  (44, 59, 'A film that is a rollercoaster of emotions.', 4.5, '2024-04-22', True),
  (44, 94, 'A bit slow, but worth it.', 3.5, '2022-06-07', True),
  (44, 103, 'A captivating performance by the lead actor.', 4.0, '2020-10-07', True),
  (44, 11, 'An exhilarating blend of style and substance.', 5.0, '2022-05-21', True),
  (44, 9, 'A film that pushes boundaries and expectations.', 4.5, '2021-03-12', True),
  (44, 20, 'Technically masterful but emotionally distant.', 3.5, '2025-02-26', True),
  (44, 2, 'A film that made me love.', 5.0, '2025-01-02', True),
  (44, 81, 'An exhilarating blend of style and substance.', 4.5, '2023-07-14', True),
  (44, 92, 'A film that is a poignant commentary on life.', 5.0, '2021-11-29', True),
  (44, 63, 'One of my favorites!', 4.5, '2018-10-24', True),
  (44, 122, 'Great cast and story!', 5.0, '2023-06-03', True),
  (44, 58, 'A film that made me love.', 3.5, '2022-05-03', True),
  (44, 116, 'Challenging, provocative, and ultimately rewarding.', 4.0, '2022-08-24', True),
  (44, 45, 'A film that made me smile.', 5.0, '2018-10-15', False),
  (44, 52, 'One of my favorites!', 3.5, '2018-02-10', True),
  (44, 54, 'A film that struggles to find its footing.', 4.5, '2020-01-11', True),
  (44, 23, 'A film that resonates with contemporary issues.', 3.5, '2018-09-29', True),
  (44, 83, 'Understated performances elevate the film.', 5.0, '2019-08-15', False),
  (44, 118, 'A film that resonates with contemporary issues.', 5.0, '2021-02-17', True),
  (44, 70, 'An emotional rollercoaster.', 5.0, '2023-04-18', True),
  (44, 12, 'A film that excels in its character development.', 5.0, '2024-06-13', True),
  (44, 40, 'Could have been better.', 4.0, '2025-04-25', True),
  (44, 32, 'A film that made me cry.', 4.0, '2021-12-15', True),
  (44, 97, 'Loved it, would watch again!', 3.5, '2019-02-25', True),
  (44, 36, 'Overhyped in my opinion.', 3.5, '2019-09-22', True),
  (44, 10, 'A film that made me question.', 3.5, '2024-01-07', True),
  (44, 84, 'A film that resonates with contemporary issues.', 4.5, '2024-05-10', True),
  (44, 305, 'A cinematic experience that lingers long after.', 4.0, '2022-07-28', True),
  (44, 540, 'Understated performances elevate the film.', 5.0, '2021-01-06', True),
  (44, 365, 'The acting was top notch.', 4.0, '2024-12-07', False),
  (44, 25, 'A film that made me angry.', 3.5, '2022-08-28', False),
  (44, 244, 'A bold reimagining of the original material.', 3.5, '2024-04-14', True),
  (44, 516, 'Totally underrated.', 3.5, '2025-01-29', True),
  (44, 432, 'A film that made me happy.', 4.0, '2020-01-06', True),
  (44, 368, 'A visual feast that lacks emotional depth.', 4.0, '2018-10-21', True),
  (44, 240, 'A film that made me hate.', 5.0, '2020-02-04', True),
  (44, 303, 'A film that excels in its character development.', 5.0, '2020-01-09', True),
  (44, 431, 'I didnt get the hype.', 4.5, '2024-06-24', True),
  (44, 185, 'Totally underrated.', 5.0, '2024-01-07', True),
  (44, 175, 'A film that resonates with contemporary issues.', 3.5, '2024-09-22', True),
  (44, 480, 'A refreshing take on a classic story.', 4.5, '2019-06-01', True),
  (44, 181, 'A film that made me think.', 5.0, '2018-05-14', True),
  (44, 459, 'I loved the cinematography.', 3.5, '2023-02-17', True),
  (44, 444, 'A film that is a feast for the senses.', 4.0, '2024-12-24', True),
  (44, 358, 'A film that made me appreciate life.', 4.0, '2025-03-09', True),
  (44, 124, 'A bit too long for my taste.', 5.0, '2024-08-04', True),
  (44, 569, 'A film that feels both familiar and fresh.', 5.0, '2022-07-05', True),
  (44, 649, 'Fails to deliver on its intriguing premise.', 3.5, '2020-09-01', False),
  (44, 212, 'A film that made me laugh.', 3.5, '2020-11-26', False),
  (44, 485, 'A disappointing sequel that lacks originality.', 4.5, '2018-07-04', False),
  (44, 162, 'A film that made me reflect.', 4.0, '2024-01-16', True),
  (44, 669, 'A missed opportunity with a talented cast.', 4.0, '2022-01-06', True),
  (44, 394, 'A film that made me question.', 4.5, '2023-02-13', True),
  (44, 469, 'A cinematic triumph that deserves accolades.', 4.5, '2021-02-09', False),
  (44, 285, 'A film that resonates with contemporary issues.', 4.5, '2023-11-06', True),
  (44, 153, 'A film that made me dream.', 5.0, '2021-12-13', True),
  (44, 128, 'A film that struggles to find its footing.', 5.0, '2024-05-08', False),
  (44, 327, 'A fun watch with friends.', 4.0, '2019-03-09', True),
  (44, 395, 'A film that is a poignant commentary on life.', 4.0, '2024-04-04', True),
  (44, 166, 'An exhilarating blend of style and substance.', 4.5, '2019-01-04', True),
  (44, 334, 'An ambitious project that partially succeeds.', 4.0, '2019-09-15', True),
  (44, 192, 'An absolute masterpiece!', 3.0, '2020-11-19', True),
  (44, 499, 'A cinematic triumph that deserves accolades.', 3.5, '2024-04-29', True),
  (44, 385, 'A film that made me angry.', 4.5, '2023-12-25', False),
  (44, 579, 'A film that made me angry.', 5.0, '2023-01-14', True),
  (44, 483, 'A film that is a journey through time and space.', 4.5, '2024-03-09', True),
  (44, 259, 'A film that is both entertaining and thought provoking.', 3.5, '2024-11-27', True),
  (44, 492, 'An emotional rollercoaster.', 4.5, '2023-04-05', True),
  (44, 473, 'A poignant exploration of human relationships.', 4.0, '2020-02-02', True),
  (44, 311, 'I was disappointed.', 4.5, '2024-08-16', True),
  (44, 376, 'A film that is a poignant commentary on life.', 4.0, '2019-02-23', True),
  (44, 157, 'A bold reimagining of the original material.', 4.0, '2019-06-22', True),
  (44, 270, 'Meh, it was okay.', 4.5, '2024-05-18', True),
  (44, 352, 'A film that made me cry.', 3.5, '2020-07-11', True),
  (44, 262, 'Totally underrated.', 3.5, '2022-03-19', False),
  (44, 599, 'A film that made me angry.', 3.5, '2022-06-15', True),
  (44, 510, 'A visual feast that lacks emotional depth.', 4.5, '2021-03-30', False),
  (44, 384, 'A bit slow, but worth it.', 4.5, '2021-10-10', True),
  (44, 325, 'A missed opportunity with a talented cast.', 4.5, '2024-02-11', True),
  (44, 448, 'A film that is a rollercoaster of emotions.', 4.5, '2024-04-22', True),
  (44, 140, 'A bit slow, but worth it.', 3.5, '2022-06-07', True),
  (44, 339, 'A captivating performance by the lead actor.', 4.0, '2020-10-07', True),
  (44, 98, 'An exhilarating blend of style and substance.', 5.0, '2022-05-21', True),
  (44, 441, 'A film that pushes boundaries and expectations.', 4.5, '2021-03-12', True),
  (44, 542, 'Technically masterful but emotionally distant.', 3.5, '2025-02-26', True),
  (44, 388, 'A film that made me love.', 5.0, '2025-01-02', True),
  (44, 152, 'An exhilarating blend of style and substance.', 4.5, '2023-07-14', True),
  (44, 320, 'A film that is a poignant commentary on life.', 5.0, '2021-11-29', True),
  (44, 445, 'One of my favorites!', 4.5, '2018-10-24', True),
  (44, 322, 'Great cast and story!', 5.0, '2023-06-03', True),
  (44, 653, 'A film that made me love.', 3.5, '2022-05-03', True),
  (44, 543, 'Challenging, provocative, and ultimately rewarding.', 4.0, '2022-08-24', True),
  (44, 611, 'A film that made me smile.', 5.0, '2018-10-15', False),
  (44, 242, 'One of my favorites!', 3.5, '2018-02-10', True),
  (44, 390, 'A film that struggles to find its footing.', 4.5, '2020-01-11', True),
  (44, 237, 'A film that resonates with contemporary issues.', 3.5, '2018-09-29', True),
  (44, 367, 'Understated performances elevate the film.', 5.0, '2019-08-15', False),
  (44, 391, 'A film that resonates with contemporary issues.', 5.0, '2021-02-17', True),
  (44, 584, 'An emotional rollercoaster.', 5.0, '2023-04-18', True),
  (44, 552, 'A film that excels in its character development.', 5.0, '2024-06-13', True),
  (44, 509, 'Could have been better.', 4.0, '2025-04-25', True),
  (44, 335, 'A film that made me cry.', 4.0, '2021-12-15', True),
  (44, 236, 'Loved it, would watch again!', 3.5, '2019-02-25', True),
  (44, 660, 'Overhyped in my opinion.', 3.5, '2019-09-22', True),
  (44, 186, 'A film that made me question.', 3.5, '2024-01-07', True),
  (44, 132, 'A film that resonates with contemporary issues.', 4.5, '2024-05-10', True),
  (44, 208, 'A cinematic experience that lingers long after.', 4.0, '2022-07-28', True),
  (44, 169, 'Understated performances elevate the film.', 5.0, '2021-01-06', True),
  (44, 458, 'The acting was top notch.', 4.0, '2024-12-07', False),
  (44, 173, 'A film that made me angry.', 3.5, '2022-08-28', False),
  (44, 559, 'A bold reimagining of the original material.', 3.5, '2024-04-14', True),
  (44, 494, 'Totally underrated.', 3.5, '2025-01-29', True),
  (44, 332, 'A film that made me happy.', 4.0, '2020-01-06', True),
  (44, 440, 'A visual feast that lacks emotional depth.', 4.0, '2018-10-21', True),
  (44, 102, 'A film that made me hate.', 5.0, '2020-02-04', True),
  (44, 309, 'A film that excels in its character development.', 5.0, '2020-01-09', True),
  (44, 307, 'I didnt get the hype.', 4.5, '2024-06-24', True),
  (44, 447, 'Totally underrated.', 5.0, '2024-01-07', True),
  (44, 364, 'A film that resonates with contemporary issues.', 3.5, '2024-09-22', True),
  (44, 407, 'A refreshing take on a classic story.', 4.5, '2019-06-01', True),
  (44, 229, 'A film that made me think.', 5.0, '2018-05-14', True),
  (44, 422, 'I loved the cinematography.', 3.5, '2023-02-17', True),
  (44, 610, 'A film that is a feast for the senses.', 4.0, '2024-12-24', True),
  (44, 656, 'A film that made me appreciate life.', 4.0, '2025-03-09', True),
  (44, 21, 'A bit too long for my taste.', 5.0, '2024-08-04', True),
  (44, 507, 'A film that feels both familiar and fresh.', 5.0, '2022-07-05', True),
  (44, 532, 'Fails to deliver on its intriguing premise.', 3.5, '2020-09-01', False),
  (44, 146, 'A film that made me laugh.', 3.5, '2020-11-26', False),
  (44, 512, 'A disappointing sequel that lacks originality.', 4.5, '2018-07-04', False),
  (44, 630, 'A film that made me reflect.', 4.0, '2024-01-16', True),
  (44, 415, 'A missed opportunity with a talented cast.', 4.0, '2022-01-06', True),
  (44, 555, 'A film that made me question.', 4.5, '2023-02-13', True),
  (44, 245, 'A cinematic triumph that deserves accolades.', 4.5, '2021-02-09', False),
  (44, 567, 'A film that resonates with contemporary issues.', 4.5, '2023-11-06', True),
  (44, 487, 'A film that made me dream.', 5.0, '2021-12-13', True),
  (44, 288, 'A film that struggles to find its footing.', 5.0, '2024-05-08', False),
  (44, 145, 'A fun watch with friends.', 4.0, '2019-03-09', True),
  (44, 263, 'A film that is a poignant commentary on life.', 4.0, '2024-04-04', True),
  (44, 353, 'An exhilarating blend of style and substance.', 4.5, '2019-01-04', True),
  (44, 178, 'An ambitious project that partially succeeds.', 4.0, '2019-09-15', True),
  (44, 370, 'An absolute masterpiece!', 3.0, '2020-11-19', True),
  (44, 7, 'A cinematic triumph that deserves accolades.', 3.5, '2024-04-29', True),
  (44, 548, 'A film that made me angry.', 4.5, '2023-12-25', False),
  (44, 639, 'A film that made me angry.', 5.0, '2023-01-14', True),
  (44, 547, 'A film that is a journey through time and space.', 4.5, '2024-03-09', True),
  (44, 247, 'A film that is both entertaining and thought provoking.', 3.5, '2024-11-27', True),
  (44, 405, 'An emotional rollercoaster.', 4.5, '2023-04-05', True),
  (44, 578, 'A poignant exploration of human relationships.', 4.0, '2020-02-02', True),
  (44, 195, 'I was disappointed.', 4.5, '2024-08-16', True),
  (44, 411, 'A film that is a poignant commentary on life.', 4.0, '2019-02-23', True),
  (44, 670, 'A bold reimagining of the original material.', 4.0, '2019-06-22', True),
  (44, 143, 'Meh, it was okay.', 4.5, '2024-05-18', True),
  (44, 644, 'A film that made me cry.', 3.5, '2020-07-11', True),
  (44, 493, 'Totally underrated.', 3.5, '2022-03-19', False),
  (44, 272, 'A film that made me angry.', 3.5, '2022-06-15', True),
  (44, 629, 'A visual feast that lacks emotional depth.', 4.5, '2021-03-30', False),
  (44, 504, 'A bit slow, but worth it.', 4.5, '2021-10-10', True),
  (44, 414, 'A missed opportunity with a talented cast.', 4.5, '2024-02-11', True),
  (44, 482, 'A film that is a rollercoaster of emotions.', 4.5, '2024-04-22', True),
  (44, 207, 'A bit slow, but worth it.', 3.5, '2022-06-07', True),
  (44, 179, 'A captivating performance by the lead actor.', 4.0, '2020-10-07', True),
  (44, 323, 'An exhilarating blend of style and substance.', 5.0, '2022-05-21', True),
  (44, 592, 'A film that pushes boundaries and expectations.', 4.5, '2021-03-12', True),
  (44, 187, 'Technically masterful but emotionally distant.', 3.5, '2025-02-26', True),
  (44, 442, 'A film that made me love.', 5.0, '2025-01-02', True),
  (44, 604, 'An exhilarating blend of style and substance.', 4.5, '2023-07-14', True),
  (44, 435, 'A film that is a poignant commentary on life.', 5.0, '2021-11-29', True),
  (44, 4, 'One of my favorites!', 4.5, '2018-10-24', True),
  (44, 488, 'Great cast and story!', 5.0, '2023-06-03', True),
  (44, 292, 'A film that made me love.', 3.5, '2022-05-03', True),
  (44, 410, 'Challenging, provocative, and ultimately rewarding.', 4.0, '2022-08-24', True),
  (44, 39, 'A film that made me smile.', 5.0, '2018-10-15', False),
  (44, 151, 'One of my favorites!', 3.5, '2018-02-10', True),
  (44, 321, 'A film that struggles to find its footing.', 4.5, '2020-01-11', True),
  (44, 646, 'A film that resonates with contemporary issues.', 3.5, '2018-09-29', True),
  (44, 632, 'Understated performances elevate the film.', 5.0, '2019-08-15', False),
  (44, 284, 'A film that resonates with contemporary issues.', 5.0, '2021-02-17', True),
  (44, 239, 'An emotional rollercoaster.', 5.0, '2023-04-18', True),
  (44, 108, 'A film that excels in its character development.', 5.0, '2024-06-13', True),
  (44, 246, 'Could have been better.', 4.0, '2025-04-25', True),
  (44, 476, 'A film that made me cry.', 4.0, '2021-12-15', True),
  (44, 130, 'Loved it, would watch again!', 3.5, '2019-02-25', True),
  (44, 135, 'Overhyped in my opinion.', 3.5, '2019-09-22', True),
  (44, 594, 'A film that made me question.', 3.5, '2024-01-07', True),
  (44, 421, 'A film that resonates with contemporary issues.', 4.5, '2024-05-10', True),
  (44, 650, 'A cinematic experience that lingers long after.', 4.0, '2022-07-28', True),
  (44, 121, 'Understated performances elevate the film.', 5.0, '2021-01-06', True),
  (44, 616, 'The acting was top notch.', 4.0, '2024-12-07', False),
  (44, 460, 'A film that made me angry.', 3.5, '2022-08-28', False),
  (44, 621, 'A bold reimagining of the original material.', 3.5, '2024-04-14', True),
  (44, 168, 'Totally underrated.', 3.5, '2025-01-29', True),
  (44, 171, 'A film that made me happy.', 4.0, '2020-01-06', True),
  (44, 554, 'A visual feast that lacks emotional depth.', 4.0, '2018-10-21', True),
  (44, 419, 'A film that made me hate.', 5.0, '2020-02-04', True),
  (44, 475, 'A film that excels in its character development.', 5.0, '2020-01-09', True),
  (44, 201, 'I didnt get the hype.', 4.5, '2024-06-24', True),
  (44, 269, 'Totally underrated.', 5.0, '2024-01-07', True),
  (44, 464, 'A film that resonates with contemporary issues.', 3.5, '2024-09-22', True),
  (44, 525, 'A refreshing take on a classic story.', 4.5, '2019-06-01', True),
  (44, 381, 'A film that made me think.', 5.0, '2018-05-14', True),
  (44, 230, 'I loved the cinematography.', 3.5, '2023-02-17', True),
  (44, 477, 'A film that is a feast for the senses.', 4.0, '2024-12-24', True),
  (44, 628, 'A film that made me appreciate life.', 4.0, '2025-03-09', True),
  (44, 613, 'A bit too long for my taste.', 5.0, '2024-08-04', True),
  (44, 587, 'A film that feels both familiar and fresh.', 5.0, '2022-07-05', True),
  (44, 223, 'Fails to deliver on its intriguing premise.', 3.5, '2020-09-01', False),
  (44, 605, 'A film that made me laugh.', 3.5, '2020-11-26', False),
  (44, 302, 'A disappointing sequel that lacks originality.', 4.5, '2018-07-04', False),
  (44, 371, 'A film that made me reflect.', 4.0, '2024-01-16', True),
  (44, 577, 'A missed opportunity with a talented cast.', 4.0, '2022-01-06', True),
  (44, 564, 'A film that made me question.', 4.5, '2023-02-13', True),
  (44, 350, 'A cinematic triumph that deserves accolades.', 4.5, '2021-02-09', False),
  (44, 402, 'A film that resonates with contemporary issues.', 4.5, '2023-11-06', True),
  (44, 466, 'A film that made me dream.', 5.0, '2021-12-13', True),
  (44, 416, 'A film that struggles to find its footing.', 5.0, '2024-05-08', False),
  (44, 164, 'A fun watch with friends.', 4.0, '2019-03-09', True),
  (44, 261, 'A film that is a poignant commentary on life.', 4.0, '2024-04-04', True),
  (44, 249, 'An exhilarating blend of style and substance.', 4.5, '2019-01-04', True),
  (44, 114, 'An ambitious project that partially succeeds.', 4.0, '2019-09-15', True),
  (44, 333, 'An absolute masterpiece!', 3.0, '2020-11-19', True),
  (44, 44, 'A cinematic triumph that deserves accolades.', 3.5, '2024-04-29', True),
  (44, 534, 'A film that made me angry.', 4.5, '2023-12-25', False),
  (44, 513, 'A film that made me angry.', 5.0, '2023-01-14', True),
  (44, 254, 'A film that is a journey through time and space.', 4.5, '2024-03-09', True),
  (44, 537, 'A film that is both entertaining and thought provoking.', 3.5, '2024-11-27', True),
  (44, 248, 'An emotional rollercoaster.', 4.5, '2023-04-05', True),
  (44, 26, 'A poignant exploration of human relationships.', 4.0, '2020-02-02', True),
  (44, 131, 'I was disappointed.', 4.5, '2024-08-16', True),
  (44, 633, 'A film that is a poignant commentary on life.', 4.0, '2019-02-23', True),
  (44, 575, 'A bold reimagining of the original material.', 4.0, '2019-06-22', True),
  (44, 119, 'Meh, it was okay.', 4.5, '2024-05-18', True),
  (44, 260, 'A film that made me cry.', 3.5, '2020-07-11', True),
  (44, 129, 'Totally underrated.', 3.5, '2022-03-19', False),
  (44, 67, 'A film that made me angry.', 3.5, '2022-06-15', True),
  (44, 342, 'A visual feast that lacks emotional depth.', 4.5, '2021-03-30', False),
  (44, 137, 'A bit slow, but worth it.', 4.5, '2021-10-10', True),
  (44, 497, 'A missed opportunity with a talented cast.', 4.5, '2024-02-11', True),
  (44, 274, 'A film that is a rollercoaster of emotions.', 4.5, '2024-04-22', True),
  (44, 300, 'A bit slow, but worth it.', 3.5, '2022-06-07', True),
  (44, 618, 'A captivating performance by the lead actor.', 4.0, '2020-10-07', True),
  (44, 471, 'An exhilarating blend of style and substance.', 5.0, '2022-05-21', True),
  (44, 253, 'A film that pushes boundaries and expectations.', 4.5, '2021-03-12', True),
  (44, 523, 'Technically masterful but emotionally distant.', 3.5, '2025-02-26', True),
  (44, 191, 'A film that made me love.', 5.0, '2025-01-02', True),
  (44, 665, 'An exhilarating blend of style and substance.', 4.5, '2023-07-14', True),
  (44, 550, 'A film that is a poignant commentary on life.', 5.0, '2021-11-29', True),
  (44, 557, 'One of my favorites!', 4.5, '2018-10-24', True),
  (44, 465, 'Great cast and story!', 5.0, '2023-06-03', True),
  (44, 280, 'A film that made me love.', 3.5, '2022-05-03', True),
  (44, 468, 'Challenging, provocative, and ultimately rewarding.', 4.0, '2022-08-24', True),
  (44, 412, 'A film that made me smile.', 5.0, '2018-10-15', False),
  (44, 231, 'One of my favorites!', 3.5, '2018-02-10', True),
  (44, 158, 'A film that struggles to find its footing.', 4.5, '2020-01-11', True),
  (44, 160, 'A film that resonates with contemporary issues.', 3.5, '2018-09-29', True),
  (44, 631, 'Understated performances elevate the film.', 5.0, '2019-08-15', False),
  (44, 437, 'A film that resonates with contemporary issues.', 5.0, '2021-02-17', True),
  (44, 374, 'An emotional rollercoaster.', 5.0, '2023-04-18', True),
  (44, 433, 'A film that excels in its character development.', 5.0, '2024-06-13', True),
  (44, 425, 'Could have been better.', 4.0, '2025-04-25', True),
  (44, 481, 'A film that made me cry.', 4.0, '2021-12-15', True),
  (44, 112, 'Loved it, would watch again!', 3.5, '2019-02-25', True),
  (44, 652, 'Overhyped in my opinion.', 3.5, '2019-09-22', True),
  (44, 637, 'A film that made me question.', 3.5, '2024-01-07', True),
  (44, 627, 'A film that resonates with contemporary issues.', 4.5, '2024-05-10', True),
  (44, 165, 'A cinematic experience that lingers long after.', 4.0, '2022-07-28', True),
  (44, 127, 'Understated performances elevate the film.', 5.0, '2021-01-06', True),
  (44, 424, 'The acting was top notch.', 4.0, '2024-12-07', False),
  (44, 363, 'A film that made me angry.', 3.5, '2022-08-28', False),
  (44, 180, 'A bold reimagining of the original material.', 3.5, '2024-04-14', True),
  (44, 295, 'Totally underrated.', 3.5, '2025-01-29', True),
  (44, 250, 'A film that made me happy.', 4.0, '2020-01-06', True),
  (44, 243, 'A visual feast that lacks emotional depth.', 4.0, '2018-10-21', True),
  (44, 558, 'A film that made me hate.', 5.0, '2020-02-04', True),
  (44, 479, 'A film that excels in its character development.', 5.0, '2020-01-09', True),
  (44, 205, 'I didnt get the hype.', 4.5, '2024-06-24', True),
  (44, 454, 'Totally underrated.', 5.0, '2024-01-07', True),
  (44, 235, 'A film that resonates with contemporary issues.', 3.5, '2024-09-22', True),
  (44, 328, 'A refreshing take on a classic story.', 4.5, '2019-06-01', True),
  (44, 503, 'A film that made me think.', 5.0, '2018-05-14', True),
  (44, 301, 'I loved the cinematography.', 3.5, '2023-02-17', True),
  (44, 144, 'A film that is a feast for the senses.', 4.0, '2024-12-24', True),
  (44, 490, 'A film that made me appreciate life.', 4.0, '2025-03-09', True),
  (44, 583, 'A bit too long for my taste.', 5.0, '2024-08-04', True),
  (44, 172, 'A film that feels both familiar and fresh.', 5.0, '2022-07-05', True),
  (44, 105, 'Fails to deliver on its intriguing premise.', 3.5, '2020-09-01', False),
  (44, 580, 'A film that made me laugh.', 3.5, '2020-11-26', False),
  (44, 38, 'A disappointing sequel that lacks originality.', 4.5, '2018-07-04', False),
  (44, 170, 'A film that made me reflect.', 4.0, '2024-01-16', True),
  (44, 299, 'A missed opportunity with a talented cast.', 4.0, '2022-01-06', True),
  (44, 232, 'A film that made me question.', 4.5, '2023-02-13', True),
  (44, 457, 'A cinematic triumph that deserves accolades.', 4.5, '2021-02-09', False),
  (44, 538, 'A film that resonates with contemporary issues.', 4.5, '2023-11-06', True),
  (44, 535, 'A film that made me dream.', 5.0, '2021-12-13', True),
  (44, 283, 'A film that struggles to find its footing.', 5.0, '2024-05-08', False),
  (44, 455, 'A fun watch with friends.', 4.0, '2019-03-09', True),
  (44, 134, 'A film that is a poignant commentary on life.', 4.0, '2024-04-04', True),
  (44, 233, 'An exhilarating blend of style and substance.', 4.5, '2019-01-04', True),
  (44, 438, 'An ambitious project that partially succeeds.', 4.0, '2019-09-15', True),
  (44, 14, 'An absolute masterpiece!', 3.0, '2020-11-19', True),
  (44, 452, 'A cinematic triumph that deserves accolades.', 3.5, '2024-04-29', True),
  (44, 338, 'A film that made me angry.', 4.5, '2023-12-25', False),
  (44, 527, 'A film that made me angry.', 5.0, '2023-01-14', True),
  (44, 355, 'A film that is a journey through time and space.', 4.5, '2024-03-09', True),
  (44, 502, 'A film that is both entertaining and thought provoking.', 3.5, '2024-11-27', True),
  (44, 620, 'An emotional rollercoaster.', 4.5, '2023-04-05', True),
  (44, 565, 'A poignant exploration of human relationships.', 4.0, '2020-02-02', True),
  (44, 225, 'I was disappointed.', 4.5, '2024-08-16', True),
  (44, 273, 'A film that is a poignant commentary on life.', 4.0, '2019-02-23', True),
  (44, 369, 'A bold reimagining of the original material.', 4.0, '2019-06-22', True),
  (44, 296, 'Meh, it was okay.', 4.5, '2024-05-18', True),
  (44, 136, 'A film that made me cry.', 3.5, '2020-07-11', True),
  (44, 655, 'Totally underrated.', 3.5, '2022-03-19', False),
  (44, 439, 'A film that made me angry.', 3.5, '2022-06-15', True),
  (44, 556, 'A visual feast that lacks emotional depth.', 4.5, '2021-03-30', False),
  (44, 216, 'A bit slow, but worth it.', 4.5, '2021-10-10', True),
  (44, 41, 'A missed opportunity with a talented cast.', 4.5, '2024-02-11', True),
  (44, 35, 'A film that is a rollercoaster of emotions.', 4.5, '2024-04-22', True),
  (44, 508, 'A bit slow, but worth it.', 3.5, '2022-06-07', True),
  (44, 383, 'A captivating performance by the lead actor.', 4.0, '2020-10-07', True),
  (44, 406, 'An exhilarating blend of style and substance.', 5.0, '2022-05-21', True),
  (44, 443, 'A film that pushes boundaries and expectations.', 4.5, '2021-03-12', True),
  (44, 615, 'Technically masterful but emotionally distant.', 3.5, '2025-02-26', True),
  (44, 46, 'A film that made me love.', 5.0, '2025-01-02', True),
  (44, 420, 'An exhilarating blend of style and substance.', 4.5, '2023-07-14', True),
  (44, 573, 'A film that is a poignant commentary on life.', 5.0, '2021-11-29', True),
  (44, 641, 'One of my favorites!', 4.5, '2018-10-24', True),
  (44, 566, 'Great cast and story!', 5.0, '2023-06-03', True),
  (44, 53, 'A film that made me love.', 3.5, '2022-05-03', True),
  (44, 666, 'Challenging, provocative, and ultimately rewarding.', 4.0, '2022-08-24', True),
  (44, 329, 'A film that made me smile.', 5.0, '2018-10-15', False),
  (44, 87, 'One of my favorites!', 3.5, '2018-02-10', True),
  (44, 177, 'A film that struggles to find its footing.', 4.5, '2020-01-11', True),
  (44, 539, 'A film that resonates with contemporary issues.', 3.5, '2018-09-29', True),
  (44, 65, 'Understated performances elevate the film.', 5.0, '2019-08-15', False),
  (44, 349, 'A film that resonates with contemporary issues.', 5.0, '2021-02-17', True),
  (44, 470, 'An emotional rollercoaster.', 5.0, '2023-04-18', True),
  (44, 252, 'A film that excels in its character development.', 5.0, '2024-06-13', True),
  (44, 197, 'Could have been better.', 4.0, '2025-04-25', True),
  (44, 147, 'A film that made me cry.', 4.0, '2021-12-15', True),
  (44, 256, 'Loved it, would watch again!', 3.5, '2019-02-25', True),
  (44, 176, 'Overhyped in my opinion.', 3.5, '2019-09-22', True),
  (44, 203, 'A film that made me question.', 3.5, '2024-01-07', True),
  (44, 343, 'A film that resonates with contemporary issues.', 4.5, '2024-05-10', True),
  (44, 96, 'A cinematic experience that lingers long after.', 4.0, '2022-07-28', True),
  (44, 238, 'Understated performances elevate the film.', 5.0, '2021-01-06', True),
  (44, 404, 'The acting was top notch.', 4.0, '2024-12-07', False),
  (44, 267, 'A film that made me angry.', 3.5, '2022-08-28', False),
  (44, 572, 'A bold reimagining of the original material.', 3.5, '2024-04-14', True),
  (44, 519, 'Totally underrated.', 3.5, '2025-01-29', True),
  (44, 417, 'A film that made me happy.', 4.0, '2020-01-06', True),
  (44, 593, 'A visual feast that lacks emotional depth.', 4.0, '2018-10-21', True),
  (44, 574, 'A film that made me hate.', 5.0, '2020-02-04', True),
  (44, 664, 'A film that excels in its character development.', 5.0, '2020-01-09', True),
  (44, 498, 'I didnt get the hype.', 4.5, '2024-06-24', True),
  (44, 214, 'Totally underrated.', 5.0, '2024-01-07', True),
  (44, 614, 'A film that resonates with contemporary issues.', 3.5, '2024-09-22', True),
  (44, 314, 'A refreshing take on a classic story.', 4.5, '2019-06-01', True),
  (44, 571, 'A film that made me think.', 5.0, '2018-05-14', True),
  (44, 200, 'I loved the cinematography.', 3.5, '2023-02-17', True),
  (44, 344, 'A film that is a feast for the senses.', 4.0, '2024-12-24', True),
  (44, 251, 'A film that made me appreciate life.', 4.0, '2025-03-09', True),
  (44, 126, 'A bit too long for my taste.', 5.0, '2024-08-04', True),
  (44, 423, 'A film that feels both familiar and fresh.', 5.0, '2022-07-05', True),
  (44, 396, 'Fails to deliver on its intriguing premise.', 3.5, '2020-09-01', False),
  (44, 226, 'A film that made me laugh.', 3.5, '2020-11-26', False),
  (44, 330, 'A disappointing sequel that lacks originality.', 4.5, '2018-07-04', False),
  (44, 123, 'A film that made me reflect.', 4.0, '2024-01-16', True),
  (44, 282, 'A missed opportunity with a talented cast.', 4.0, '2022-01-06', True),
  (44, 389, 'A film that made me question.', 4.5, '2023-02-13', True),
  (44, 308, 'A cinematic triumph that deserves accolades.', 4.5, '2021-02-09', False),
  (44, 221, 'A film that resonates with contemporary issues.', 4.5, '2023-11-06', True),
  (44, 517, 'A film that made me dream.', 5.0, '2021-12-13', True),
  (44, 317, 'A film that struggles to find its footing.', 5.0, '2024-05-08', False),
  (44, 403, 'A fun watch with friends.', 4.0, '2019-03-09', True),
  (44, 257, 'A film that is a poignant commentary on life.', 4.0, '2024-04-04', True),
  (44, 635, 'An exhilarating blend of style and substance.', 4.5, '2019-01-04', True),
  (44, 501, 'An ambitious project that partially succeeds.', 4.0, '2019-09-15', True),
  (44, 319, 'An absolute masterpiece!', 3.0, '2020-11-19', True),
  (44, 560, 'A cinematic triumph that deserves accolades.', 3.5, '2024-04-29', True),
  (44, 463, 'A film that made me angry.', 4.5, '2023-12-25', False),
  (44, 576, 'A film that made me angry.', 5.0, '2023-01-14', True),
  (44, 623, 'A film that is a journey through time and space.', 4.5, '2024-03-09', True),
  (44, 563, 'A film that is both entertaining and thought provoking.', 3.5, '2024-11-27', True),
  (44, 489, 'An emotional rollercoaster.', 4.5, '2023-04-05', True),
  (44, 50, 'A poignant exploration of human relationships.', 4.0, '2020-02-02', True),
  (44, 380, 'I was disappointed.', 4.5, '2024-08-16', True),
  (44, 275, 'A film that is a poignant commentary on life.', 4.0, '2019-02-23', True),
  (44, 586, 'A bold reimagining of the original material.', 4.0, '2019-06-22', True),
  (44, 634, 'Meh, it was okay.', 4.5, '2024-05-18', True),
  (44, 642, 'A film that made me cry.', 3.5, '2020-07-11', True),
  (44, 310, 'Totally underrated.', 3.5, '2022-03-19', False),
  (44, 93, 'A film that made me angry.', 3.5, '2022-06-15', True),
  (44, 379, 'A visual feast that lacks emotional depth.', 4.5, '2021-03-30', False),
  (44, 150, 'A bit slow, but worth it.', 4.5, '2021-10-10', True),
  (44, 602, 'A missed opportunity with a talented cast.', 4.5, '2024-02-11', True),
  (44, 366, 'A film that is a rollercoaster of emotions.', 4.5, '2024-04-22', True),
  (44, 341, 'A bit slow, but worth it.', 3.5, '2022-06-07', True),
  (44, 505, 'A captivating performance by the lead actor.', 4.0, '2020-10-07', True),
  (44, 636, 'An exhilarating blend of style and substance.', 5.0, '2022-05-21', True),
  (44, 264, 'A film that pushes boundaries and expectations.', 4.5, '2021-03-12', True),
  (44, 234, 'Technically masterful but emotionally distant.', 3.5, '2025-02-26', True),
  (44, 625, 'A film that made me love.', 5.0, '2025-01-02', True),
  (44, 531, 'An exhilarating blend of style and substance.', 4.5, '2023-07-14', True),
  (44, 551, 'A film that is a poignant commentary on life.', 5.0, '2021-11-29', True),
  (44, 356, 'One of my favorites!', 4.5, '2018-10-24', True),
  (44, 206, 'Great cast and story!', 5.0, '2023-06-03', True),
  (44, 648, 'A film that made me love.', 3.5, '2022-05-03', True),
  (44, 18, 'Challenging, provocative, and ultimately rewarding.', 4.0, '2022-08-24', True),
  (44, 514, 'A film that made me smile.', 5.0, '2018-10-15', False),
  (44, 667, 'One of my favorites!', 3.5, '2018-02-10', True),
  (44, 472, 'A film that struggles to find its footing.', 4.5, '2020-01-11', True),
  (44, 585, 'A film that resonates with contemporary issues.', 3.5, '2018-09-29', True),
  (44, 375, 'Understated performances elevate the film.', 5.0, '2019-08-15', False),
  (44, 138, 'A film that resonates with contemporary issues.', 5.0, '2021-02-17', True),
  (44, 597, 'An emotional rollercoaster.', 5.0, '2023-04-18', True),
  (44, 456, 'A film that excels in its character development.', 5.0, '2024-06-13', True),
  (44, 228, 'Could have been better.', 4.0, '2025-04-25', True),
  (44, 324, 'A film that made me cry.', 4.0, '2021-12-15', True),
  (44, 434, 'Loved it, would watch again!', 3.5, '2019-02-25', True),
  (44, 220, 'Overhyped in my opinion.', 3.5, '2019-09-22', True),
  (44, 337, 'A film that made me question.', 3.5, '2024-01-07', True),
  (44, 520, 'A film that resonates with contemporary issues.', 4.5, '2024-05-10', True),
  (44, 68, 'A cinematic experience that lingers long after.', 4.0, '2022-07-28', True),
  (44, 549, 'Understated performances elevate the film.', 5.0, '2021-01-06', True),
  (44, 446, 'The acting was top notch.', 4.0, '2024-12-07', False),
  (44, 598, 'A film that made me angry.', 3.5, '2022-08-28', False),
  (44, 340, 'A bold reimagining of the original material.', 3.5, '2024-04-14', True),
  (44, 530, 'Totally underrated.', 3.5, '2025-01-29', True),
  (44, 202, 'A film that made me happy.', 4.0, '2020-01-06', True),
  (44, 373, 'A visual feast that lacks emotional depth.', 4.0, '2018-10-21', True),
  (44, 351, 'A film that made me hate.', 5.0, '2020-02-04', True),
  (44, 88, 'A film that excels in its character development.', 5.0, '2020-01-09', True),
  (44, 268, 'I didnt get the hype.', 4.5, '2024-06-24', True),
  (44, 590, 'Totally underrated.', 5.0, '2024-01-07', True),
  (44, 536, 'A film that resonates with contemporary issues.', 3.5, '2024-09-22', True),
  (44, 167, 'A refreshing take on a classic story.', 4.5, '2019-06-01', True),
  (44, 211, 'A film that made me think.', 5.0, '2018-05-14', True),
  (44, 27, 'I loved the cinematography.', 3.5, '2023-02-17', True),
  (44, 210, 'A film that is a feast for the senses.', 4.0, '2024-12-24', True),
  (44, 643, 'A film that made me appreciate life.', 4.0, '2025-03-09', True),
  (44, 496, 'A bit too long for my taste.', 5.0, '2024-08-04', True),
  (44, 659, 'A film that feels both familiar and fresh.', 5.0, '2022-07-05', True),
  (44, 486, 'Fails to deliver on its intriguing premise.', 3.5, '2020-09-01', False),
  (44, 582, 'A film that made me laugh.', 3.5, '2020-11-26', False),
  (44, 217, 'A disappointing sequel that lacks originality.', 4.5, '2018-07-04', False),
  (44, 397, 'A film that made me reflect.', 4.0, '2024-01-16', True),
  (44, 279, 'A missed opportunity with a talented cast.', 4.0, '2022-01-06', True),
  (44, 451, 'A film that made me question.', 4.5, '2023-02-13', True),
  (44, 608, 'A cinematic triumph that deserves accolades.', 4.5, '2021-02-09', False),
  (44, 658, 'A film that resonates with contemporary issues.', 4.5, '2023-11-06', True),
  (44, 617, 'A film that made me dream.', 5.0, '2021-12-13', True),
  (44, 113, 'A film that struggles to find its footing.', 5.0, '2024-05-08', False),
  (44, 291, 'A fun watch with friends.', 4.0, '2019-03-09', True),
  (44, 526, 'A film that is a poignant commentary on life.', 4.0, '2024-04-04', True),
  (44, 120, 'An exhilarating blend of style and substance.', 4.5, '2019-01-04', True),
  (44, 219, 'An ambitious project that partially succeeds.', 4.0, '2019-09-15', True),
  (44, 298, 'An absolute masterpiece!', 3.0, '2020-11-19', True),
  (44, 156, 'A cinematic triumph that deserves accolades.', 3.5, '2024-04-29', True),
  (44, 182, 'A film that made me angry.', 4.5, '2023-12-25', False),
  (44, 619, 'A film that made me angry.', 5.0, '2023-01-14', True),
  (44, 589, 'A film that is a journey through time and space.', 4.5, '2024-03-09', True),
  (44, 290, 'A film that is both entertaining and thought provoking.', 3.5, '2024-11-27', True),
  (44, 28, 'An emotional rollercoaster.', 4.5, '2023-04-05', True),
  (44, 377, 'A poignant exploration of human relationships.', 4.0, '2020-02-02', True),
  (44, 662, 'I was disappointed.', 4.5, '2024-08-16', True),
  (44, 654, 'A film that is a poignant commentary on life.', 4.0, '2019-02-23', True),
  (44, 372, 'A bold reimagining of the original material.', 4.0, '2019-06-22', True),
  (44, 278, 'Meh, it was okay.', 4.5, '2024-05-18', True),
  (44, 222, 'A film that made me cry.', 3.5, '2020-07-11', True),
  (44, 668, 'A cinematic triumph that deserves accolades.', 3.5, '2024-04-29', True),
  (44, 155, 'A film that made me angry.', 4.5, '2023-12-25', False),
  (44, 528, 'A film that made me angry.', 5.0, '2023-01-14', True),
  (44, 142, 'A film that is a journey through time and space.', 4.5, '2024-03-09', True),
  (44, 346, 'A film that is both entertaining and thought provoking.', 3.5, '2024-11-27', True),
  (44, 281, 'An emotional rollercoaster.', 4.5, '2023-04-05', True),
  (44, 213, 'A poignant exploration of human relationships.', 4.0, '2020-02-02', True),
  (44, 568, 'I was disappointed.', 4.5, '2024-08-16', True),
  (44, 218, 'A film that is a poignant commentary on life.', 4.0, '2019-02-23', True),
  (44, 312, 'A bold reimagining of the original material.', 4.0, '2019-06-22', True),
  (44, 467, 'Meh, it was okay.', 4.5, '2024-05-18', True),
  (44, 360, 'A film that made me cry.', 3.5, '2020-07-11', True),
  (44, 293, 'Totally underrated.', 3.5, '2022-03-19', False),
  (44, 533, 'A film that made me angry.', 3.5, '2022-06-15', True),
  (44, 601, 'A visual feast that lacks emotional depth.', 4.5, '2021-03-30', False),
  (44, 204, 'A bit slow, but worth it.', 4.5, '2021-10-10', True),
  (44, 141, 'A missed opportunity with a talented cast.', 4.5, '2024-02-11', True),
  (44, 224, 'A film that is a rollercoaster of emotions.', 4.5, '2024-04-22', True),
  (44, 545, 'A bit slow, but worth it.', 3.5, '2022-06-07', True),
  (44, 89, 'A captivating performance by the lead actor.', 4.0, '2020-10-07', True),
  (44, 427, 'An exhilarating blend of style and substance.', 5.0, '2022-05-21', True),
  (44, 345, 'A film that pushes boundaries and expectations.', 4.5, '2021-03-12', True),
  (44, 361, 'Technically masterful but emotionally distant.', 3.5, '2025-02-26', True),
  (44, 398, 'A film that made me love.', 5.0, '2025-01-02', True),
  (44, 647, 'An exhilarating blend of style and substance.', 4.5, '2023-07-14', True),
  (44, 189, 'A film that is a poignant commentary on life.', 5.0, '2021-11-29', True),
  (44, 304, 'One of my favorites!', 4.5, '2018-10-24', True),
  (44, 255, 'Great cast and story!', 5.0, '2023-06-03', True),
  (44, 56, 'A film that made me love.', 3.5, '2022-05-03', True),
  (44, 163, 'Challenging, provocative, and ultimately rewarding.', 4.0, '2022-08-24', True),
  (44, 495, 'A film that made me smile.', 5.0, '2018-10-15', False),
  (44, 297, 'One of my favorites!', 3.5, '2018-02-10', True),
  (44, 596, 'A film that struggles to find its footing.', 4.5, '2020-01-11', True),
  (44, 624, 'A film that resonates with contemporary issues.', 3.5, '2018-09-29', True),
  (44, 13, 'Understated performances elevate the film.', 5.0, '2019-08-15', False),
  (44, 399, 'A film that resonates with contemporary issues.', 5.0, '2021-02-17', True),
  (44, 199, 'An emotional rollercoaster.', 5.0, '2023-04-18', True),
  (44, 515, 'A film that excels in its character development.', 5.0, '2024-06-13', True),
  (44, 289, 'Could have been better.', 4.0, '2025-04-25', True),
  (44, 474, 'A film that made me cry.', 4.0, '2021-12-15', True),
  (44, 313, 'Loved it, would watch again!', 3.5, '2019-02-25', True),
  (44, 401, 'Overhyped in my opinion.', 3.5, '2019-09-22', True),
  (44, 428, 'A film that made me question.', 3.5, '2024-01-07', True),
  (44, 436, 'A film that resonates with contemporary issues.', 4.5, '2024-05-10', True),
  (44, 449, 'A cinematic experience that lingers long after.', 4.0, '2022-07-28', True),
  (44, 393, 'Understated performances elevate the film.', 5.0, '2021-01-06', True),
  (44, 607, 'The acting was top notch.', 4.0, '2024-12-07', False),
  (44, 184, 'A film that made me angry.', 3.5, '2022-08-28', False),
  (44, 241, 'A bold reimagining of the original material.', 3.5, '2024-04-14', True),
  (44, 37, 'Totally underrated.', 3.5, '2025-01-29', True),
  (44, 418, 'A film that made me happy.', 4.0, '2020-01-06', True),
  (44, 161, 'A visual feast that lacks emotional depth.', 4.0, '2018-10-21', True),
  (44, 392, 'A film that made me hate.', 5.0, '2020-02-04', True),
  (44, 154, 'A film that excels in its character development.', 5.0, '2020-01-09', True),
  (44, 430, 'I didnt get the hype.', 4.5, '2024-06-24', True),
  (44, 581, 'Totally underrated.', 5.0, '2024-01-07', True),
  (44, 511, 'A film that resonates with contemporary issues.', 3.5, '2024-09-22', True),
  (44, 663, 'A refreshing take on a classic story.', 4.5, '2019-06-01', True),
  (44, 331, 'A film that made me think.', 5.0, '2018-05-14', True),
  (44, 174, 'I loved the cinematography.', 3.5, '2023-02-17', True),
  (44, 484, 'A film that is a feast for the senses.', 4.0, '2024-12-24', True),
  (44, 271, 'A film that made me appreciate life.', 4.0, '2025-03-09', True),
  (44, 190, 'A bit too long for my taste.', 5.0, '2024-08-04', True),
  (44, 276, 'A film that feels both familiar and fresh.', 5.0, '2022-07-05', True),
  (44, 661, 'Fails to deliver on its intriguing premise.', 3.5, '2020-09-01', False),
  (44, 400, 'A film that made me laugh.', 3.5, '2020-11-26', False),
  (44, 588, 'A disappointing sequel that lacks originality.', 4.5, '2018-07-04', False),
  (44, 622, 'A film that made me reflect.', 4.0, '2024-01-16', True),
  (44, 315, 'A missed opportunity with a talented cast.', 4.0, '2022-01-06', True),
  (44, 277, 'A film that made me question.', 4.5, '2023-02-13', True),
  (44, 609, 'A cinematic triumph that deserves accolades.', 4.5, '2021-02-09', False),
  (44, 461, 'A film that resonates with contemporary issues.', 4.5, '2023-11-06', True),
  (44, 194, 'A film that made me dream.', 5.0, '2021-12-13', True),
  (44, 591, 'A film that struggles to find its footing.', 5.0, '2024-05-08', False),
  (44, 506, 'A fun watch with friends.', 4.0, '2019-03-09', True),
  (44, 640, 'A film that is a poignant commentary on life.', 4.0, '2024-04-04', True),
  (44, 62, 'An exhilarating blend of style and substance.', 4.5, '2019-01-04', True),
  (44, 188, 'An ambitious project that partially succeeds.', 4.0, '2019-09-15', True),
  (44, 546, 'An absolute masterpiece!', 3.0, '2020-11-19', True),
  (44, 603, 'A cinematic triumph that deserves accolades.', 3.5, '2024-04-29', True),
  (44, 69, 'A film that made me angry.', 4.5, '2023-12-25', False),
  (44, 357, 'A film that made me angry.', 5.0, '2023-01-14', True),
  (44, 354, 'A film that is a journey through time and space.', 4.5, '2024-03-09', True),
  (44, 227, 'A film that is both entertaining and thought provoking.', 3.5, '2024-11-27', True),
  (44, 553, 'An emotional rollercoaster.', 4.5, '2023-04-05', True),
  (44, 626, 'A poignant exploration of human relationships.', 4.0, '2020-02-02', True),
  (44, 600, 'I was disappointed.', 4.5, '2024-08-16', True),
  (44, 491, 'A film that is a poignant commentary on life.', 4.0, '2019-02-23', True),
  (44, 347, 'A bold reimagining of the original material.', 4.0, '2019-06-22', True),
  (44, 82, 'Meh, it was okay.', 4.5, '2024-05-18', True),
  (44, 522, 'A film that made me cry.', 3.5, '2020-07-11', True),
  (44, 74, 'Totally underrated.', 3.5, '2022-03-19', False),
  (44, 645, 'A film that made me angry.', 3.5, '2022-06-15', True),
  (44, 413, 'A visual feast that lacks emotional depth.', 4.5, '2021-03-30', False),
  (44, 318, 'A bit slow, but worth it.', 4.5, '2021-10-10', True),
  (44, 595, 'A missed opportunity with a talented cast.', 4.5, '2024-02-11', True),
  (44, 336, 'A film that is a rollercoaster of emotions.', 4.5, '2024-04-22', True),
  (44, 462, 'A bit slow, but worth it.', 3.5, '2022-06-07', True),
  (44, 159, 'A captivating performance by the lead actor.', 4.0, '2020-10-07', True),
  (44, 265, 'An exhilarating blend of style and substance.', 5.0, '2022-05-21', True),
  (44, 382, 'Challenging, provocative, and ultimately rewarding.', 4.0, '2022-08-24', True),
  (44, 409, 'A film that made me smile.', 5.0, '2018-10-15', False),
  (44, 111, 'One of my favorites!', 3.5, '2018-02-10', True),
  (44, 294, 'A film that struggles to find its footing.', 4.5, '2020-01-11', True),
  (44, 408, 'A film that resonates with contemporary issues.', 3.5, '2018-09-29', True),
  (44, 148, 'Understated performances elevate the film.', 5.0, '2019-08-15', False),
  (44, 651, 'A film that resonates with contemporary issues.', 5.0, '2021-02-17', True),
  (44, 386, 'An emotional rollercoaster.', 5.0, '2023-04-18', True),
  (44, 133, 'A film that excels in its character development.', 5.0, '2024-06-13', True),
  (44, 429, 'Could have been better.', 4.0, '2025-04-25', True),
  (44, 348, 'A film that made me cry.', 4.0, '2021-12-15', True),
  (44, 266, 'Loved it, would watch again!', 3.5, '2019-02-25', True),
  (44, 478, 'Overhyped in my opinion.', 3.5, '2019-09-22', True),
  (44, 326, 'A film that made me question.', 3.5, '2024-01-07', True),
  (44, 544, 'A film that resonates with contemporary issues.', 4.5, '2024-05-10', True),
  (44, 198, 'A cinematic experience that lingers long after.', 4.0, '2022-07-28', True),
  (44, 378, 'Understated performances elevate the film.', 5.0, '2021-01-06', True),
  (44, 215, 'The acting was top notch.', 4.0, '2024-12-07', False),
  (44, 657, 'A film that made me angry.', 3.5, '2022-08-28', False),
  (44, 139, 'A bold reimagining of the original material.', 3.5, '2024-04-14', True),
  (44, 196, 'Totally underrated.', 3.5, '2025-01-29', True),
  (44, 606, 'A film that made me happy.', 4.0, '2020-01-06', True),
  (44, 258, 'A visual feast that lacks emotional depth.', 4.0, '2018-10-21', True),
  (44, 500, 'A film that made me hate.', 5.0, '2020-02-04', True),
  (44, 638, 'A film that excels in its character development.', 5.0, '2020-01-09', True),
  (44, 524, 'I didnt get the hype.', 4.5, '2024-06-24', True),
  (44, 570, 'Totally underrated.', 5.0, '2024-01-07', True),
  (44, 287, 'An exhilarating blend of style and substance.', 5.0, '2018-12-07', True),
  (44, 541, 'I would not recommend it.', 5.0, '2021-01-24', True),
  (44, 209, 'A film that made me happy.', 4.0, '2018-10-26', True),
  (44, 450, 'Understated performances elevate the film.', 5.0, '2019-06-02', True),
  (44, 66, 'A film that is a journey through time and space.', 5.0, '2020-03-26', False),
  (44, 362, 'I didnt get the hype.', 3.5, '2023-08-11', True),
  (44, 453, 'A film that made me dream.', 4.5, '2021-01-15', True),
  (44, 529, 'A must see for everyone.', 3.5, '2020-01-28', False),
  (44, 612, 'Fails to deliver on its intriguing premise.', 3.0, '2020-09-27', False),
  (44, 286, 'A film that made me laugh.', 4.0, '2021-03-04', True),
  (44, 306, 'A film that made me think.', 5.0, '2023-11-30', False),
  (44, 316, 'A heartfelt story that resonates deeply.', 4.5, '2019-03-26', False),
  (44, 149, 'Ambitious in scope, though occasionally uneven.', 3.0, '2018-01-20', True),
  (44, 183, 'A bold reimagining of the original material.', 2.5, '2021-08-13', True),
  (45, 69, 'A film that is a bold statement on society.', 4.0, '2023-01-27', True),
  (45, 26, 'A poignant exploration of human relationships.', 4.0, '2025-01-22', True),
  (45, 52, 'A film that leaves a lasting impression.', 5.0, '2019-01-10', True),
  (45, 55, 'A film that made me hate.', 3.5, '2019-03-09', True),
  (45, 39, 'A captivating performance by the lead actor.', 1.0, '2023-01-09', True),
  (45, 40, 'A film that is a journey through time and space.', 4.5, '2020-08-18', True),
  (45, 93, 'A refreshing take on a classic story.', 0.5, '2022-12-28', True),
  (45, 81, 'Technically masterful but emotionally distant.', 5.0, '2024-12-15', True),
  (45, 22, 'An exhilarating blend of style and substance.', 5.0, '2021-08-16', True),
  (45, 89, 'A film that captivates with its originality.', 2.0, '2021-09-12', True),
  (45, 10, 'A film that made me cry.', 4.0, '2021-11-12', True),
  (45, 44, 'A cinematic experience that lingers long after.', 4.0, '2022-03-11', True),
  (45, 7, 'Could have been better.', 3.0, '2019-08-10', True),
  (45, 66, 'A well-crafted thriller with unexpected twists.', 1.5, '2020-09-25', True),
  (45, 92, 'A film that made me laugh.', 4.0, '2024-10-18', True),
  (45, 61, 'A classic in the making.', 1.0, '2018-08-03', True),
  (45, 63, 'A film that made me cry.', 4.5, '2021-08-17', False),
  (45, 124, 'A film that made me question.', 2.0, '2021-03-04', True),
  (45, 79, 'A beautiful story.', 4.0, '2021-02-24', False),
  (45, 108, 'A beautiful story.', 4.5, '2022-05-04', True),
  (45, 100, 'A film that made me dream.', 1.5, '2023-08-17', True),
  (45, 73, 'A film that made me laugh.', 3.5, '2025-03-04', True),
  (45, 87, 'A masterclass in storytelling and direction.', 5.0, '2022-09-08', True),
  (45, 25, 'A missed opportunity with a talented cast.', 3.5, '2022-06-15', True),
  (45, 65, 'An emotional rollercoaster.', 4.0, '2024-07-29', True),
  (45, 80, 'An ambitious project that partially succeeds.', 3.5, '2023-04-30', True),
  (45, 20, 'Ambitious in scope, though occasionally uneven.', 4.5, '2018-11-02', True),
  (45, 116, 'A film that made me hope.', 4.5, '2023-01-31', False),
  (45, 103, 'The acting was top notch.', 3.5, '2024-06-29', True),
  (46, 54, 'A gripping narrative that keeps you on edge.', 3.5, '2019-07-19', False),
  (46, 88, 'I was disappointed.', 4.5, '2023-07-13', False),
  (46, 43, 'I would not recommend it.', 5.0, '2023-02-07', True),
  (46, 98, 'A film that is a poignant commentary on life.', 3.5, '2019-04-09', True),
  (46, 33, 'A film that made me understand.', 4.5, '2022-04-16', True),
  (46, 73, 'Challenging, provocative, and ultimately rewarding.', 4.5, '2025-04-18', True),
  (46, 90, 'A film that made me hope.', 0.5, '2023-01-18', True),
  (46, 75, 'A film that is a journey through time and space.', 2.5, '2024-12-13', True),
  (46, 113, 'I would not recommend it.', 4.0, '2024-09-11', True),
  (46, 121, 'A film that is a masterclass in pacing.', 4.0, '2020-10-03', False),
  (46, 13, 'A heartfelt story that resonates deeply.', 5.0, '2018-07-21', True),
  (46, 29, 'Striking visuals but a predictable plot.', 0.5, '2023-11-30', True),
  (47, 76, 'A film that excels in its character development.', 4.0, '2021-04-11', True),
  (48, 48, 'A film that made me dream.', 2.5, '2024-08-07', True),
  (48, 20, 'Ambitious in scope, though occasionally uneven.', 3.5, '2022-10-05', True),
  (48, 84, 'Surprisingly good!', 4.0, '2023-03-31', False),
  (49, 120, 'A nuanced exploration of genre.', 3.0, '2022-08-19', False),
  (49, 17, 'A masterclass in storytelling and direction.', 4.0, '2022-03-20', True),
  (49, 114, 'Overhyped in my opinion.', 1.5, '2024-05-04', True),
  (49, 106, 'A bold reimagining of the original material.', 2.5, '2019-09-29', True),
  (49, 56, 'A disappointing sequel that lacks originality.', 2.0, '2020-12-26', True),
  (49, 49, 'A film that is a blend of humor and drama.', 2.5, '2023-03-06', True),
  (49, 75, 'A film that is a rollercoaster of emotions.', 3.5, '2022-04-08', True),
  (49, 77, 'A film that is a blend of humor and drama.', 5.0, '2023-11-21', True),
  (49, 34, 'Technically masterful but emotionally distant.', 4.0, '2018-07-23', False),
  (49, 95, 'A film that excels in its character development.', 4.0, '2021-07-22', True),
  (49, 1, 'A film that made me cry.', 4.5, '2025-01-11', True),
  (49, 102, 'A film that made me angry.', 3.5, '2022-01-15', True),
  (49, 14, 'A masterclass in storytelling and direction.', 4.0, '2022-02-19', False),
  (49, 45, 'A film that is a feast for the senses.', 5.0, '2019-11-21', True),
  (49, 69, 'Not my cup of tea.', 4.0, '2025-02-22', False),
  (49, 7, 'A poignant exploration of human relationships.', 3.0, '2018-09-01', True),
  (49, 6, 'A film that made me feel.', 4.0, '2019-09-10', True),
  (49, 89, 'A film that made me understand.', 1.5, '2022-03-28', True),
  (49, 22, 'A film that is a rollercoaster of emotions.', 3.5, '2023-12-21', True),
  (49, 40, 'A film that challenges conventional narratives.', 4.5, '2025-02-26', True),
  (49, 59, 'A film that made me feel.', 1.0, '2020-04-16', True),
  (50, 116, 'A film that made me cry.', 3.5, '2019-06-09', True),
  (50, 20, 'A film that is a journey through time and space.', 3.5, '2024-03-25', True),
  (50, 31, 'I loved the cinematography.', 4.5, '2023-10-01', False),
  (50, 80, 'A film that made me happy.', 1.0, '2021-06-09', True),
  (50, 28, 'A film that made me think.', 2.0, '2021-03-24', True),
  (50, 8, 'A film that captivates with its originality.', 5.0, '2022-08-14', True),
  (50, 82, 'A cinematic experience that lingers long after.', 4.0, '2022-06-17', True),
  (50, 22, 'A film that made me laugh.', 4.0, '2019-02-22', False),
  (50, 69, 'Challenging, provocative, and ultimately rewarding.', 2.0, '2023-07-06', False),
  (50, 23, 'A film that made me believe.', 0.5, '2021-10-18', True),
  (50, 125, 'An exhilarating blend of style and substance.', 1.5, '2020-02-17', True),
  (52, 12, 'A must see for everyone.', 4.0, '2018-01-20', True),
  (52, 66, 'A film that made me smile.', 3.5, '2025-01-14', True),
  (52, 73, 'A film that made me laugh.', 3.5, '2021-12-28', True),
  (52, 78, 'Overhyped in my opinion.', 1.0, '2020-03-02', True),
  (52, 39, 'A film that made me dream.', 5.0, '2020-03-17', True),
  (52, 17, 'A fun watch with friends.', 3.5, '2018-10-30', True),
  (52, 106, 'A bit slow, but worth it.', 4.0, '2023-07-02', True),
  (52, 43, 'A fun watch with friends.', 3.5, '2023-10-04', True),
  (52, 116, 'A film that struggles to find its footing.', 3.0, '2019-03-22', True),
  (52, 45, 'A fun watch with friends.', 3.5, '2024-04-01', True),
  (52, 104, 'A must see for everyone.', 1.5, '2023-04-07', True),
  (52, 15, 'A film that captivates with its originality.', 5.0, '2022-01-09', True),
  (52, 91, 'A missed opportunity with a talented cast.', 5.0, '2024-01-05', True),
  (52, 95, 'A film that is a masterclass in pacing.', 4.0, '2022-05-13', True),
  (52, 29, 'A film that made me appreciate life.', 4.0, '2023-01-07', True),
  (52, 62, 'Great cast and story!', 4.0, '2021-11-16', True),
  (52, 18, 'A film that feels like a missed opportunity.', 5.0, '2021-10-12', True),
  (52, 32, 'A film that is both entertaining and thought provoking.', 4.0, '2023-02-23', True),
  (52, 124, 'Ambitious in scope, though occasionally uneven.', 4.5, '2019-03-19', True),
  (52, 109, 'An emotional rollercoaster.', 4.5, '2021-07-26', True),
  (52, 47, 'A bold reimagining of the original material.', 5.0, '2022-05-12', True),
  (52, 99, 'A film that pushes boundaries and expectations.', 5.0, '2024-10-21', True),
  (52, 92, 'A nuanced exploration of genre.', 3.5, '2019-02-15', True),
  (52, 57, 'A film that is a masterclass in pacing.', 4.5, '2021-10-09', False),
  (52, 76, 'I would not recommend it.', 4.0, '2019-12-23', True),
  (52, 21, 'A film that is a poignant commentary on life.', 3.5, '2023-07-04', False),
  (52, 64, 'Surprisingly good!', 3.0, '2019-01-19', True),
  (52, 70, 'A film that leaves a lasting impression.', 3.0, '2022-03-09', True),
  (52, 89, 'A film that is a feast for the senses.', 5.0, '2020-08-16', True),
  (52, 108, 'A film that made me hate.', 0.5, '2024-07-11', True),
  (52, 41, 'A film that made me hope.', 5.0, '2023-02-18', True),
  (52, 74, 'A disappointing sequel that lacks originality.', 4.5, '2020-12-03', False),
  (52, 115, 'A beautiful story.', 5.0, '2020-10-15', False),
  (52, 63, 'A film that is a poignant commentary on life.', 1.5, '2020-02-21', False),
  (53, 96, 'A film that made me believe.', 0.5, '2023-09-23', True),
  (53, 122, 'Totally underrated.', 5.0, '2024-04-05', True),
  (53, 50, 'An ambitious project that partially succeeds.', 2.0, '2018-10-06', True),
  (53, 82, 'A film that made me feel.', 4.0, '2023-07-18', False),
  (53, 7, 'A return to form for the director.', 4.5, '2019-11-02', True),
  (53, 102, 'An emotional rollercoaster.', 4.5, '2021-09-30', True),
  (53, 62, 'A film that demands your attention.', 4.0, '2024-02-28', False),
  (53, 35, 'A film that made me believe.', 4.0, '2023-07-17', True),
  (53, 77, 'Technically masterful but emotionally distant.', 3.5, '2020-09-23', False),
  (53, 3, 'A film that feels like a missed opportunity.', 0.5, '2022-03-19', True),
  (53, 49, 'I was disappointed.', 2.0, '2020-12-27', False),
  (53, 124, 'A fun watch with friends.', 5.0, '2018-09-11', True),
  (53, 64, 'A film that made me angry.', 2.5, '2020-01-25', True),
  (53, 109, 'An exhilarating blend of style and substance.', 5.0, '2024-09-20', True),
  (53, 29, 'A film that made me hope.', 3.5, '2020-12-30', True),
  (53, 60, 'A film that made me reflect.', 1.0, '2018-08-22', True),
  (53, 97, 'A film that made me feel.', 3.5, '2022-12-20', True),
  (53, 86, 'A film that struggles to find its footing.', 3.5, '2018-04-14', True),
  (53, 14, 'A film that leaves a lasting impression.', 5.0, '2024-03-09', True),
  (53, 45, 'A film that is both entertaining and thought provoking.', 0.5, '2019-07-30', True),
  (53, 79, 'A film that made me smile.', 0.5, '2024-10-25', False),
  (53, 103, 'A film that made me appreciate life.', 4.0, '2023-04-13', True),
  (53, 105, 'A film that feels like a missed opportunity.', 4.0, '2018-01-14', True),
  (53, 26, 'A film that is a blend of humor and drama.', 5.0, '2019-05-07', True),
  (53, 32, 'A poignant exploration of human relationships.', 3.5, '2024-06-21', True),
  (53, 80, 'I was disappointed.', 3.5, '2024-05-14', True),
  (53, 81, 'Meh, it was okay.', 5.0, '2018-12-14', True),
  (53, 38, 'A film that made me reflect.', 4.5, '2018-01-06', True),
  (53, 91, 'A film that made me appreciate life.', 3.0, '2022-01-24', True),
  (53, 95, 'A film that made me love.', 2.5, '2018-12-29', True),
  (53, 106, 'Great cast and story!', 0.5, '2018-09-13', True),
  (53, 33, 'Great cast and story!', 4.0, '2023-04-27', True),
  (53, 123, 'A film that made me appreciate life.', 3.5, '2018-07-19', True),
  (53, 16, 'A film that leaves a lasting impression.', 4.5, '2021-01-04', False),
  (53, 30, 'I loved the cinematography.', 3.5, '2020-06-04', True),
  (53, 24, 'A cinematic triumph that deserves accolades.', 0.5, '2022-02-08', True),
  (53, 113, 'I was disappointed.', 2.0, '2019-06-26', True),
  (53, 47, 'A film that made me understand.', 4.0, '2021-03-29', True),
  (53, 104, 'An emotional rollercoaster.', 4.0, '2024-11-30', True),
  (53, 41, 'A film that made me reflect.', 4.0, '2024-09-10', True),
  (53, 54, 'A film that made me love.', 4.0, '2020-12-23', False),
  (53, 71, 'A poignant exploration of human relationships.', 5.0, '2020-01-15', True),
  (53, 69, 'Loved it, would watch again!', 3.5, '2023-07-25', True),
  (53, 10, 'A film that made me question.', 3.5, '2021-06-17', True),
  (53, 5, 'A masterclass in storytelling and direction.', 2.0, '2021-12-14', True),
  (53, 88, 'A film that resonates with contemporary issues.', 1.0, '2019-06-01', True),
  (53, 20, 'A film that made me think.', 4.5, '2020-11-13', True),
  (53, 27, 'Understated performances elevate the film.', 4.5, '2024-12-23', False),
  (53, 58, 'A film that made me believe.', 4.0, '2024-02-01', True),
  (53, 17, 'A fun watch with friends.', 1.5, '2023-03-31', True),
  (53, 94, 'A film that feels both familiar and fresh.', 3.5, '2018-09-03', True),
  (53, 116, 'Totally underrated.', 0.5, '2018-10-16', True),
  (53, 57, 'A well-crafted thriller with unexpected twists.', 1.5, '2022-04-07', True),
  (53, 65, 'A film that resonates with contemporary issues.', 1.0, '2025-04-18', True),
  (53, 22, 'A film that is a visual and auditory delight.', 4.5, '2023-12-06', True),
  (53, 11, 'A bit slow, but worth it.', 4.5, '2023-08-11', True),
  (53, 31, 'A film that demands your attention.', 1.0, '2023-01-16', True),
  (53, 117, 'A film that feels both familiar and fresh.', 3.5, '2021-07-30', False),
  (53, 8, 'A return to form for the director.', 5.0, '2020-11-21', True),
  (53, 51, 'A film that resonates with contemporary issues.', 5.0, '2023-10-31', True),
  (53, 111, 'Meh, it was okay.', 4.0, '2019-11-08', True),
  (53, 100, 'A disappointing sequel that lacks originality.', 4.5, '2018-07-31', True),
  (53, 107, 'A film that made me laugh.', 3.5, '2024-05-14', False),
  (53, 93, 'A film that captivates with its originality.', 4.0, '2024-08-28', True),
  (53, 56, 'Meh, it was okay.', 3.5, '2018-08-11', True),
  (53, 70, 'Totally underrated.', 3.5, '2021-02-11', True),
  (53, 121, 'A bit too long for my taste.', 2.5, '2023-02-15', True),
  (53, 118, 'An exhilarating blend of style and substance.', 0.5, '2024-10-04', True),
  (53, 119, 'An exhilarating blend of style and substance.', 4.5, '2022-05-31', True),
  (53, 76, 'A return to form for the director.', 3.5, '2022-01-24', True),
  (53, 12, 'A missed opportunity with a talented cast.', 3.5, '2019-07-24', True),
  (53, 74, 'Challenging, provocative, and ultimately rewarding.', 4.5, '2021-10-03', True),
  (53, 75, 'An ambitious project that partially succeeds.', 3.5, '2023-09-16', True),
  (53, 73, 'A film that is a poignant commentary on life.', 5.0, '2020-10-26', True),
  (53, 92, 'A film that made me laugh.', 3.5, '2023-10-16', True),
  (53, 18, 'Overhyped in my opinion.', 4.0, '2024-11-27', True),
  (53, 63, 'Understated performances elevate the film.', 0.5, '2022-06-22', False),
  (53, 108, 'Ambitious in scope, though occasionally uneven.', 2.0, '2021-09-14', True),
  (53, 101, 'Fails to deliver on its intriguing premise.', 4.5, '2018-03-23', True),
  (53, 68, 'A film that excels in its character development.', 3.0, '2019-05-29', True),
  (53, 66, 'A film that leaves a lasting impression.', 5.0, '2022-06-25', True),
  (53, 4, 'An exhilarating blend of style and substance.', 4.5, '2024-01-13', True),
  (53, 98, 'A film that made me think.', 4.5, '2022-09-19', True),
  (53, 19, 'A film that is a poignant commentary on life.', 3.5, '2018-02-16', True),
  (53, 85, 'A cinematic triumph that deserves accolades.', 5.0, '2019-07-21', True),
  (53, 43, 'Not my cup of tea.', 4.0, '2025-03-13', True),
  (53, 39, 'The acting was top notch.', 2.5, '2022-05-20', True),
  (53, 120, 'A film that made me angry.', 3.5, '2021-02-08', True),
  (53, 59, 'A film that is a blend of humor and drama.', 5.0, '2019-02-14', True),
  (53, 78, 'I was disappointed.', 4.5, '2023-07-08', True),
  (53, 28, 'A cinematic triumph that deserves accolades.', 4.5, '2024-04-27', False),
  (53, 115, 'A film that made me happy.', 3.5, '2021-06-18', True),
  (53, 83, 'Totally underrated.', 1.5, '2019-09-30', True),
  (53, 1, 'A visual feast that lacks emotional depth.', 5.0, '2020-07-21', True),
  (53, 99, 'A masterclass in storytelling and direction.', 4.0, '2023-07-05', False),
  (53, 67, 'A return to form for the director.', 0.5, '2024-04-18', True),
  (53, 23, 'A cinematic triumph that deserves accolades.', 3.5, '2024-03-09', True),
  (53, 36, 'A captivating performance by the lead actor.', 4.0, '2021-05-06', True),
  (53, 42, 'A film that is a testament to the directors vision.', 5.0, '2019-08-20', True),
  (53, 55, 'A film that made me cry.', 4.5, '2024-05-29', True),
  (53, 61, 'A classic in the making.', 3.0, '2023-06-30', False),
  (53, 90, 'A bit too long for my taste.', 5.0, '2023-03-27', True),
  (53, 13, 'Challenging, provocative, and ultimately rewarding.', 4.5, '2020-08-30', True),
  (53, 21, 'A cinematic triumph that deserves accolades.', 3.5, '2020-03-30', True),
  (53, 34, 'A cinematic triumph that deserves accolades.', 4.0, '2025-02-04', True),
  (53, 87, 'A film that made me angry.', 5.0, '2024-05-28', False),
  (53, 15, 'A captivating performance by the lead actor.', 3.5, '2025-01-23', True),
  (53, 6, 'A film that is a rollercoaster of emotions.', 4.0, '2022-01-29', True),
  (53, 9, 'A film that struggles to find its footing.', 0.5, '2019-03-02', True),
  (53, 53, 'The acting was top notch.', 3.5, '2025-03-30', True),
  (53, 46, 'A film that made me think.', 1.0, '2020-06-22', False),
  (53, 125, 'Fails to deliver on its intriguing premise.', 1.5, '2022-12-03', False),
  (53, 84, 'A visual feast that lacks emotional depth.', 3.5, '2025-02-22', True),
  (53, 25, 'A visual feast that lacks emotional depth.', 4.5, '2020-01-11', True),
  (53, 114, 'I loved the cinematography.', 0.5, '2024-12-31', False),
  (53, 37, 'One of my favorites!', 2.0, '2020-02-20', True),
  (53, 89, 'A well-crafted thriller with unexpected twists.', 4.0, '2023-12-21', True),
  (54, 10, 'A well-crafted thriller with unexpected twists.', 3.5, '2023-08-28', False),
  (54, 8, 'A film that struggles to find its footing.', 5.0, '2020-07-01', True),
  (54, 11, 'A film that is a rollercoaster of emotions.', 4.5, '2024-07-31', True);



-- ##########################################################
-- 3. Create helpfull overviews
-- ##########################################################

-- 1. Base Metrics: Total, Positive, and Top Critic Reviews
CREATE VIEW feature_critic_metrics AS
SELECT 
    f.feature_id,
    COUNT(cr.feature_id) AS total_critic_reviews,
    SUM(CASE WHEN cr.is_positive = TRUE THEN 1 ELSE 0 END) AS positive_reviews,
    SUM(CASE WHEN ca.classification = 'Top' THEN 1 ELSE 0 END) AS top_critic_reviews
FROM features f
LEFT JOIN critic_reviews cr ON f.feature_id = cr.feature_id
LEFT JOIN critic_authors ca ON cr.critic_author_id = ca.critic_author_id
GROUP BY f.feature_id;

SELECT * FROM feature_critic_metrics;



-- 2. Domestic Gross in USD (Currency Conversion)
CREATE VIEW feature_domestic_gross_usd AS
SELECT 
    f.feature_id,
    CASE 
        WHEN dg.currency_id = 1 THEN dg.amount 
        WHEN dg.currency_id = 2 THEN dg.amount * 1.18 
        WHEN dg.currency_id = 3 THEN dg.amount * 1.30 
        WHEN dg.currency_id = 4 THEN dg.amount * 0.77 
        WHEN dg.currency_id = 5 THEN dg.amount * 0.68 
        ELSE dg.amount 
    END AS domestic_gross_usd
FROM features f
LEFT JOIN domestic_gross dg ON f.feature_id = dg.feature_id;

SELECT * FROM feature_domestic_gross_usd;


-- 3. Review Threshold Based on Gross
CREATE VIEW feature_review_threshold AS
SELECT 
    f.feature_id,
    CASE 
        WHEN dg.domestic_gross_usd > 120000000 THEN 40
        WHEN dg.domestic_gross_usd >= 60000000 THEN 20
        ELSE 10 
    END AS review_threshold
FROM features f
LEFT JOIN feature_domestic_gross_usd dg ON f.feature_id = dg.feature_id;

SELECT * FROM feature_review_threshold;


-- 4. Base Classification (HoneyDew, HoneyDon't, GrayHoney)
CREATE VIEW feature_base_classification AS
SELECT 
    f.feature_id,
    CASE 
        WHEN rd.release_date > CURDATE() OR m.total_critic_reviews < rt.review_threshold THEN 'GrayHoney'
        WHEN (m.positive_reviews / NULLIF(m.total_critic_reviews, 0)) * 100 >= 60 THEN 'HoneyDew'
        ELSE 'HoneyDon''t'
    END AS classification
FROM features f
LEFT JOIN feature_releases rd ON f.feature_id = rd.feature_id
LEFT JOIN feature_critic_metrics m ON f.feature_id = m.feature_id
LEFT JOIN feature_review_threshold rt ON f.feature_id = rt.feature_id;

SELECT * FROM feature_base_classification;


-- 5. HoneyCertified Upgrade (Final Classification)
CREATE VIEW sweetness_index AS
SELECT 
    f.feature_id,
    m.total_critic_reviews,
    m.positive_reviews,
    ROUND(
        (m.positive_reviews / NULLIF(m.total_critic_reviews, 0)) * 100, 0 
    ) AS sweetness,
    m.top_critic_reviews,
    CASE 
        WHEN bc.classification = 'HoneyDew' AND 
            (m.positive_reviews / NULLIF(m.total_critic_reviews, 0)) * 100 >= 75 AND
            m.top_critic_reviews >= 5 AND
            (
                (f.type = 'movie' AND 
                    (
                        (NOT rd.is_limited_release AND NOT rd.is_streaming_release AND m.total_critic_reviews >= 80) OR
                        (rd.is_limited_release AND m.total_critic_reviews >= 40) OR
                        (rd.is_streaming_release AND m.total_critic_reviews >= 40)
                    )
                ) OR 
                (f.type = 'TV show' AND m.total_critic_reviews >= 20)
            )
        THEN 'HoneyCertified'
        ELSE bc.classification
    END AS classification,
    CURRENT_TIMESTAMP AS last_updated
FROM features f
LEFT JOIN feature_base_classification bc ON f.feature_id = bc.feature_id
LEFT JOIN feature_critic_metrics m ON f.feature_id = m.feature_id
LEFT JOIN feature_releases rd ON f.feature_id = rd.feature_id;

SELECT * FROM sweetness_index;


-- Overview of movies sorted by sweetness
CREATE VIEW movies_by_sweetness AS
SELECT 
    f.title, 
    f.year,
	si.total_critic_reviews,
    si.sweetness,
    RANK() OVER (ORDER BY si.sweetness DESC) AS sweetness_rank
FROM features f
JOIN sweetness_index si ON f.feature_id = si.feature_id
WHERE f.type = 'movie';

SELECT * FROM movies_by_sweetness; 


-- Overwiew of critics ordered by positivity + classification of type
CREATE VIEW critics_by_sweetness AS
SELECT 
    ca.name,
    ca.outlet_id,
    COUNT(cr.feature_id) AS total_reviews,
    ROUND((SUM(cr.is_positive)/COUNT(*))*100, 0) AS positivity_rate,
    CASE 
        WHEN (SUM(cr.is_positive)/COUNT(*)) < 0.6 THEN 'Sour' 
        ELSE 'Sweet' 
    END AS critic_type
FROM critic_authors ca
JOIN critic_reviews cr ON ca.critic_author_id = cr.critic_author_id
GROUP BY ca.critic_author_id
ORDER BY positivity_rate DESC;

SELECT * FROM critics_by_sweetness; 


-- Overview of outlets by sweetness
CREATE VIEW outlets_by_sweetness AS
SELECT 
    o.name,
    AVG(c.positivity_rate) AS outlet_sweetness,
    COUNT(DISTINCT c.name) AS critic_reviews
FROM outlets o
LEFT JOIN critics_by_sweetness c ON o.outlet_id = c.outlet_id
GROUP BY o.outlet_id
ORDER BY outlet_sweetness desc;

SELECT * FROM outlets_by_sweetness; 


-- 1. User Metrics View
CREATE VIEW feature_user_metrics AS
SELECT 
    f.feature_id,
    SUM(CASE WHEN ur.is_verified THEN 1 ELSE 0 END) AS verified_reviews,
    SUM(CASE WHEN ur.is_verified AND ur.score >= 3.5 THEN 1 ELSE 0 END) AS verified_positive,
    CASE 
        WHEN COALESCE(dg.domestic_gross_usd, 0) > 120000000 THEN 500
        WHEN COALESCE(dg.domestic_gross_usd, 0) >= 60000000 THEN 300
        WHEN COALESCE(dg.domestic_gross_usd, 0) >= 5000000 THEN 100
        ELSE 50 
    END AS verified_reviews_required
FROM features f
LEFT JOIN user_reviews ur ON f.feature_id = ur.feature_id
LEFT JOIN feature_domestic_gross_usd dg ON f.feature_id = dg.feature_id
GROUP BY f.feature_id, dg.domestic_gross_usd;

SELECT * FROM feature_user_metrics;


-- 2. Melonmeter Classification View
CREATE VIEW melonmeter AS
SELECT 
    f.feature_id,
    CASE 
        WHEN rd.release_date > CURDATE() THEN 'GrayMelon'
        WHEN COALESCE(um.verified_reviews, 0) < um.verified_reviews_required THEN 'GrayMelon'
        
        WHEN f.type = 'movie' 
            AND rd.release_date >= '2019-05-01'
            AND (CAST(um.verified_positive AS DECIMAL) / NULLIF(um.verified_reviews, 0)) >= 0.9
            AND (
                (rd.is_limited_release = FALSE 
                 AND rd.is_streaming_release = FALSE 
                 AND um.verified_reviews >= 500)
                OR
                ((rd.is_limited_release = TRUE 
                  OR rd.is_streaming_release = TRUE) 
                 AND um.verified_reviews >= 250)
            ) THEN 'VerifiedMelony'
            
        WHEN (CAST(um.verified_positive AS DECIMAL) / NULLIF(um.verified_reviews, 0)) >= 0.6 
            THEN 'MelonDo'
        ELSE 'MelonDon''t'
    END AS classification,
    
    ROUND(
        (CAST(um.verified_positive AS DECIMAL) / NULLIF(um.verified_reviews, 0)) * 100, 0
    ) AS melon_score,
    
    um.verified_reviews,
    um.verified_reviews_required,
    CURRENT_TIMESTAMP AS last_updated
FROM features f
LEFT JOIN feature_releases rd ON f.feature_id = rd.feature_id
LEFT JOIN feature_user_metrics um ON f.feature_id = um.feature_id;

SELECT * FROM melonmeter;



-- ##########################################################
-- 4. Query data
-- ##########################################################

-- Top 10 Sweetest Movies
SELECT 
    f.title,
    f.year,
    si.classification,
    si.sweetness,
    si.total_critic_reviews AS critic_reviews,
    RANK() OVER (ORDER BY si.sweetness DESC) AS sweetness_rank
FROM features f
JOIN sweetness_index si ON f.feature_id = si.feature_id
WHERE f.type = 'movie'
ORDER BY sweetness DESC
LIMIT 10;


-- Most Sour Critics
SELECT 
	o.name AS outlet_name, 
    c.name AS critic_name, 
    c.positivity_rate
FROM critics_by_sweetness c
JOIN critic_authors ca ON c.name = ca.name
JOIN outlets o ON ca.outlet_id = o.outlet_id
WHERE c.critic_type = 'Sour'
ORDER BY c.positivity_rate;


-- Upcoming Releases
SELECT 
    f.title,
    rd.release_date,
    rd.is_limited_release,
    rd.is_streaming_release,
    COALESCE(GROUP_CONCAT(p.platform_name SEPARATOR ', '), 'N/A') AS platforms,
    COALESCE(si.sweetness, 'N/A') AS sweetness
FROM features f
JOIN feature_releases rd ON f.feature_id = rd.feature_id
LEFT JOIN feature_platforms fp ON f.feature_id = fp.feature_id
LEFT JOIN platforms p ON fp.platform_id = p.platform_id
LEFT JOIN sweetness_index si ON f.feature_id = si.feature_id
WHERE rd.release_date > CURDATE()
GROUP BY 
    f.title, 
    rd.release_date, 
    rd.is_limited_release, 
    rd.is_streaming_release, 
    si.sweetness;


-- Trending This Week (High Review Activity)
SELECT 
	f.title,
    COUNT(DISTINCT cr.feature_id) AS critic_reviews,
    COUNT(DISTINCT ur.feature_id) AS user_reviews,
	(COUNT(DISTINCT cr.feature_id) + COUNT(DISTINCT ur.feature_id)) AS total_activity
FROM features f
LEFT JOIN critic_reviews cr 
    ON f.feature_id = cr.feature_id 
    AND cr.critic_date BETWEEN CURDATE() - INTERVAL 7 DAY AND CURDATE()
LEFT JOIN user_reviews ur 
    ON f.feature_id = ur.feature_id 
    AND ur.review_date BETWEEN CURDATE() - INTERVAL 7 DAY AND CURDATE()
GROUP BY f.title
ORDER BY total_activity DESC
LIMIT 10;


-- Comparing User and Critic Reception
SELECT 
    f.title,
    f.year,
    si.sweetness AS critic_sweetness,
    mc.melon_score AS user_melonness,
    ABS(si.sweetness - mc.melon_score) AS opinion_gap,
    CASE 
        WHEN si.sweetness > mc.melon_score THEN 'Critics Preferred'
        ELSE 'Audience Preferred'
    END AS preferred_by
FROM features f
JOIN sweetness_index si ON f.feature_id = si.feature_id
JOIN melonmeter mc ON f.feature_id = mc.feature_id
JOIN (
    SELECT feature_id, COUNT(*) AS user_review_count
    FROM user_reviews
    GROUP BY feature_id
) ur ON f.feature_id = ur.feature_id
WHERE 
    ur.user_review_count >= 50
    AND si.sweetness IS NOT NULL
    AND mc.melon_score IS NOT NULL
ORDER BY opinion_gap DESC;





-- ########################################################
-- 5. MySQL Stored Procedures (PL/SQL)
-- ########################################################

-- Preventing reviews from userers on features which havent released yet
DELIMITER $$
CREATE TRIGGER PreventUserReviewBeforeRelease
BEFORE INSERT ON user_reviews
FOR EACH ROW
BEGIN
    DECLARE release_date_val DATE;
    SELECT release_date INTO release_date_val 
    FROM feature_releases 
    WHERE feature_id = NEW.feature_id;
    IF release_date_val > CURRENT_DATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'User reviews cannot be submitted before release date';
    END IF;
END $$
DELIMITER ;

-- Testing:
# INSERT INTO user_reviews (feature_id, user_id, review_text, score, review_date, is_verified) VALUES 
# (103, 1, 'A film that made me reflect.', 3.5, '2025-04-22', True);
-- Error Code: 1644. User reviews cannot be submitted before release date


-- Rebranding a platform
DELIMITER $$
CREATE PROCEDURE RebrandPlatform(
    IN p_old_name VARCHAR(255),
    IN p_new_name VARCHAR(255)
)
BEGIN
    DECLARE platform_id_val INT;
    
    SELECT platform_id INTO platform_id_val 
    FROM platforms 
    WHERE platform_name = p_old_name;
    
    IF EXISTS (SELECT 1 FROM platforms WHERE platform_name = p_new_name) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'New platform name already exists';
    ELSE
        UPDATE platforms
        SET platform_name = p_new_name
        WHERE platform_id = platform_id_val;
    END IF;
END $$
DELIMITER ;

CALL RebrandPlatform('Netflix', 'Netflix Premium');

-- Verify if it works:
SELECT 
	p.platform_id,
	p.platform_name AS current_name
FROM platforms p
WHERE p.platform_name = 'Netflix Premium'
LIMIT 1;



-- Procedure to change critic's outlet
DELIMITER $$
CREATE PROCEDURE ChangeCriticOutlet(
    IN p_critic_author_id INT,
    IN p_new_outlet_id INT
)
BEGIN
    DECLARE old_outlet_id_val INT;
    
    SELECT outlet_id INTO old_outlet_id_val
    FROM critic_authors
    WHERE critic_author_id = p_critic_author_id;
    
    IF NOT EXISTS (SELECT 1 FROM outlets WHERE outlet_id = p_new_outlet_id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'New outlet does not exist';
    END IF;
    
    UPDATE critic_authors
    SET outlet_id = p_new_outlet_id
    WHERE critic_author_id = p_critic_author_id;
    
END $$
DELIMITER ;

-- state before
SELECT 
    ca.name AS critic_name, 
    o.name AS outlet_name
FROM critic_authors ca
JOIN outlets o ON ca.outlet_id = o.outlet_id
WHERE ca.critic_author_id = 12;

CALL ChangeCriticOutlet(12, 3);

-- Verify the change
SELECT 
	ca.name AS critic_name, 
    o.name AS outlet_name
FROM critic_authors ca
JOIN outlets o ON ca.outlet_id = o.outlet_id
WHERE ca.critic_author_id = 12;



-- Procedure that lets users edit their reviews
DELIMITER $$
CREATE PROCEDURE UpdateUserReview(
    IN p_user_id INT,
    IN p_feature_id INT,
    IN p_new_score DECIMAL(2,1),  -- Optional
    IN p_new_review_text TEXT      -- Optional
)
BEGIN
    IF NOT EXISTS (
        SELECT 1 
        FROM user_reviews 
        WHERE user_id = p_user_id 
          AND feature_id = p_feature_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Review does not exist';
    END IF;

    IF p_new_score IS NOT NULL AND p_new_score NOT IN (
        0.5, 1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0, 4.5, 5.0
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid score. Must be in 0.5 increments (e.g., 3.5)';
    END IF;

    UPDATE user_reviews
    SET 
        score = COALESCE(p_new_score, score),
        review_text = COALESCE(p_new_review_text, review_text),
        review_date = CURDATE()  -- Always set to current date
    WHERE 
        user_id = p_user_id 
        AND feature_id = p_feature_id;
END $$
DELIMITER ;

-- Update the score and text of user 55's review for feature 202
CALL UpdateUserReview(
    58,
    7,
    4.5,
    'This movie was amazing!'
);

-- Verify the change
SELECT * 
FROM user_reviews 
WHERE user_id = 58 AND feature_id = 7;


-- get_top_rated_movies_by_year
DELIMITER $$
CREATE PROCEDURE GetTopRatedMoviesByYear (
	IN p_year INT
)
BEGIN
	SELECT
		f.title,
		ROUND((si.sweetness + mc.melon_score) / 2, 0) AS avg_rating
	FROM features f
	JOIN sweetness_index si ON si.feature_id = f.feature_id
	JOIN melonmeter mc ON mc.feature_id = f.feature_id
	WHERE f.year = p_year
	AND LOWER(f.type) = 'movie'
	ORDER BY avg_rating DESC
	LIMIT 10;
END$$
DELIMITER ;

-- Example:
CALL GetTopRatedMoviesByYear (1962);