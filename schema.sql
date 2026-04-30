-- CS 450 Movie Database SQL Schema

-- Person
CREATE TABLE IF NOT EXISTS Person (
    PersonID INTEGER PRIMARY KEY AUTOINCREMENT,
    FirstName TEXT NOT NULL,
    LastName TEXT NOT NULL DEFAULT '',
    Role TEXT NOT NULL CHECK (Role IN ('Actor','Director','Both')),
    DOB TEXT,
    Nationality TEXT
);

-- Genre
CREATE TABLE IF NOT EXISTS Genre (
    GenreID INTEGER PRIMARY KEY AUTOINCREMENT,
    GenreName TEXT NOT NULL UNIQUE
);

-- Movie
CREATE TABLE IF NOT EXISTS Movie (
    MovieID INTEGER PRIMARY KEY AUTOINCREMENT,
    Title TEXT NOT NULL,
    Year INTEGER NOT NULL CHECK (Year <= 2026),
    Runtime INTEGER,
    Language TEXT,
    Country TEXT,
    Rating REAL CHECK (Rating >= 0.0 AND Rating <= 10.0),
    GenreID INTEGER REFERENCES Genre(GenreID),
    DirectorID INTEGER REFERENCES Person(PersonID),
    UNIQUE (Title, Year)
);

-- Award
CREATE TABLE IF NOT EXISTS Award (
    AwardID INTEGER PRIMARY KEY AUTOINCREMENT,
    AwardName TEXT NOT NULL,
    Category TEXT,
    AwardYear INTEGER CHECK (AwardYear <= 2026)
);

-- Acts_In
CREATE TABLE IF NOT EXISTS Acts_In (
    PersonID INTEGER NOT NULL REFERENCES Person(PersonID),
    MovieID INTEGER NOT NULL REFERENCES Movie(MovieID),
    RoleName TEXT,
    RoleType TEXT CHECK (RoleType IN ('Lead','Supporting','Cameo','Voice')),
    PRIMARY KEY (PersonID, MovieID)
);

-- Award_Link
CREATE TABLE IF NOT EXISTS Award_Link (
    AwardID INTEGER NOT NULL REFERENCES Award(AwardID),
    EntityType TEXT NOT NULL CHECK (EntityType IN ('Person','Movie')),
    EntityID INTEGER NOT NULL,
    PRIMARY KEY (AwardID, EntityType, EntityID)
);

-- Add data

INSERT INTO Genre (GenreName) VALUES
('Action'),('Drama'),('Sci-Fi'),('Comedy'),
('Thriller'),('Animation'),('Horror'),('Romance');

-- Directors
INSERT INTO Person (FirstName, LastName, Role, DOB, Nationality) VALUES
('Sam','Raimi','Director','1959-10-23','American'),
('Jon','Watts','Director','1981-06-28','American'),
('Anthony','Russo','Both','1970-02-03','American'),
('Christopher','Nolan','Director','1970-07-30','British'),
('Ridley','Scott','Director','1937-11-30','British'),
('Martin','Scorsese','Director','1942-11-17','American'),
('Denis','Villeneuve','Director','1967-10-03','Canadian'),
('James','Cameron','Director','1954-08-16','Canadian'),
('Greta','Gerwig','Director','1983-08-04','American'),
('Spike','Jonze','Director','1969-10-22','American'),
('Jordan','Peele','Director','1979-02-21','American'),
('Damien','Chazelle','Director','1985-01-19','American'),
('Lana','Wachowski','Director','1965-06-21','American');

-- Actors
INSERT INTO Person (FirstName, LastName, Role, DOB, Nationality) VALUES
('Tobey','Maguire','Actor','1975-06-27','American'),
('Tom','Holland','Actor','1996-06-01','British'),
('Robert','Downey Jr.','Both','1965-04-04','American'),
('Scarlett','Johansson','Actor','1984-11-22','American'),
('Christian','Bale','Actor','1974-01-30','British'),
('Leonardo','DiCaprio','Actor','1974-11-11','American'),
('Margot','Robbie','Actor','1990-07-02','Australian'),
('Zendaya','','Actor','1996-09-01','American'),
('Timothee','Chalamet','Actor','1995-12-27','American'),
('Russell','Crowe','Actor','1964-04-07','Australian'),
('Cate','Blanchett','Both','1969-05-14','Australian'),
('Ryan','Gosling','Actor','1980-11-12','Canadian'),
('Cillian','Murphy','Actor','1976-05-25','Irish'),
('Emily','Blunt','Actor','1983-02-23','British'),
('Matt','Damon','Actor','1970-10-08','American'),
('Anne','Hathaway','Actor','1982-11-12','American'),
('Keanu','Reeves','Actor','1964-09-02','Canadian'),
('Laurence','Fishburne','Actor','1961-07-30','American'),
('Joaquin','Phoenix','Actor','1974-10-28','American'),
('Daniel','Kaluuya','Actor','1989-02-24','British'),
('Emma','Stone','Actor','1988-11-06','American');

