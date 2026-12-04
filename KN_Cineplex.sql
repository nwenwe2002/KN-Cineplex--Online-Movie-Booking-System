DROP DATABASE IF EXISTS KN_Cineplex;
CREATE DATABASE KN_Cineplex
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;
USE KN_Cineplex;

CREATE TABLE Genre (
  genreID     INT AUTO_INCREMENT PRIMARY KEY,
  genreName   VARCHAR(100) NOT NULL,
  description VARCHAR(500)
);

CREATE TABLE Director (
  directorID   INT AUTO_INCREMENT PRIMARY KEY,
  directorName VARCHAR(150) NOT NULL,
  biography    TEXT
);

CREATE TABLE Movie (
  movieID     INT AUTO_INCREMENT PRIMARY KEY,
  adminID     INT,
  genreID     INT,
  directorID  INT,
  description TEXT,
  releaseDate DATE,
  duration    VARCHAR(20),
  posterName  VARCHAR(255),
  title       VARCHAR(255) NOT NULL,
  FOREIGN KEY (genreID)    REFERENCES Genre(genreID)       ON DELETE SET NULL,
  FOREIGN KEY (directorID) REFERENCES Director(directorID) ON DELETE SET NULL
);

CREATE TABLE Theatre (
  theatreID   INT AUTO_INCREMENT PRIMARY KEY,
  theatreName VARCHAR(150) NOT NULL
);

CREATE TABLE SeatType (
  seatTypeID   INT AUTO_INCREMENT PRIMARY KEY,
  seatTypeName VARCHAR(80)  NOT NULL,
  description  VARCHAR(255),
  price        DECIMAL(8,2) NOT NULL DEFAULT 12.00
);

CREATE TABLE Seat (
  seatID     INT AUTO_INCREMENT PRIMARY KEY,
  seatNumber VARCHAR(10) NOT NULL,
  `row`      VARCHAR(5)  NOT NULL,
  `column`   VARCHAR(5)  NOT NULL,
  theatreID  INT NOT NULL,
  seatTypeID INT NOT NULL,
  FOREIGN KEY (theatreID)  REFERENCES Theatre(theatreID)   ON DELETE CASCADE,
  FOREIGN KEY (seatTypeID) REFERENCES SeatType(seatTypeID) ON DELETE RESTRICT
);

CREATE TABLE Showtime (
  showtimeID INT AUTO_INCREMENT PRIMARY KEY,
  movieID    INT  NOT NULL,
  startTime  TIME NOT NULL,
  endTime    TIME,
  showDate   DATE NOT NULL,
  theatreID  INT  NOT NULL,
  FOREIGN KEY (movieID)   REFERENCES Movie(movieID)     ON DELETE CASCADE,
  FOREIGN KEY (theatreID) REFERENCES Theatre(theatreID) ON DELETE CASCADE
);

CREATE TABLE Customer (
  customerID    INT AUTO_INCREMENT PRIMARY KEY,
  customerName  VARCHAR(150) NOT NULL,
  customerEmail VARCHAR(200) NOT NULL UNIQUE,
  password      VARCHAR(255) NOT NULL,
  phoneno       VARCHAR(20)
);

CREATE TABLE Booking (
  bookingID         INT AUTO_INCREMENT PRIMARY KEY,
  bookingDate       DATE     NOT NULL,
  customerID        INT      NOT NULL,
  showtimeID        INT      NOT NULL,
  actualBookingDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (customerID) REFERENCES Customer(customerID) ON DELETE CASCADE,
  FOREIGN KEY (showtimeID) REFERENCES Showtime(showtimeID) ON DELETE CASCADE
);

CREATE TABLE BookingSeat (
  bookingSeatID INT AUTO_INCREMENT PRIMARY KEY,
  seatID        INT NOT NULL,
  bookingID     INT NOT NULL,
  FOREIGN KEY (seatID)    REFERENCES Seat(seatID)       ON DELETE CASCADE,
  FOREIGN KEY (bookingID) REFERENCES Booking(bookingID) ON DELETE CASCADE,
  UNIQUE KEY uq_bookseat (seatID, bookingID)
);

