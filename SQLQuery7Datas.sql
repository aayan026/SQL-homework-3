INSERT INTO Publishers VALUES (1, 'Elm və Təhsil');
INSERT INTO Publishers VALUES (2, 'Qanun');
INSERT INTO Publishers VALUES (3, 'Nurlar');

INSERT INTO Authors VALUES (1, 'Fiodor Dostoyevski');
INSERT INTO Authors VALUES (2, 'George Orwell');
INSERT INTO Authors VALUES (3, 'J.K. Rowling');

INSERT INTO Books VALUES (1, 'Cinayət və Cəza', 430, 1, 1);
INSERT INTO Books VALUES (2, '1984', 328, 2, 2);
INSERT INTO Books VALUES (3, 'Harry Potter', 550, 3, 3);
INSERT INTO Books VALUES (4, 'Qardaşlar Karamazov', 830, 1, 1);
INSERT INTO Books VALUES (5, 'Heyvan Ferması', 112, 2, 2);

INSERT INTO Students VALUES (1, 'Aysel', 'Hüseynova');
INSERT INTO Students VALUES (2, 'Rauf', 'Məmmədov');
INSERT INTO Students VALUES (3, 'Zəhra', 'Quliyeva');

INSERT INTO Teachers VALUES (1, 'Kamran', 'Əliyev');
INSERT INTO Teachers VALUES (2, 'Nigar', 'Rüstəmova');

INSERT INTO Librarians VALUES (1, 'Günel');
INSERT INTO Librarians VALUES (2, 'Səbuhi');

INSERT INTO BookIssues VALUES (1, 1, 1, 'student', '2025-07-01', NULL, 1);
INSERT INTO BookIssues VALUES (2, 2, 1, 'student', '2025-07-05', '2025-07-20', 2);
INSERT INTO BookIssues VALUES (3, 2, 2, 'teacher', '2025-07-10', NULL, 1);
INSERT INTO BookIssues VALUES (4, 3, 2, 'student', '2025-06-25', NULL, 2);
INSERT INTO BookIssues VALUES (5, 3, 1, 'teacher', '2025-06-28', '2025-07-15', 1);
INSERT INTO BookIssues VALUES (6, 5, 3, 'student', '2025-07-10', NULL, 1);
