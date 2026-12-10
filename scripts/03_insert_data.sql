USE LibraryDB;

INSERT INTO genres(genre_name)
VALUES('Romance'),
      ('Horror'),
      ('Thriller'),
      ('Fantasy'),
      ('BL'),
	  ('Comedy'),
	  ('Slice of life'),
	  ('Dystopian');
SELECT * FROM genres;

INSERT INTO books(title, author, genre_id)
VAlUES('No greater sin', 'Ao3', 5),
      ('Marrying the Matchmaker', 'Jody Hedlund', 1),
	  ('A Man Called Ove', 'Fredrik Backman', 7),
	  ('The Hunger Games', 'Suzanne Collins', 8),
	  ('Norwegian Wood', 'Haruki Murakami', 1),
	  ('The Shining','Stephen King', 2),
	  ('Fourth Wing','Rebecca Yarros', 4),
	  ('Shadow and Bone','Leigh Bardugo', 4),
	  ('And Then There Were None','Agatha Christie', 3),
	  ('Six of Crows','Leigh Bardugo', 4),
	  ('Skippy Dies','Paul Murray', 6),
	  ('Hyperbole and a Half','Allie Brosh', 6),
	  ('The Silent Patient','Alex Michaelides',3),
	  ('Not Quite Dead Yet','Holly Jackson', 3),
	  ('Twisted Lies', 'Ana Huang', 1),
	  ('Untamed', 'Wattpad', 1),
	  ('1984','George Orwell', 8),
	  ('Before the Coffee Gets Cold','Toshikazu Kawaguchi',7);        
SELECT * FROM books;

INSERT INTO members(name, join_date)
VALUES('Christopher', '2024-04-22'),
      ('Thee', '2024-11-05'),
	  ('Peach', '2025-07-18'),
	  ('Ava', '2025-09-08'),
	  ('Mikasa', '2026-01-26'),
	  ('Paul', '2024-02-10'),
	  ('Katherine', '2024-10-11'),
	  ('Phuwin', '2026-03-15'),
	  ('William', '2025-12-30'),
	  ('Joong', '2025-02-27'),
	  ('Levi', '2026-11-02'),
	  ('Robin','2025-10-06'),
	  ('Saiki','2024-03-10'),
	  ('Thame', '2025-05-17'),
	  ('Force', '2026-08-18');
SELECT * FROM members;

INSERT INTO loans(issue_date, due_date, return_date, book_id, member_id)
VALUES('2026-03-10','2026-03-24','2026-04-02',9,5),
      ('2024-03-05','2024-03-19','2024-03-17',15,6),
	  ('2025-11-10','2025-11-24','2025-12-01',7,12),
	  ('2026-09-12','2026-09-26','2026-09-26', 2,15),
	  ('2024-05-15','2024-05-29','2024-05-28', 10, 1),
	  ('2024-12-02','2024-12-16','2024-12-16', 5,2),
	  ('2026-12-01','2026-12-15',NULL,17, 9),
	  ('2026-11-14','2026-11-28',NULL, 1,11);
SELECT * FROM loans;

INSERT INTO fines(amount, paid_status, loan_id)
VALUES(90, 'Paid', 1),
      (70, 'Paid', 3),
	  (120, 'Pending',8);
SELECT * FROM fines;