CREATE TABLE PaymentMethod (
  paymentMethodID   INT AUTO_INCREMENT PRIMARY KEY,
  paymentMethodName VARCHAR(100) NOT NULL,
  description       VARCHAR(255),
  paymentMethodAcc  VARCHAR(100),
  accountHolderName VARCHAR(150)
);

CREATE TABLE Payment (
  paymentID       INT AUTO_INCREMENT PRIMARY KEY,
  image           VARCHAR(255),
  paymentDate     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  paymentMethodID INT,
  customerID      INT NOT NULL,
  bookingID       INT NOT NULL,
  FOREIGN KEY (paymentMethodID) REFERENCES PaymentMethod(paymentMethodID) ON DELETE SET NULL,
  FOREIGN KEY (customerID)      REFERENCES Customer(customerID)           ON DELETE CASCADE,
  FOREIGN KEY (bookingID)       REFERENCES Booking(bookingID)             ON DELETE CASCADE
);

CREATE TABLE Feedback (
  feedbackID   INT AUTO_INCREMENT PRIMARY KEY,
  comment      TEXT    NOT NULL,
  rating       TINYINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
  feedbackDate DATE    NOT NULL,
  customerID   INT     NOT NULL,
  FOREIGN KEY (customerID) REFERENCES Customer(customerID) ON DELETE CASCADE
);

CREATE TABLE CastRole (
  castRoleID   INT AUTO_INCREMENT PRIMARY KEY,
  castRoleName VARCHAR(100) NOT NULL
);

CREATE TABLE `Cast` (
  castID   INT AUTO_INCREMENT PRIMARY KEY,
  castName VARCHAR(150) NOT NULL
);

CREATE TABLE MovieCast (
  moviecastID INT AUTO_INCREMENT PRIMARY KEY,
  movieID     INT NOT NULL,
  castID      INT NOT NULL,
  castRoleID  INT,
  FOREIGN KEY (movieID)    REFERENCES Movie(movieID)       ON DELETE CASCADE,
  FOREIGN KEY (castID)     REFERENCES `Cast`(castID)       ON DELETE CASCADE,
  FOREIGN KEY (castRoleID) REFERENCES CastRole(castRoleID) ON DELETE SET NULL
);

CREATE TABLE `Role` (
  roleID          INT AUTO_INCREMENT PRIMARY KEY,
  roleName        VARCHAR(80)  NOT NULL,
  roleDescription VARCHAR(255)
);

CREATE TABLE StaffMember (
  staffMemberID   INT AUTO_INCREMENT PRIMARY KEY,
  staffMemberName VARCHAR(150) NOT NULL,
  email           VARCHAR(200) NOT NULL UNIQUE,
  passwordHash    VARCHAR(255) NOT NULL,
  roleID          INT,
  FOREIGN KEY (roleID) REFERENCES `Role`(roleID) ON DELETE SET NULL
);

CREATE TABLE StaffMember_Booking (
  staffmember_BookingID INT AUTO_INCREMENT PRIMARY KEY,
  bookingID             INT NOT NULL,
  staffMemberID         INT NOT NULL,
  FOREIGN KEY (bookingID)     REFERENCES Booking(bookingID)         ON DELETE CASCADE,
  FOREIGN KEY (staffMemberID) REFERENCES StaffMember(staffMemberID) ON DELETE CASCADE
);

INSERT INTO Genre (genreName, description) VALUES
  ('Action',    'High-octane thrills and explosive sequences'),
  ('Comedy',    'Laugh-out-loud entertainment for all ages'),
  ('Drama',     'Emotional and thought-provoking storytelling'),
  ('Horror',    'Fear-inducing scares and suspense'),
  ('Sci-Fi',    'Futuristic worlds and scientific imagination'),
  ('Romance',   'Love stories that warm the heart'),
  ('Thriller',  'Edge-of-your-seat tension and mystery'),
  ('Animation', 'Animated stories for all audiences'),
  ('Adventure', 'Epic journeys and exploration'),
  ('Fantasy',   'Magical worlds and mythical creatures');

