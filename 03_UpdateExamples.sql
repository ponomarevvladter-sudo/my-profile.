USE FilmotekaDB;
GO
-- Изменение сведений о фильме
UPDATE dbo.Film SET Genre=N'Драма', DurationMinutes=143 WHERE FilmID=1;
-- Изменение контактных данных клиента
UPDATE dbo.Customer SET Email=N'updated@example.com' WHERE CustomerID=1;
-- Отметить возврат фильма
UPDATE dbo.FilmIssue SET ReturnDate=CAST(GETDATE() AS DATE), Notes=N'Возвращён'
WHERE IssueID=3 AND ReturnDate IS NULL;
-- Деактивация сотрудника без удаления истории выдач
UPDATE dbo.Librarian SET IsActive=0 WHERE LibrarianID=20;
GO