-- Movies (GenreID: 1=Action 2=Drama 3=Sci-Fi 4=Comedy 5=Thriller 6=Animation 7=Horror 8=Romance)
INSERT INTO Movie (Title, Year, Runtime, Language, Country, Rating, GenreID, DirectorID) VALUES
('Spider-Man',2002,121,'English','USA',7.4,1,1),
('Spider-Man 2',2004,127,'English','USA',7.5,1,1),
('Spider-Man: No Way Home',2021,148,'English','USA',8.2,1,2),
('Avengers: Endgame',2019,181,'English','USA',8.4,1,3),
('The Dark Knight',2008,152,'English','USA',9.0,5,4),
('Inception',2010,148,'English','USA',8.8,3,4),
('Gladiator',2000,155,'English','USA',8.5,1,5),
('The Wolf of Wall Street',2013,180,'English','USA',8.2,2,6),
('Dune',2021,155,'English','USA',8.0,3,7),
('Dune: Part Two',2024,166,'English','USA',8.5,3,7),
('Titanic',1997,194,'English','USA',7.9,2,8),
('Avatar',2009,162,'English','USA',7.9,3,8),
('Barbie',2023,114,'English','USA',6.9,4,9),
('Oppenheimer',2023,180,'English','USA',8.6,2,4),
('Interstellar',2014,169,'English','USA',8.7,3,4),
('The Matrix',1999,136,'English','USA',8.7,3,13),
('The Martian',2015,144,'English','USA',8.0,3,5),
('Her',2013,126,'English','USA',8.0,2,10),
('Get Out',2017,104,'English','USA',7.7,7,11),
('La La Land',2016,128,'English','USA',8.0,8,12);

-- Acts_In
INSERT INTO Acts_In (PersonID, MovieID, RoleName, RoleType) VALUES
(14,1,'Peter Parker','Lead'),
(14,2,'Peter Parker','Lead'),
(15,3,'Peter Parker','Lead'),
(16,3,'Tony Stark','Cameo'),
(15,4,'Peter Parker','Supporting'),
(16,4,'Tony Stark','Lead'),
(17,4,'Black Widow','Lead'),
(18,5,'Bruce Wayne','Lead'),
(19,6,'Cobb','Lead'),
(23,7,'Maximus','Lead'),
(24,7,'Lucilla','Supporting'),
(19,8,'Jordan Belfort','Lead'),
(20,8,'Naomi Lapaglia','Supporting'),
(21,9,'Chani','Supporting'),
(22,9,'Paul Atreides','Lead'),
(21,10,'Chani','Lead'),
(22,10,'Paul Atreides','Lead'),
(19,11,'Jack Dawson','Lead'),
(20,13,'Barbie','Lead'),
(25,13,'Ken','Lead'),
(26,14,'J. Robert Oppenheimer','Lead'),
(27,14,'Kitty Oppenheimer','Supporting'),
(28,15,'Cooper','Lead'),
(29,15,'Brand','Supporting'),
(30,16,'Neo','Lead'),
(31,16,'Morpheus','Supporting'),
(28,17,'Mark Watney','Lead'),
(32,18,'Theodore','Lead'),
(17,18,'Samantha','Voice'),
(33,19,'Chris Washington','Lead'),
(25,20,'Sebastian','Lead'),
(34,20,'Mia','Lead');

-- Award
INSERT INTO Award (AwardName, Category, AwardYear) VALUES
('Academy Awards','Best Picture',2009),
('Academy Awards','Best Director',2009),
('Academy Awards','Best Picture',2024),
('Golden Globes','Best Motion Picture',2022),
('Academy Awards','Best Actor',2014),
('Academy Awards','Best Actress',2024),
('BAFTA','Best Film',2009),
('Academy Awards','Best Picture',2001);

-- Award_Link
INSERT INTO Award_Link (AwardID, EntityType, EntityID) VALUES
(1,'Movie',11),
(2,'Person',3),
(3,'Movie',10),
(4,'Movie',3),
(5,'Person',19),
(6,'Person',20),
(7,'Movie',1),
(8,'Movie',1);