INSERT INTO Director (directorName, biography) VALUES
  ('Anthony & Joe Russo', 'Directors of Avengers: Endgame, Infinity War and Captain America films.'),
  ('James Cameron',       'Visionary director behind Titanic, Avatar and Aliens.'),
  ('Christopher Nolan',   'Director of The Dark Knight trilogy, Inception and Interstellar.'),
  ('Jon Favreau',         'Director of Iron Man and The Lion King.'),
  ('Jennifer Lee',        'Director of Frozen and co-director of Frozen II.'),
  ('Chris Columbus',      'Director of Harry Potter and the Sorcerer''s Stone and Chamber of Secrets.'),
  ('Sam Raimi',           'Director of Spider-Man trilogy and Doctor Strange in the Multiverse of Madness.');

INSERT INTO Theatre (theatreName) VALUES
  ('Theatre 1'),
  ('Theatre 2'),
  ('Theatre 3');

INSERT INTO SeatType (seatTypeName, description, price) VALUES
  ('Standard', 'Comfortable reclining seat',         6000.00),
  ('VIP',      'Luxury recliner with extra legroom', 9000.00);

INSERT INTO `Role` (roleName, roleDescription) VALUES
  ('Admin', 'Full system access'),
  ('Staff', 'Manage bookings');

INSERT INTO StaffMember (staffMemberName, email, passwordHash, roleID) VALUES
  ('KN Admin', 'admin@kncomplex.th', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 1);

