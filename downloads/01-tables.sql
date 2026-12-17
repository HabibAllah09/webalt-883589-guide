-- قاعدة بيانات المركز الجماهيري (SQL Server / LocalDB)
-- شغّل هذا الملف داخل قاعدة البيانات MatnasDb

-- 1) الفروع
CREATE TABLE Branches (
    Id      INT IDENTITY(1,1) PRIMARY KEY,
    Name    NVARCHAR(100) NOT NULL,
    Address NVARCHAR(200) NOT NULL
);

-- 2) المستخدمون: مدير، مدرّب، أو مشترك (كلهم في جدول واحد)
CREATE TABLE Users (
    Id           INT IDENTITY(1,1) PRIMARY KEY,
    FullName     NVARCHAR(100) NOT NULL,
    Phone        VARCHAR(10)   NOT NULL UNIQUE,
    BirthDate    DATE          NULL,              -- للمشتركين فقط
    UserName     VARCHAR(30)   NOT NULL UNIQUE,   -- اسم الدخول
    PasswordHash VARBINARY(32) NOT NULL,          -- لا نحفظ كلمة المرور نفسها (الدرس 7)
    Salt         VARBINARY(16) NOT NULL,
    Role         VARCHAR(20)   NOT NULL
        CHECK (Role IN ('Admin', 'Coach', 'Participant'))
);

-- 3) الدورات: لكل دورة مدرّب واحد وفرع واحد
CREATE TABLE Courses (
    Id        INT IDENTITY(1,1) PRIMARY KEY,
    Name      NVARCHAR(100) NOT NULL,
    CoachId   INT NOT NULL FOREIGN KEY REFERENCES Users(Id),
    BranchId  INT NOT NULL FOREIGN KEY REFERENCES Branches(Id),
    Day       NVARCHAR(20)  NOT NULL,
    StartTime TIME(0)       NOT NULL,
    Price     INT NOT NULL CHECK (Price >= 0),
    Capacity  INT NOT NULL CHECK (Capacity > 0)
);

-- 4) التسجيلات: جدول ربط بين المشتركين والدورات
CREATE TABLE Registrations (
    Id            INT IDENTITY(1,1) PRIMARY KEY,
    ParticipantId INT NOT NULL FOREIGN KEY REFERENCES Users(Id) ON DELETE CASCADE,
    CourseId      INT NOT NULL FOREIGN KEY REFERENCES Courses(Id) ON DELETE CASCADE,
    RegisteredAt  DATETIME2(0) NOT NULL DEFAULT SYSDATETIME(),
    UNIQUE (ParticipantId, CourseId)              -- لا تسجيل مرتين لنفس الدورة
);

-- 5) الحضور: هل حضر المشترك اللقاء في هذا التاريخ؟
CREATE TABLE Attendance (
    Id             INT IDENTITY(1,1) PRIMARY KEY,
    RegistrationId INT  NOT NULL FOREIGN KEY REFERENCES Registrations(Id) ON DELETE CASCADE,
    SessionDate    DATE NOT NULL,
    IsPresent      BIT  NOT NULL,
    UNIQUE (RegistrationId, SessionDate)          -- سطر واحد لكل لقاء
);
