--1. Write a function that returns a list of books with the minimum number of pages issued by a particular publisher.
--1. Müəyyən Publisher tərəfindən çap olunmuş minimum səhifəli kitabların siyahısını çıxaran funksiya yazın
CREATE FUNCTION GetMinPageBooksByPublisher (@PublisherID INT)
RETURNS TABLE
AS
RETURN
    SELECT Title, Pages
    FROM Books
    WHERE PublisherID = @PublisherID
      AND Pages = (
          SELECT MIN(Pages)
          FROM Books
          WHERE PublisherID = @PublisherID
      );

--2. Write a function that returns the names of publishers who have published books with an average number of pages greater than N. The average number of pages is passed through the parameter.
--2. Orta səhifə sayı N-dən çox səhifəli kitab çap edən Publisherlərin adını qaytaran funksiya yazın. N parameter olaraq göndərilir.
CREATE FUNCTION GetPublishersByAvgPage (@PageLimit INT)
RETURNS TABLE
AS
RETURN
    SELECT P.Name
    FROM Publishers P
    JOIN Books B ON B.PublisherID = P.PublisherID
    GROUP BY P.Name
    HAVING AVG(B.Pages) > @PageLimit;


--3. Write a function that returns the total sum of the pages of all the books in the library issued by the specified publisher.
--3. Müəyyən Publisher tərəfindən çap edilmiş bütün kitab səhifələrinin cəmini tapan və qaytaran funksiya yazın.
CREATE FUNCTION GetTotalPagesByPublisher (@PublisherID INT)
RETURNS INT
AS
BEGIN
    DECLARE @Total INT;
    SELECT @Total = SUM(Pages)
    FROM Books
    WHERE PublisherID = @PublisherID;
    RETURN ISNULL(@Total, 0);
END;

--4. Write a function that returns a list of names and surnames of all students who took books between the two specified dates.
--4. Müəyyən iki tarix aralığında kitab götürmüş Studentlərin ad və soyadını list şəklində qaytaran funksiya yazın.
CREATE FUNCTION GetStudentsBetweenDates (@StartDate DATE, @EndDate DATE)
RETURNS TABLE
AS
RETURN
    SELECT DISTINCT S.Name, S.Surname
    FROM BookIssues BI
    JOIN Students S ON BI.UserID = S.StudentID
    WHERE BI.UserType = 'student'
      AND BI.IssueDate BETWEEN @StartDate AND @EndDate;

--5. Write a function that returns a list of students who are currently working with the specified book of a certain author.
--5. Müəyyən kitabla hal hazırda işləyən bütün tələbələrin siyahısını qaytaran funksiya yazın.
CREATE FUNCTION GetStudentsWithActiveBookByAuthor (@AuthorID INT, @BookID INT)
RETURNS TABLE
AS
RETURN
    SELECT S.Name, S.Surname
    FROM BookIssues BI
    JOIN Students S ON BI.UserID = S.StudentID
    JOIN Books B ON BI.BookID = B.BookID
    WHERE BI.UserType = 'student'
      AND BI.ReturnDate IS NULL
      AND B.AuthorID = @AuthorID
      AND B.BookID = @BookID;

--6. Write a function that returns information about publishers whose total number of pages of books issued by them is greater than N.
--6. Çap etdiyi bütün səhifə cəmi N-dən böyük olan Publisherlər haqqında informasiya qaytaran funksiya yazın.
CREATE FUNCTION GetPublishersWithTotalPagesAbove (@PageLimit INT)
RETURNS TABLE
AS
RETURN
    SELECT P.PublisherID, P.Name, SUM(B.Pages) AS TotalPages
    FROM Publishers P
    JOIN Books B ON B.PublisherID = P.PublisherID
    GROUP BY P.PublisherID, P.Name
    HAVING SUM(B.Pages) > @PageLimit;

--7. Write a function that returns information about the most popular author among students and about the number of books of this author taken in the library.
--7.Studentlər arasında Ən popular avtor və onun götürülmüş kitablarının sayı haqqında informasiya verən funksiya yazın 
CREATE FUNCTION GetMostPopularAuthorByStudents ()
RETURNS TABLE
AS
RETURN
    SELECT TOP 1 A.Name AS AuthorName, COUNT(*) AS TakenCount
    FROM BookIssues BI
    JOIN Books B ON BI.BookID = B.BookID
    JOIN Authors A ON B.AuthorID = A.AuthorID
    WHERE BI.UserType = 'student'
    GROUP BY A.Name
    ORDER BY TakenCount DESC;

--8. Write a function that returns a list of books that were taken by both teachers and students.
--8. Studentlər və Teacherlər (hər ikisi) tərəfindən götürülmüş (ortaq - həm onlar həm bunlar) kitabların listini qaytaran funksiya yazın.
CREATE FUNCTION GetBooksTakenByBoth ()
RETURNS TABLE
AS
RETURN
    SELECT DISTINCT B.Title
    FROM Books B
    WHERE B.BookID IN (
        SELECT BookID FROM BookIssues WHERE UserType = 'student'
    )
    AND B.BookID IN (
        SELECT BookID FROM BookIssues WHERE UserType = 'teacher'
    );

--9. Write a function that returns the number of students who did not take books.
--9. Kitab götürməyən tələbələrin sayını qaytaran funksiya yazın.
CREATE FUNCTION GetStudentCountNoBooks ()
RETURNS INT
AS
BEGIN
    DECLARE @Count INT;
    SELECT @Count = COUNT(*)
    FROM Students
    WHERE StudentID NOT IN (
        SELECT UserID FROM BookIssues WHERE UserType = 'student'
    );
    RETURN @Count;
END;

--10. Write a function that returns a list of librarians and the number of books issued by each of them.
--10. Kitabxanaçılar və onların verdiyi kitabların sayını qaytaran funksiya yazın.

CREATE FUNCTION GetLibrariansWithIssuedCount ()
RETURNS TABLE
AS
RETURN
    SELECT L.Name, COUNT(*) AS IssuedCount
    FROM BookIssues BI
    JOIN Librarians L ON BI.LibrarianID = L.LibrarianID
    GROUP BY L.Name;