INSERT INTO Movie (genreID, directorID, title, description, releaseDate, duration, posterName) VALUES

  
  (1, 1, 'Avengers: Endgame',
   'The Avengers assemble once more to reverse the actions of Thanos and restore balance to the universe.',
   '2026-01-05', '3h 01m', 'avengers-endgame.jpg'),

  (6, 2, 'Titanic',
   'A seventeen-year-old aristocrat falls in love with a kind but poor artist aboard the ill-fated R.M.S. Titanic.',
   '2026-01-10', '3h 14m', 'titanic.jpg'),

  (5, 3, 'Avatar',
   'A paraplegic Marine dispatched to the moon Pandora on a unique mission becomes torn between following orders and protecting the world he feels is his home.',
   '2026-01-15', '2h 42m', 'avatar.jpg'),

  (1, 1, 'Spider-Man: No Way Home',
   'With Spider-Man''s identity now revealed, Peter asks Doctor Strange for help. When a spell goes wrong, dangerous foes from other worlds start to appear.',
   '2026-01-20', '2h 28m', 'spiderman-no-way-home.jpg'),

  (8, 5, 'Frozen',
   'When the newly crowned Queen Elsa accidentally uses her power to turn things into ice, she sets off alone — and her sister Anna teams up with a mountain man to find her.',
   '2026-01-25', '1h 42m', 'frozen.jpg'),

  (10, 6, 'Harry Potter and the Sorcerer''s Stone',
   'An orphaned boy discovers on his 11th birthday that he is a wizard and is invited to attend Hogwarts School of Witchcraft and Wizardry.',
   '2026-02-01', '2h 32m', 'harry-potter.jpg'),

  (7, 7, 'The Dark Knight',
   'When a menace known as the Joker wreaks havoc and chaos on the people of Gotham, Batman must accept one of the greatest tests of his ability to fight injustice.',
   '2026-02-05', '2h 32m', 'dark-knight.jpg'),

  (9, 1, 'Jurassic World',
   'A new theme park, built on the original site of Jurassic Park, creates a genetically modified hybrid dinosaur that escapes and wreaks havoc.',
   '2026-02-10', '2h 04m', 'jurassic-world.jpg'),

  (1, 1, 'Furious 7',
   'Deckard Shaw seeks revenge against Dominic Toretto and his family for the death of his brother.',
   '2026-02-15', '2h 17m', 'furious-7.jpg'),

  (8, 5, 'The Lion King',
   'Lion prince Simba and his father are targeted by his wicked uncle, who wants to ascend the throne himself.',
   '2026-02-20', '1h 58m', 'lion-king.jpg'),

  (1, 1, 'Black Panther',
   'T''Challa, heir to the hidden but advanced kingdom of Wakanda, must step forward to lead his people into a new future and confront a challenger from his country''s past.',
   '2026-02-25', '2h 14m', 'black-panther.jpg'),

  (8, 5, 'Inside Out',
   'After young Riley is uprooted from her Midwest life and moved to San Francisco, her emotions — Joy, Fear, Anger, Disgust and Sadness — conflict on how best to navigate a new city.',
   '2026-03-01', '1h 35m', 'inside-out.jpg'),

  (8, 5, 'Toy Story 4',
   'When a new toy called Forky joins Woody and the gang, a road trip alongside old and new friends reveals how big the world can be for a toy.',
   '2026-03-05', '1h 40m', 'toy-story-4.jpg'),

  (1, 1, 'Doctor Strange in the Multiverse of Madness',
   'Doctor Strange teams up with a mysterious new ally who has the ability to travel between multiverses to face a powerful enemy.',
   '2026-03-10', '2h 06m', 'doctor-strange-2.jpg'),

  (2, 5, 'Barbie',
   'Barbie and Ken leave Barbieland for the real world after a series of existential crises. What they discover changes everything.',
   '2026-03-15', '1h 54m', 'barbie.jpg'),

  
  (7, 7, 'Oppenheimer',
   'The story of American scientist J. Robert Oppenheimer and his role in the development of the atomic bomb during World War II.',
   '2026-07-01', '3h 00m', 'oppenheimer.jpg'),

  (4, 4, 'Train to Busan',
   'While a zombie virus breaks out in South Korea, passengers struggle to survive on the KTX train from Seoul to Busan.',
   '2026-07-15', '1h 58m', 'train-to-busan.jpg'),

  (3, 2, 'Parasite',
   'Greed and class discrimination threaten the newly formed symbiotic relationship between the wealthy Park family and the destitute Kim clan.',
   '2026-08-01', '2h 12m', 'parasite.jpg'),

  (6, 2, 'Your Name',
   'Two strangers find themselves linked in a bizarre way. When a connection forms, will distance be the only thing to keep them apart?',
   '2026-08-15', '1h 46m', 'your-name.jpg'),

  (1, 1, 'Everything Everywhere All at Once',
   'An aging Chinese immigrant is swept up in an insane adventure in which she alone can save existence by exploring other universes.',
   '2026-09-01', '2h 19m', 'eeaao.jpg'),

  (5, 3, 'Interstellar',
   'A team of explorers travel through a wormhole in space in an attempt to ensure humanity''s survival.',
   '2026-09-15', '2h 49m', 'interstellar.jpg'),

  (1, 1, 'The Avengers',
   'Earth''s mightiest heroes must come together and learn to fight as a team to stop Loki and his alien army from enslaving humanity.',
   '2026-10-01', '2h 23m', 'the-avengers.jpg'),

  (8, 5, 'Coco',
   'Aspiring musician Miguel, confronted with his family''s ban on music, enters the Land of the Dead to find his great-great-grandfather.',
   '2026-10-15', '1h 45m', 'coco.jpg'),

  (4, 4, 'The Conjuring',
   'Paranormal investigators Ed and Lorraine Warren work to help a family terrorised by a dark presence in their farmhouse.',
   '2026-11-01', '1h 52m', 'the-conjuring.jpg'),

  (1, 7, 'John Wick',
   'An ex-hitman comes out of retirement to track down the gangsters that took everything from him.',
   '2026-11-15', '1h 41m', 'john-wick.jpg'),

  (7, 1, 'Mission: Impossible – Fallout',
   'Ethan Hunt and his IMF team race against time after a mission goes wrong.',
   '2026-12-01', '2h 27m', 'mission-impossible-fallout.jpg'),

  (3, 2, 'Schindler''s List',
   'In German-occupied Poland during World War II, industrialist Oskar Schindler gradually becomes concerned for his Jewish workforce.',
   '2026-12-20', '3h 15m', 'schindlers-list.jpg');

INSERT INTO CastRole (castRoleName) VALUES ('Lead'), ('Supporting'), ('Villain');

INSERT INTO `Cast` (castName) VALUES
  ('Robert Downey Jr.'), ('Chris Evans'),    ('Scarlett Johansson'), ('Leonardo DiCaprio'),
  ('Kate Winslet'),      ('Tom Holland'),    ('Zendaya'),            ('Christian Bale'),
  ('Heath Ledger'),      ('Chadwick Boseman'),('Margot Robbie'),     ('Cillian Murphy');

INSERT INTO MovieCast (movieID, castID, castRoleID) VALUES
  (1,1,1),(1,2,2),(1,3,2),
  (2,4,1),(2,5,2),
  (6,5,2),
  (4,6,1),(4,7,2),
  (7,8,1),(7,9,3),
  (11,10,1),
  (15,11,1),
  (16,12,1);

