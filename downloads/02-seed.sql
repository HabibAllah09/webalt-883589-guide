-- بيانات أولية للتجربة (الحرف N قبل النص ضروري للعربية)

INSERT INTO Branches (Name, Address) VALUES
    (N'الفرع الرئيسي',   N'شارع المدارس 10'),
    (N'فرع الحي الشرقي', N'شارع الزيتون 5');

-- كلمة المرور لكل المستخدمين هنا: Matnas#2026
-- قيم Hash و Salt حُسبت مسبقًا بالطريقة التي سنتعلمها في الدرس 7
INSERT INTO Users (FullName, Phone, BirthDate, UserName, Role, PasswordHash, Salt) VALUES
    (N'هالة عيسى', '0501111111', NULL, 'admin', 'Admin',
     0x199F5D0B12F43146E49F40D39DFE35FA35B9204E8772131EE980CD09B94D18F0,
     0x3E82BABC880FED64F7B406188F4595A0),
    (N'أحمد خليل', '0521111111', NULL, 'ahmad', 'Coach',
     0xA37674BB9055277BDAF5A043375A4AD4C97CFE003ADAAD04E7232228F485D74A,
     0x6B899C2EC402B75D92BD25105BEECDE4),
    (N'سلمى حداد', '0522222222', NULL, 'salma', 'Coach',
     0x48E33694743D55A37468D14B146D6806976410D44E521C97B8CB228B44B19656,
     0x0DC44963CB5CA5D4BA2A9C48CF1F27FF),
    (N'يوسف ناصر', '0523333333', NULL, 'yousef', 'Coach',
     0x1A4F11055F8D810E3625A2FF823FFC884B458C6B1222E9903268723B3D040260,
     0xC800D5BCC322DB3FDAA78A10B5F558B7),
    (N'ليلى منصور', '0524444444', NULL, 'laila', 'Coach',
     0xEBADCEB732EAAB3458265FC53F41D42CD402CBB8B434676D3F809011BD9BC0EE,
     0xC5FD444B2C5B4BF78DFE5894D9533FBE),
    (N'سارة أحمد', '0501234567', '2012-03-15', 'sara', 'Participant',
     0x2F92D913DF66985C7C2765E0831F44E9B454DA114A70E6FA50C8B719E6AC1DFE,
     0xA8438739055E0B7A4470235482EED311),
    (N'محمد علي', '0522345678', '2011-07-02', 'mohammad', 'Participant',
     0x7B48CC326C99D4170B4447C39D00DADF06C25A842AB78A499D45686CFDB04E34,
     0x3C1F92A41B2792F75E6196486FEAAE38),
    (N'نور حسن', '0543456789', '2013-01-20', 'nour', 'Participant',
     0x5EE4BB361601B710E824CC54EE82129B96FDACFF452470554AE83EBF79AABB53,
     0xA0D97637A36AFC9FD7EBD3AF556EDF15),
    (N'آدم يوسف', '0534567890', '2010-11-09', 'adam', 'Participant',
     0x21DE91BA87B0F4D798C66D91AF4C0A81329AC415C700AA1D6CD22F3AD82CAC6D,
     0x1612EADE21542176826923948BDE4A6B);

-- المدرّبون: أحمد = 2، سلمى = 3، يوسف = 4، ليلى = 5
INSERT INTO Courses (Name, CoachId, BranchId, Day, StartTime, Price, Capacity) VALUES
    (N'روبوتيكا',        2, 1, N'الأحد',    '16:00', 250, 12),
    (N'رسم وفنون',       3, 1, N'الإثنين',  '17:00', 180, 10),
    (N'كرة قدم',         4, 2, N'الثلاثاء', '18:00', 150, 20),
    (N'غيتار للمبتدئين', 5, 2, N'الأربعاء', '16:30', 300, 2);

-- المشتركون: سارة = 6، محمد = 7، نور = 8، آدم = 9
INSERT INTO Registrations (ParticipantId, CourseId) VALUES
    (6, 1),
    (7, 1),
    (8, 4),
    (9, 4),
    (6, 2);

-- حضور لقاءَين في دورة الروبوتيكا (التسجيلات 1 و 2)
INSERT INTO Attendance (RegistrationId, SessionDate, IsPresent) VALUES
    (1, '2026-11-22', 1),
    (2, '2026-11-22', 1),
    (1, '2026-11-29', 1),
    (2, '2026-11-29', 0);
