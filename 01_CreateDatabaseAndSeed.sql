
IF DB_ID(N'FilmotekaDB') IS NULL
    CREATE DATABASE FilmotekaDB;
GO
USE FilmotekaDB;
GO

IF OBJECT_ID('dbo.FilmIssue','U') IS NOT NULL DROP TABLE dbo.FilmIssue;
IF OBJECT_ID('dbo.AppUser','U') IS NOT NULL DROP TABLE dbo.AppUser;
IF OBJECT_ID('dbo.Librarian','U') IS NOT NULL DROP TABLE dbo.Librarian;
IF OBJECT_ID('dbo.Customer','U') IS NOT NULL DROP TABLE dbo.Customer;
IF OBJECT_ID('dbo.Film','U') IS NOT NULL DROP TABLE dbo.Film;
GO

CREATE TABLE dbo.Film (
    FilmID INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(150) NOT NULL,
    Director NVARCHAR(120) NOT NULL,
    ReleaseYear SMALLINT NOT NULL CHECK (ReleaseYear BETWEEN 1888 AND 2100),
    Genre NVARCHAR(60) NOT NULL,
    DurationMinutes SMALLINT NOT NULL CHECK (DurationMinutes > 0),
    AgeRating NVARCHAR(10) NOT NULL,
    IsAvailable BIT NOT NULL CONSTRAINT DF_Film_Available DEFAULT 1
);
CREATE TABLE dbo.Customer (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    LastName NVARCHAR(60) NOT NULL,
    FirstName NVARCHAR(60) NOT NULL,
    Phone NVARCHAR(25) NOT NULL UNIQUE,
    Email NVARCHAR(120) NULL UNIQUE,
    RegistrationDate DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE)
);
CREATE TABLE dbo.Librarian (
    LibrarianID INT IDENTITY(1,1) PRIMARY KEY,
    LastName NVARCHAR(60) NOT NULL,
    FirstName NVARCHAR(60) NOT NULL,
    MiddleName NVARCHAR(60) NULL,
    Phone NVARCHAR(25) NOT NULL UNIQUE,
    HireDate DATE NOT NULL,
    IsActive BIT NOT NULL DEFAULT 1
);
CREATE TABLE dbo.AppUser (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    Login NVARCHAR(50) NOT NULL UNIQUE,
    PasswordHash CHAR(64) NOT NULL,
    DisplayName NVARCHAR(100) NOT NULL,
    UserRole NVARCHAR(20) NOT NULL DEFAULT N'Пользователь',
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
CREATE TABLE dbo.FilmIssue (
    IssueID INT IDENTITY(1,1) PRIMARY KEY,
    FilmID INT NOT NULL,
    CustomerID INT NOT NULL,
    LibrarianID INT NOT NULL,
    IssueDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    ReturnDate DATE NULL,
    Notes NVARCHAR(250) NULL,
    CONSTRAINT FK_Issue_Film FOREIGN KEY (FilmID) REFERENCES dbo.Film(FilmID),
    CONSTRAINT FK_Issue_Customer FOREIGN KEY (CustomerID) REFERENCES dbo.Customer(CustomerID),
    CONSTRAINT FK_Issue_Librarian FOREIGN KEY (LibrarianID) REFERENCES dbo.Librarian(LibrarianID),
    CONSTRAINT CK_Issue_Dates CHECK (DueDate >= IssueDate AND (ReturnDate IS NULL OR ReturnDate >= IssueDate))
);
GO
CREATE INDEX IX_Film_Title ON dbo.Film(Title);
CREATE INDEX IX_Issue_DueDate ON dbo.FilmIssue(DueDate);
GO


INSERT dbo.Film (Title,Director,ReleaseYear,Genre,DurationMinutes,AgeRating,IsAvailable) VALUES
(N'Побег из Шоушенка',N'Фрэнк Дарабонт',1994,N'Драма',142,N'16+',1),
(N'Крёстный отец',N'Фрэнсис Форд Коппола',1972,N'Криминал',175,N'18+',1),
(N'Тёмный рыцарь',N'Кристофер Нолан',2008,N'Боевик',152,N'16+',1),
(N'Форрест Гамп',N'Роберт Земекис',1994,N'Драма',142,N'12+',1),
(N'Начало',N'Кристофер Нолан',2010,N'Фантастика',148,N'12+',1),
(N'Матрица',N'Лана и Лилли Вачовски',1999,N'Фантастика',136,N'16+',1),
(N'Интерстеллар',N'Кристофер Нолан',2014,N'Фантастика',169,N'12+',1),
(N'Зелёная миля',N'Фрэнк Дарабонт',1999,N'Драма',189,N'16+',1),
(N'Гладиатор',N'Ридли Скотт',2000,N'Исторический',155,N'16+',1),
(N'Титаник',N'Джеймс Кэмерон',1997,N'Мелодрама',194,N'12+',1),
(N'Список Шиндлера',N'Стивен Спилберг',1993,N'Исторический',195,N'16+',1),
(N'Властелин колец: Братство кольца',N'Питер Джексон',2001,N'Фэнтези',178,N'12+',1),
(N'Властелин колец: Две крепости',N'Питер Джексон',2002,N'Фэнтези',179,N'12+',1),
(N'Властелин колец: Возвращение короля',N'Питер Джексон',2003,N'Фэнтези',201,N'12+',1),
(N'Пираты Карибского моря',N'Гор Вербински',2003,N'Приключения',143,N'12+',1),
(N'Назад в будущее',N'Роберт Земекис',1985,N'Фантастика',116,N'12+',1),
(N'Унесённые призраками',N'Хаяо Миядзаки',2001,N'Анимация',125,N'6+',1),
(N'Паразиты',N'Пон Джун-хо',2019,N'Триллер',132,N'18+',1),
(N'Джокер',N'Тодд Филлипс',2019,N'Драма',122,N'18+',1),
(N'Дюна',N'Дени Вильнёв',2021,N'Фантастика',155,N'12+',1);

INSERT dbo.Customer (LastName,FirstName,Phone,Email,RegistrationDate) VALUES
(N'Иванов',N'Иван',N'+7-900-000-00-01',N'ivanov@example.com','2025-01-10'),
(N'Петрова',N'Анна',N'+7-900-000-00-02',N'petrova@example.com','2025-01-12'),
(N'Сидоров',N'Павел',N'+7-900-000-00-03',N'sidorov@example.com','2025-01-15'),
(N'Смирнова',N'Мария',N'+7-900-000-00-04',N'smirnova@example.com','2025-01-18'),
(N'Кузнецов',N'Дмитрий',N'+7-900-000-00-05',N'kuznetsov@example.com','2025-01-20'),
(N'Попова',N'Елена',N'+7-900-000-00-06',N'popova@example.com','2025-02-01'),
(N'Васильев',N'Артём',N'+7-900-000-00-07',N'vasiliev@example.com','2025-02-05'),
(N'Соколова',N'Ольга',N'+7-900-000-00-08',N'sokolova@example.com','2025-02-08'),
(N'Михайлов',N'Никита',N'+7-900-000-00-09',N'mikhailov@example.com','2025-02-11'),
(N'Фёдорова',N'Ирина',N'+7-900-000-00-10',N'fedorova@example.com','2025-02-14'),
(N'Морозов',N'Егор',N'+7-900-000-00-11',N'morozov@example.com','2025-02-17'),
(N'Волкова',N'Дарья',N'+7-900-000-00-12',N'volkova@example.com','2025-02-20'),
(N'Алексеев',N'Максим',N'+7-900-000-00-13',N'alekseev@example.com','2025-03-01'),
(N'Лебедева',N'Полина',N'+7-900-000-00-14',N'lebedeva@example.com','2025-03-04'),
(N'Семёнов',N'Кирилл',N'+7-900-000-00-15',N'semenov@example.com','2025-03-07'),
(N'Егорова',N'Алина',N'+7-900-000-00-16',N'egorova@example.com','2025-03-10'),
(N'Павлов',N'Роман',N'+7-900-000-00-17',N'pavlov@example.com','2025-03-13'),
(N'Козлова',N'София',N'+7-900-000-00-18',N'kozlova@example.com','2025-03-16'),
(N'Степанов',N'Марк',N'+7-900-000-00-19',N'stepanov@example.com','2025-03-19'),
(N'Николаева',N'Виктория',N'+7-900-000-00-20',N'nikolaeva@example.com','2025-03-22');

INSERT dbo.Librarian (LastName,FirstName,MiddleName,Phone,HireDate,IsActive) VALUES
(N'Орлова',N'Екатерина',N'Сергеевна',N'+7-901-000-00-01','2021-02-01',1),
(N'Соколов',N'Андрей',N'Игоревич',N'+7-901-000-00-02','2021-05-10',1),
(N'Морозова',N'Наталья',N'Павловна',N'+7-901-000-00-03','2022-01-15',1),
(N'Волков',N'Денис',N'Олегович',N'+7-901-000-00-04','2022-03-20',1),
(N'Кузьмина',N'Татьяна',N'Ивановна',N'+7-901-000-00-05','2022-06-01',1),
(N'Фёдоров',N'Алексей',N'Романович',N'+7-901-000-00-06','2022-09-12',1),
(N'Павлова',N'Марина',N'Андреевна',N'+7-901-000-00-07','2023-01-09',1),
(N'Семёнов',N'Илья',N'Дмитриевич',N'+7-901-000-00-08','2023-02-14',1),
(N'Никитина',N'Оксана',N'Владимировна',N'+7-901-000-00-09','2023-04-03',1),
(N'Егоров',N'Михаил',N'Петрович',N'+7-901-000-00-10','2023-06-17',1),
(N'Александрова',N'Юлия',N'Максимовна',N'+7-901-000-00-11','2023-08-21',1),
(N'Григорьев',N'Пётр',N'Сергеевич',N'+7-901-000-00-12','2023-10-02',1),
(N'Романова',N'Вера',N'Алексеевна',N'+7-901-000-00-13','2024-01-11',1),
(N'Белов',N'Константин',N'Ильич',N'+7-901-000-00-14','2024-02-19',1),
(N'Зайцева',N'Людмила',N'Олеговна',N'+7-901-000-00-15','2024-03-25',1),
(N'Комаров',N'Георгий',N'Николаевич',N'+7-901-000-00-16','2024-04-08',1),
(N'Борисова',N'Анастасия',N'Денисовна',N'+7-901-000-00-17','2024-05-13',1),
(N'Тихонов',N'Владимир',N'Евгеньевич',N'+7-901-000-00-18','2024-06-24',1),
(N'Калинина',N'Светлана',N'Михайловна',N'+7-901-000-00-19','2024-08-05',1),
(N'Данилов',N'Арсений',N'Викторович',N'+7-901-000-00-20','2024-09-16',1);

INSERT dbo.AppUser (Login,PasswordHash,DisplayName,UserRole) VALUES
(N'admin',CONVERT(VARCHAR(64),HASHBYTES('SHA2_256',CONVERT(VARCHAR(4000),'Admin123!')),2),N'Администратор',N'Администратор'),
(N'user01',CONVERT(VARCHAR(64),HASHBYTES('SHA2_256',CONVERT(VARCHAR(4000),'User123!')),2),N'Пользователь 01',N'Пользователь'),
(N'user02',CONVERT(VARCHAR(64),HASHBYTES('SHA2_256',CONVERT(VARCHAR(4000),'User123!')),2),N'Пользователь 02',N'Пользователь'),
(N'user03',CONVERT(VARCHAR(64),HASHBYTES('SHA2_256',CONVERT(VARCHAR(4000),'User123!')),2),N'Пользователь 03',N'Пользователь'),
(N'user04',CONVERT(VARCHAR(64),HASHBYTES('SHA2_256',CONVERT(VARCHAR(4000),'User123!')),2),N'Пользователь 04',N'Пользователь'),
(N'user05',CONVERT(VARCHAR(64),HASHBYTES('SHA2_256',CONVERT(VARCHAR(4000),'User123!')),2),N'Пользователь 05',N'Пользователь'),
(N'user06',CONVERT(VARCHAR(64),HASHBYTES('SHA2_256',CONVERT(VARCHAR(4000),'User123!')),2),N'Пользователь 06',N'Пользователь'),
(N'user07',CONVERT(VARCHAR(64),HASHBYTES('SHA2_256',CONVERT(VARCHAR(4000),'User123!')),2),N'Пользователь 07',N'Пользователь'),
(N'user08',CONVERT(VARCHAR(64),HASHBYTES('SHA2_256',CONVERT(VARCHAR(4000),'User123!')),2),N'Пользователь 08',N'Пользователь'),
(N'user09',CONVERT(VARCHAR(64),HASHBYTES('SHA2_256',CONVERT(VARCHAR(4000),'User123!')),2),N'Пользователь 09',N'Пользователь'),
(N'user10',CONVERT(VARCHAR(64),HASHBYTES('SHA2_256',CONVERT(VARCHAR(4000),'User123!')),2),N'Пользователь 10',N'Пользователь'),
(N'user11',CONVERT(VARCHAR(64),HASHBYTES('SHA2_256',CONVERT(VARCHAR(4000),'User123!')),2),N'Пользователь 11',N'Пользователь'),
(N'user12',CONVERT(VARCHAR(64),HASHBYTES('SHA2_256',CONVERT(VARCHAR(4000),'User123!')),2),N'Пользователь 12',N'Пользователь'),
(N'user13',CONVERT(VARCHAR(64),HASHBYTES('SHA2_256',CONVERT(VARCHAR(4000),'User123!')),2),N'Пользователь 13',N'Пользователь'),
(N'user14',CONVERT(VARCHAR(64),HASHBYTES('SHA2_256',CONVERT(VARCHAR(4000),'User123!')),2),N'Пользователь 14',N'Пользователь'),
(N'user15',CONVERT(VARCHAR(64),HASHBYTES('SHA2_256',CONVERT(VARCHAR(4000),'User123!')),2),N'Пользователь 15',N'Пользователь'),
(N'user16',CONVERT(VARCHAR(64),HASHBYTES('SHA2_256',CONVERT(VARCHAR(4000),'User123!')),2),N'Пользователь 16',N'Пользователь'),
(N'user17',CONVERT(VARCHAR(64),HASHBYTES('SHA2_256',CONVERT(VARCHAR(4000),'User123!')),2),N'Пользователь 17',N'Пользователь'),
(N'user18',CONVERT(VARCHAR(64),HASHBYTES('SHA2_256',CONVERT(VARCHAR(4000),'User123!')),2),N'Пользователь 18',N'Пользователь'),
(N'user19',CONVERT(VARCHAR(64),HASHBYTES('SHA2_256',CONVERT(VARCHAR(4000),'User123!')),2),N'Пользователь 19',N'Пользователь');

INSERT dbo.FilmIssue (FilmID,CustomerID,LibrarianID,IssueDate,DueDate,ReturnDate,Notes) VALUES
(1,1,1,'2025-04-01','2025-04-08','2025-04-07',N'Возвращён вовремя'),
(2,2,2,'2025-04-02','2025-04-09','2025-04-09',N'Возвращён вовремя'),
(3,3,3,'2025-04-03','2025-04-10',NULL,N'На руках'),
(4,4,4,'2025-04-04','2025-04-11','2025-04-10',N'Возвращён'),
(5,5,5,'2025-04-05','2025-04-12',NULL,N'На руках'),
(6,6,6,'2025-04-06','2025-04-13','2025-04-12',N'Возвращён'),
(7,7,7,'2025-04-07','2025-04-14',NULL,N'На руках'),
(8,8,8,'2025-04-08','2025-04-15','2025-04-14',N'Возвращён'),
(9,9,9,'2025-04-09','2025-04-16','2025-04-16',N'Возвращён'),
(10,10,10,'2025-04-10','2025-04-17',NULL,N'На руках'),
(11,11,11,'2025-04-11','2025-04-18','2025-04-17',N'Возвращён'),
(12,12,12,'2025-04-12','2025-04-19',NULL,N'На руках'),
(13,13,13,'2025-04-13','2025-04-20','2025-04-19',N'Возвращён'),
(14,14,14,'2025-04-14','2025-04-21',NULL,N'На руках'),
(15,15,15,'2025-04-15','2025-04-22','2025-04-21',N'Возвращён'),
(16,16,16,'2025-04-16','2025-04-23',NULL,N'На руках'),
(17,17,17,'2025-04-17','2025-04-24','2025-04-23',N'Возвращён'),
(18,18,18,'2025-04-18','2025-04-25',NULL,N'На руках'),
(19,19,19,'2025-04-19','2025-04-26','2025-04-25',N'Возвращён'),
(20,20,20,'2025-04-20','2025-04-27',NULL,N'На руках');
GO


SELECT 'Film' AS TableName, COUNT(*) AS RowsCount FROM dbo.Film
UNION ALL SELECT 'Customer', COUNT(*) FROM dbo.Customer
UNION ALL SELECT 'Librarian', COUNT(*) FROM dbo.Librarian
UNION ALL SELECT 'AppUser', COUNT(*) FROM dbo.AppUser
UNION ALL SELECT 'FilmIssue', COUNT(*) FROM dbo.FilmIssue;
GO