INSERT INTO Seat (seatNumber, `row`, `column`, theatreID, seatTypeID)
SELECT CONCAT(r,c), r, CAST(c AS CHAR), 1,
  CASE WHEN r IN('A','B') THEN 2 ELSE 1 END
FROM
  (SELECT 'A' r UNION SELECT 'B' UNION SELECT 'C' UNION SELECT 'D'
   UNION SELECT 'E' UNION SELECT 'F' UNION SELECT 'G' UNION SELECT 'H') AS seat_rows,
  (SELECT  1 c UNION SELECT  2 UNION SELECT  3 UNION SELECT  4 UNION SELECT  5
   UNION SELECT  6 UNION SELECT  7 UNION SELECT  8 UNION SELECT  9 UNION SELECT 10
   UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15) AS seat_cols;

INSERT INTO Seat (seatNumber, `row`, `column`, theatreID, seatTypeID)
SELECT CONCAT(r,c), r, CAST(c AS CHAR), 2, 1
FROM
  (SELECT 'A' r UNION SELECT 'B' UNION SELECT 'C' UNION SELECT 'D'
   UNION SELECT 'E' UNION SELECT 'F' UNION SELECT 'G') AS seat_rows,
  (SELECT  1 c UNION SELECT  2 UNION SELECT  3 UNION SELECT  4
   UNION SELECT  5 UNION SELECT  6 UNION SELECT  7 UNION SELECT  8
   UNION SELECT  9 UNION SELECT 10 UNION SELECT 11 UNION SELECT 12 UNION SELECT 13) AS seat_cols;

INSERT INTO Seat (seatNumber, `row`, `column`, theatreID, seatTypeID)
SELECT CONCAT(r,c), r, CAST(c AS CHAR), 3,
  CASE WHEN r='A' THEN 2 ELSE 1 END
FROM
  (SELECT 'A' r UNION SELECT 'B' UNION SELECT 'C'
   UNION SELECT 'D' UNION SELECT 'E' UNION SELECT 'F') AS seat_rows,
  (SELECT  1 c UNION SELECT  2 UNION SELECT  3 UNION SELECT  4
   UNION SELECT  5 UNION SELECT  6 UNION SELECT  7 UNION SELECT  8
   UNION SELECT  9 UNION SELECT 10 UNION SELECT 11 UNION SELECT 12 UNION SELECT 13) AS seat_cols;

INSERT INTO Showtime (movieID, theatreID, showDate, startTime, endTime)
SELECT m.movieID, 1, DATE_ADD(CURDATE(), INTERVAL n.day DAY), t.startTime, ADDTIME(t.startTime, '02:00:00')
FROM Movie m
JOIN (SELECT 0 day UNION SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10 UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20 UNION SELECT 21 UNION SELECT 22 UNION SELECT 23 UNION SELECT 24 UNION SELECT 25 UNION SELECT 26 UNION SELECT 27 UNION SELECT 28 UNION SELECT 29) n
JOIN (
  SELECT 'Avengers: Endgame'       AS mtitle, '09:00:00' AS startTime UNION ALL
  SELECT 'Avengers: Endgame',                 '15:00:00' UNION ALL
  SELECT 'Spider-Man: No Way Home',           '10:30:00' UNION ALL
  SELECT 'Spider-Man: No Way Home',           '16:30:00' UNION ALL
  SELECT 'Frozen',                            '12:00:00' UNION ALL
  SELECT 'Frozen',                            '18:00:00' UNION ALL
  SELECT 'The Lion King',                     '13:30:00' UNION ALL
  SELECT 'The Lion King',                     '19:30:00' UNION ALL
  SELECT 'Toy Story 4',                       '14:00:00' UNION ALL
  SELECT 'Toy Story 4',                       '21:00:00'
) t ON m.title = t.mtitle
WHERE m.releaseDate <= CURDATE()
AND DATE_ADD(CURDATE(), INTERVAL n.day DAY) <= '2026-07-30';

