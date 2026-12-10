USE FilmotekaDB;
GO

SELECT FilmID,Title,Director,ReleaseYear,Genre
FROM dbo.Film WHERE Genre=N'Фантастика' ORDER BY ReleaseYear DESC;

SELECT * FROM dbo.Film WHERE IsAvailable=1 ORDER BY Title;

SELECT i.IssueID,f.Title,
       c.LastName+N' '+c.FirstName AS Customer,
       l.LastName+N' '+l.FirstName AS Librarian,
       i.IssueDate,i.DueDate,i.ReturnDate
FROM dbo.FilmIssue i
JOIN dbo.Film f ON f.FilmID=i.FilmID
JOIN dbo.Customer c ON c.CustomerID=i.CustomerID
JOIN dbo.Librarian l ON l.LibrarianID=i.LibrarianID
ORDER BY i.IssueDate DESC;

SELECT i.IssueID,f.Title,c.LastName,c.FirstName,i.DueDate
FROM dbo.FilmIssue i
JOIN dbo.Film f ON f.FilmID=i.FilmID
JOIN dbo.Customer c ON c.CustomerID=i.CustomerID
WHERE i.ReturnDate IS NULL AND i.DueDate<CAST(GETDATE() AS DATE);

SELECT f.Title,COUNT(i.IssueID) AS IssueCount
FROM dbo.Film f LEFT JOIN dbo.FilmIssue i ON i.FilmID=f.FilmID
GROUP BY f.Title ORDER BY IssueCount DESC;

SELECT * FROM dbo.Customer WHERE RegistrationDate>='2025-02-01';
GO
