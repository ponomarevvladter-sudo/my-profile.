USE FilmotekaDB;
GO

INSERT dbo.Film(Title,Director,ReleaseYear,Genre,DurationMinutes,AgeRating)
VALUES (N'Новый фильм',N'Имя режиссёра',2024,N'Драма',110,N'12+');

INSERT dbo.Customer(LastName,FirstName,Phone,Email)
VALUES (N'Новая',N'Клиент',N'+7-999-111-22-33',N'new.customer@example.com');

INSERT dbo.Librarian(LastName,FirstName,MiddleName,Phone,HireDate)
VALUES (N'Новый',N'Сотрудник',N'Иванович',N'+7-999-111-22-34',CAST(GETDATE() AS DATE));


INSERT dbo.FilmIssue(FilmID,CustomerID,LibrarianID,IssueDate,DueDate,Notes)
VALUES (1,1,1,CAST(GETDATE() AS DATE),DATEADD(DAY,7,CAST(GETDATE() AS DATE)),N'Тестовая выдача');
GO