INSERT INTO Showtime (movieID, theatreID, showDate, startTime, endTime)
SELECT m.movieID, 2, DATE_ADD(CURDATE(), INTERVAL n.day DAY), t.startTime, ADDTIME(t.startTime, '02:00:00')
FROM Movie m
JOIN (SELECT 0 day UNION SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10 UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20 UNION SELECT 21 UNION SELECT 22 UNION SELECT 23 UNION SELECT 24 UNION SELECT 25 UNION SELECT 26 UNION SELECT 27 UNION SELECT 28 UNION SELECT 29) n
JOIN (
  SELECT 'Titanic'                                            AS mtitle, '09:00:00' AS startTime UNION ALL
  SELECT 'Titanic',                                                       '15:00:00' UNION ALL
  SELECT 'Harry Potter and the Sorcerer''s Stone',                        '10:30:00' UNION ALL
  SELECT 'Harry Potter and the Sorcerer''s Stone',                        '16:30:00' UNION ALL
  SELECT 'Jurassic World',                                                '12:00:00' UNION ALL
  SELECT 'Jurassic World',                                                '18:00:00' UNION ALL
  SELECT 'Black Panther',                                                 '13:30:00' UNION ALL
  SELECT 'Black Panther',                                                 '19:30:00' UNION ALL
  SELECT 'Doctor Strange in the Multiverse of Madness',                   '14:00:00' UNION ALL
  SELECT 'Doctor Strange in the Multiverse of Madness',                   '21:00:00'
) t ON m.title = t.mtitle
WHERE m.releaseDate <= CURDATE()
AND DATE_ADD(CURDATE(), INTERVAL n.day DAY) <= '2026-07-30';

INSERT INTO Showtime (movieID, theatreID, showDate, startTime, endTime)
SELECT m.movieID, 3, DATE_ADD(CURDATE(), INTERVAL n.day DAY), t.startTime, ADDTIME(t.startTime, '02:00:00')
FROM Movie m
JOIN (SELECT 0 day UNION SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10 UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20 UNION SELECT 21 UNION SELECT 22 UNION SELECT 23 UNION SELECT 24 UNION SELECT 25 UNION SELECT 26 UNION SELECT 27 UNION SELECT 28 UNION SELECT 29) n
JOIN (
  SELECT 'Avatar'          AS mtitle, '09:00:00' AS startTime UNION ALL
  SELECT 'Avatar',                    '15:00:00' UNION ALL
  SELECT 'The Dark Knight',           '10:30:00' UNION ALL
  SELECT 'The Dark Knight',           '16:30:00' UNION ALL
  SELECT 'Furious 7',                 '12:00:00' UNION ALL
  SELECT 'Furious 7',                 '18:00:00' UNION ALL
  SELECT 'Inside Out',                '13:30:00' UNION ALL
  SELECT 'Inside Out',                '19:30:00' UNION ALL
  SELECT 'Barbie',                    '14:00:00' UNION ALL
  SELECT 'Barbie',                    '21:00:00'
) t ON m.title = t.mtitle
WHERE m.releaseDate <= CURDATE()
AND DATE_ADD(CURDATE(), INTERVAL n.day DAY) <= '2026-07-30';

INSERT INTO PaymentMethod (paymentMethodName, description) VALUES
  ('KBZ Pay',             'KBZ Bank mobile payment'),
  ('Wave Money',          'Wave Pay mobile transfer'),
  ('CB Pay',              'CB Bank mobile payment'),
  ('Screenshot / Transfer','Customer uploads payment screenshot'),
  ('Cash at Counter',     'Pay at the cinema box office');
INSERT INTO Showtime (movieID, theatreID, showDate, startTime, endTime)
SELECT movieID, theatreID, DATE_ADD(showDate, INTERVAL n.day DAY), startTime, endTime
FROM Showtime
CROSS JOIN (
  SELECT 1 day UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5
  UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
  UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15
  UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20
  UNION SELECT 21 UNION SELECT 22 UNION SELECT 23 UNION SELECT 24 UNION SELECT 25
  UNION SELECT 26 UNION SELECT 27 UNION SELECT 28 UNION SELECT 29 UNION SELECT 30
  UNION SELECT 31 UNION SELECT 32 UNION SELECT 33 UNION SELECT 34 UNION SELECT 35
  UNION SELECT 36 UNION SELECT 37
) n
WHERE showDate = '2026-06-23'
AND DATE_ADD('2026-06-23', INTERVAL n.day DAY) <= '2026-07-30';