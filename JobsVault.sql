Create database JobVaultDB
Go

USE JobVaultDB
Go

CREATE TABLE Company (
    CompanyId INT PRIMARY KEY IDENTITY(1,1),
    CompanyName NVARCHAR(100) NOT NULL,
    RegistrationNo VARCHAR(100),
    EstablishDate DATE,
    TotalWorker INT,
    Website VARCHAR(300) NOT NULL,
    LinkedinLink VARCHAR(500) NOT NULL
);
Go

CREATE TABLE CompanyAddress (
    AddressId INT PRIMARY KEY IDENTITY(1,1),
    CompanyId INT NOT NULL,
    ComAddress VARCHAR(100) NOT NULL,
    City VARCHAR(50) not null
    FOREIGN KEY (CompanyId) REFERENCES Company(CompanyId)
);
Go

CREATE TABLE CompanyContact (
    ContactId INT PRIMARY KEY IDENTITY(1,1),
    CompanyId INT NOT NULL,
    CompanyEmail VARCHAR(50) NOT NULL,
    PhoneNo VARCHAR(50) NOT NULL,
    ContactPerson VARCHAR(200) NOT NULL,
    FOREIGN KEY (CompanyId) REFERENCES Company(CompanyId)
);
Go

CREATE TABLE Department (
    DepartmentId INT PRIMARY KEY IDENTITY(1,1),
    DepartmentName VARCHAR(50) NOT NULL
);
Go

CREATE TABLE CompanyDepartment (
    CompanyDepartmentId INT PRIMARY KEY IDENTITY(1,1),
    CompanyId INT NOT NULL,
    DepartmentId INT NOT NULL,
    FOREIGN KEY (CompanyId) REFERENCES Company(CompanyId),
    FOREIGN KEY (DepartmentId) REFERENCES Department(DepartmentId)
);
GO

CREATE TABLE JobPosition (
    PositionId INT PRIMARY KEY IDENTITY(1,1),
    JobsPositionName VARCHAR(50) NOT NULL,
    Experience VARCHAR(100) NOT NULL,
    SalaryRange DECIMAL(10,2) NOT NULL
);
Go


CREATE TABLE JobCircular (
    CircularId INT PRIMARY KEY IDENTITY(1,1),
    CompanyId INT NOT NULL,
    PositionId INT NOT NULL,
    TotalVacancy VARCHAR(100) NOT NULL,
    CircularPublishDate DATE,
    CircularEndDate DATE,
    FOREIGN KEY (CompanyId) REFERENCES Company(CompanyId),
    FOREIGN KEY (PositionId) REFERENCES JobPosition(PositionId)
);

GO

CREATE TABLE JobDescription (
    DescriptionId INT PRIMARY KEY IDENTITY(1,1),
    CircularId INT NOT NULL,
    JobsDescription VARCHAR(MAX) NOT NULL,
    JobsRequirement VARCHAR(MAX) NOT NULL,
    FOREIGN KEY (CircularId) REFERENCES JobCircular(CircularId)
);

Go

CREATE TABLE PostedJobs (
    PostedJobId INT PRIMARY KEY IDENTITY(1,1),
    CompanyId INT NOT NULL,
    CircularId INT NOT NULL,
    PostedJobName VARCHAR(100) NOT NULL,
    PostedDate DATE DEFAULT GETDATE(),
    FOREIGN KEY (CompanyId) REFERENCES Company(CompanyId),
    FOREIGN KEY (CircularId) REFERENCES JobCircular(CircularId)
);

Go

CREATE TABLE JobApplication (
    ApplicationId INT PRIMARY KEY IDENTITY(1,1),
    CircularId INT NOT NULL,
    ApplicantName VARCHAR(100) NOT NULL,
    ApplicantEmail VARCHAR(100) NOT NULL,
    AppliedDate DATE DEFAULT GETDATE(),
    Status VARCHAR(50) DEFAULT 'Pending',
    FOREIGN KEY (CircularId) REFERENCES JobCircular(CircularId)
);
Go






----------------Insert Data----------------------

INSERT INTO Company (CompanyName, RegistrationNo, EstablishDate, TotalWorker, Website, LinkedinLink) VALUES
('Skill.jobs', 'N/A', NULL, NULL, 'skill.jobs', 'N/A'),
('edvoy', 'N/A', NULL, NULL, 'edvoy.com', 'N/A'),
('HTHIUM', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Astha', 'N/A', NULL, NULL, 'asthafeed.com', 'N/A'),
('Kriyakarak', 'N/A', NULL, NULL, 'kriyakarak.com', 'N/A'),
('Golden Harvest', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('What My Business.com', 'N/A', NULL, NULL, 'mmintexp.com', 'N/A'),
('IGL Web Ltd', 'N/A', NULL, NULL, 'iglweb.com', 'N/A'),
('PRAN/RFL', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('AANGINA CTY PURBACHAL', 'N/A', NULL, NULL, 'aanginacity.com', 'N/A'),
('BizMappers Ltd.', 'N/A', NULL, NULL, 'bizmappers.com', 'N/A'),
('6sense Technologies', 'N/A', NULL, NULL, '6sensehq.com', 'N/A'),
('Beyond Bracket Ltd.', 'N/A', NULL, NULL, 'beyondbracket.com', 'N/A'),
('Microdeft', 'N/A', NULL, NULL, 'microdeft.com', 'N/A'),
('Bizcope', 'N/A', NULL, NULL, 'bizcope.com', 'N/A'),
('Coders Bucket', 'N/A', NULL, NULL, 'codersbucket.com', 'N/A'),
('I Creative Marcom', 'N/A', NULL, NULL, 'icreative.com.bd', 'N/A'),
('Real IT Solution', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Serviq', 'N/A', NULL, NULL, 'serviq.limited', 'N/A'),
('PeopleNtech', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('commjunc', 'N/A', NULL, NULL, 'commjunc.com', 'N/A'),
('Lighthouse Business Consulting Ltd', 'N/A', NULL, NULL, 'ihbcl.com', 'N/A'),
('E-Shikhon.com', 'N/A', NULL, NULL, 'e-shikhon.com', 'N/A'),
('Incetum IT', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Taqwa Tech', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Color Hut', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Xpro IT', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Tech Cafe', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Techlyn', 'N/A', NULL, NULL, 'techlyn.studio', 'N/A'),
('Softvence Agency', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('EMSIS Tech', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Mainul Lifestyle', 'N/A', NULL, NULL, 'mai-nul.com', 'N/A'),
('Annex Migration', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('BEAUTYOLOGY', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('UniEducare', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('JBCCI', 'N/A', NULL, NULL, 'jbcci-bd.com', 'N/A'),
('Tirzok Private Limited', 'N/A', NULL, NULL, 'tirzok.com', 'N/A'),
('werbackspace', 'N/A', NULL, NULL, 'werbackspace.com', 'N/A'),
('Zero IT Marketing', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Go Edu', 'N/A', NULL, NULL, 'daffodilvarsity.edu.bd', 'N/A'),
('Hoque Consultancy Ltd', 'N/A', NULL, NULL, 'hclimited.org.uk', 'N/A'),
('Mars & Venus International', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Job Bee', 'N/A', NULL, NULL, 'job-bee.com', 'N/A'),
('BAITS', 'N/A', NULL, NULL, 'baitsbd.com', 'N/A'),
('Wazih', 'N/A', NULL, NULL, 'wazih.com', 'N/A'),
('Pizza Hut', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('NANDINI Hotel', 'N/A', NULL, NULL, 'hotelnandini.com', 'N/A'),
('Ribana', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Green Soul IT', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('ARUNA CREATIONS LTD', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('BUGS BD', 'N/A', NULL, NULL, 'bugsbd.com', 'N/A'),
('bracNet', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Genuine Technology', 'N/A', NULL, NULL, 'gtrbd.com', 'N/A'),
('Sarprize limited', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Learning Skills IT Institute', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('RAHIM GROUP', 'N/A', NULL, NULL, 'rahimgroup.com.bd', 'N/A'),
('Fast Engineering Solutions Ltd', 'N/A', NULL, NULL, 'feslbd.com', 'N/A'),
('SBS', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('SOFTZINO', 'N/A', NULL, NULL, 'softzino.com', 'N/A'),
('Electro Mart Limited', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('HAMEEM Group', 'N/A', NULL, NULL, 'hameemgroup.com', 'N/A'),
('Primitek Group', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Byteliberty', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('SBS Group', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Nitol Niloy Group', 'N/A', NULL, NULL, 'nitolniloy.com.bd', 'N/A'),
('Matribhumi Group', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Somvob Jobs', 'N/A', NULL, NULL, 'somvob.co', 'N/A'),
('Rokomari.Com', 'N/A', NULL, NULL, 'rokomari.com', 'N/A'),
('SoClose Dhaka', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('VISER X', 'N/A', NULL, NULL, 'viserx.com', 'N/A'),
('Augmex Technologies Ltd.', 'N/A', NULL, NULL, 'augmex.io', 'N/A'),
('Expert Advice Tours & Travels bd', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('e-zonebd', 'N/A', NULL, NULL, 'e-zonebd.com', 'N/A'),
('Founder Sheba', 'N/A', NULL, NULL, 'foundersheba.com', 'N/A'),
('Pinewood Cafe n Restaurant', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Santoor Restaurant', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Shorisha Bari Dhanmondi', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Waterfall Restaurant and Convention Hall', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Cafe Sao Paulo Dhanmondi 27', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Churrasco Dhanmondi', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Rustic Eatery', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('The Forest Lounge', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Alfresco Dhanmondi', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Yum Cha District', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Garlic n Ginger Dhanmondi', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Bar B Q Tonite', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Savor', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Hotel Shopno Nibash', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Studio23 Hotel', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Hotel La Vinci', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Hotel Royal Bengal', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Shinepukur Suites at Concord', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('SEL Nibash Hotel & Serviced Apartments', 'N/A', NULL, NULL, 'N/A', 'N/A'),
('Priyo Nibash Stylish Residential Hotel', 'N/A', NULL, NULL, 'N/A', 'N/A');



------------------------2nd------------------------------------------------------
INSERT INTO CompanyContact (CompanyId, CompanyEmail, PhoneNo, ContactPerson) VALUES
((SELECT CompanyId FROM Company WHERE CompanyName='Skill.jobs'), 'sales12@skill.jobs', '8801841590420', 'Khaled Newaz'),
((SELECT CompanyId FROM Company WHERE CompanyName='edvoy'), 'shibly@edvoy.com', '8801321220377', 'Shibly Qureshi'),
((SELECT CompanyId FROM Company WHERE CompanyName='edvoy'), 'N/A', '8801958622933', 'Fazley'),
((SELECT CompanyId FROM Company WHERE CompanyName='HTHIUM'), 'haque104833@gmail.com', '8801335135400', 'Yamamul Haque'),
((SELECT CompanyId FROM Company WHERE CompanyName='Astha'), 'meraj.hr@asthafeed.com', '8801321134884', 'Meraj Bhuiyan'),
((SELECT CompanyId FROM Company WHERE CompanyName='Kriyakarak'), 'contact@kriyakarak.com', '8801301207090', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Kriyakarak'), 'contact@kriyakarak.com', '8801316700900', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Golden Harvest'), 'N/A', '8801713558585', 'Md.Adnanul Islam'),
((SELECT CompanyId FROM Company WHERE CompanyName='What My Business.com'), 'ceo@mmintexp.com', '8801754440463', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='IGL Web Ltd'), '445900@iglweb.com', '8801814445932', 'Mohiuddin Moin'),
((SELECT CompanyId FROM Company WHERE CompanyName='IGL Web Ltd'), '445974@iglweb.com', '8801958666999', 'Raj Bormon'),
((SELECT CompanyId FROM Company WHERE CompanyName='PRAN/RFL'), 'N/A', '8801704130825', 'Hasan'),
((SELECT CompanyId FROM Company WHERE CompanyName='AANGINA CTY PURBACHAL'), 'masud@aanginacity.com', '8801335156560', 'Md.Masudul Islam'),
((SELECT CompanyId FROM Company WHERE CompanyName='BizMappers Ltd.'), 'contact@bizmappers.com', '8801779689831', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='6sense Technologies'), 'hello@6sensehq.com', 'N/A', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Beyond Bracket Ltd.'), 'support@beyondbracket.com', '88001790111871', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Microdeft'), 'info@microdeft.com', '(+1) 979-366-3366', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Bizcope'), 'hello@bizcope.com', '8801324738600', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Coders Bucket'), 'barsha@codersbucket.com', '8801711249934', 'Barsha Akter'),
((SELECT CompanyId FROM Company WHERE CompanyName='I Creative Marcom'), 'alif@icreative.com.bd', '8801331065083', 'Alif Ahmed'),
((SELECT CompanyId FROM Company WHERE CompanyName='Real IT Solution'), 'N/A', '8801678696217', 'Ivana'),
((SELECT CompanyId FROM Company WHERE CompanyName='Serviq'), 'partha@serviq.limited', '8801844231446', 'Partha Nath Sarkar'),
((SELECT CompanyId FROM Company WHERE CompanyName='PeopleNtech'), 'N/A', '8801765741157', 'Farjana Akter Akhi'),
((SELECT CompanyId FROM Company WHERE CompanyName='Serviq'), 'munzurul@serviq.limited', '8801717797681', 'Munzurul Islam'),
((SELECT CompanyId FROM Company WHERE CompanyName='commjunc'), 'partner@commjunc.com', 'N/A', 'Gobinda Kumar Sarkar'),
((SELECT CompanyId FROM Company WHERE CompanyName='commjunc'), 'N/A', '8801710122176', 'Raj'),
((SELECT CompanyId FROM Company WHERE CompanyName='Lighthouse Business Consulting Ltd'), 'info@ihbcl.com', '8801711987052', 'Muhammad Mehedi Hasan Shikder'),
((SELECT CompanyId FROM Company WHERE CompanyName='E-Shikhon.com'), 'N/A', '8801329744701', 'Singdha'),
((SELECT CompanyId FROM Company WHERE CompanyName='Incetum IT'), 'N/A', '8801911843252', 'Foysal'),
((SELECT CompanyId FROM Company WHERE CompanyName='Taqwa Tech'), 'contact.taqwatech@gmail.com', '8801879114768', 'Abu-Bokor'),
((SELECT CompanyId FROM Company WHERE CompanyName='Color Hut'), 'colorhut.biz@gmail.com', '8801919760626', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Xpro IT'), 'N/A', '8801932581199', 'Rayhan'),
((SELECT CompanyId FROM Company WHERE CompanyName='Tech Cafe'), 'N/A', '8801686523819', 'Nazmul Ahad'),
((SELECT CompanyId FROM Company WHERE CompanyName='Techlyn'), 'techlyn.studio@gmail.com', 'N/A', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Softvence Agency'), 'N/A', '8801332840723', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='EMSIS Tech'), 'N/A', '8801622859082', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Mainul Lifestyle'), 'mainullifestyle@gmail.com', '8801780448989', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Annex Migration'), 'annexmigration@gmail.com', '8801335067931', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='BEAUTYOLOGY'), 'beautyologybd.official@gmail.com', '9613207207', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='UniEducare'), 'unieducareinfo@gmail.com', '01970479036', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='JBCCI'), 'info@jbcci-bd.com', '8801704651565', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Tirzok Private Limited'), 'info@tirzok.com', '8801896398590', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='werbackspace'), 'hr@werbackspace.com', 'N/A', 'Syed Niaz Morshed'),
((SELECT CompanyId FROM Company WHERE CompanyName='Zero IT Marketing'), 'zeroitdigital@gmail.com', '8801310447705', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Go Edu'), 'content3@daffodilvarsity.edu.bd', '8801955182587', 'Hrithik Mojumdar'),
((SELECT CompanyId FROM Company WHERE CompanyName='Skill.jobs'), 'N/A', '8801847027535', 'Mithila'),
((SELECT CompanyId FROM Company WHERE CompanyName='Hoque Consultancy Ltd'), 'N/A', '8801771592255', 'Masud'),
((SELECT CompanyId FROM Company WHERE CompanyName='Hoque Consultancy Ltd'), 'bd@hclimited.org.uk', '8801977577891', 'Mohammed Mohsen'),
((SELECT CompanyId FROM Company WHERE CompanyName='PRAN/RFL'), 'N/A', '8801704130858', 'Ashraful Islam'),
((SELECT CompanyId FROM Company WHERE CompanyName='Mars & Venus International'), 'N/A', '8801761036031', 'Subhankar Das'),
((SELECT CompanyId FROM Company WHERE CompanyName='Job Bee'), 'N/A', '8801332117979', 'Sharmin'),
((SELECT CompanyId FROM Company WHERE CompanyName='Job Bee'), 'nahadi@job-bee.com', '8801311444400', 'Salehin Mahmud Nahadi'),
((SELECT CompanyId FROM Company WHERE CompanyName='BAITS'), 'N/A', '8801303459505', 'Rejoyan'),
((SELECT CompanyId FROM Company WHERE CompanyName='BAITS'), 'info@baitsbd.com', '8801896310001', 'Kazi Kutub Uddin'),
((SELECT CompanyId FROM Company WHERE CompanyName='Wazih'), 'aminul@wazih.com', '8801828939556', 'Md.Aminul Islam Munshi'),
((SELECT CompanyId FROM Company WHERE CompanyName='Pizza Hut'), 'N/A', '8801828939556', 'Md. Ariful Islam'),
((SELECT CompanyId FROM Company WHERE CompanyName='NANDINI Hotel'), 'sales3@hotelnandini.com', '8801810193513', 'Shihabur Rahman'),
((SELECT CompanyId FROM Company WHERE CompanyName='Ribana'), 'ribanabangladesh@gmail.com', '8801888114060', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Green Soul IT'), 'greensoulit@gmail.com', '8801888695656', 'Tarekh Mahmud'),
((SELECT CompanyId FROM Company WHERE CompanyName='ARUNA CREATIONS LTD'), 'arunacreationbd@gmail.com', '8801796595025', 'MD.KHALID SAIFULLAH'),
((SELECT CompanyId FROM Company WHERE CompanyName='BUGS BD'), 'rahad@bugsbd.com', '8801719420309', 'S.M Rahad Chowdhury'),
((SELECT CompanyId FROM Company WHERE CompanyName='bracNet'), 'N/A', '8801614169862', 'Rashidul Hasan Mahim'),
((SELECT CompanyId FROM Company WHERE CompanyName='bracNet'), 'afrin.kawsar@gmail.com', '8801613384155', 'Afrin Kawsar'),
((SELECT CompanyId FROM Company WHERE CompanyName='Genuine Technology'), 'N/A', '8801613019348', 'Pranab Kumar Sarker'),
((SELECT CompanyId FROM Company WHERE CompanyName='Genuine Technology'), 'hr01@gtrbd.com', '8801620012307', 'Ayesha Khanam'),
((SELECT CompanyId FROM Company WHERE CompanyName='Serviq'), 'rayhan@serviq.limited', '8801844231433', 'Khandaker Rayhan'),
((SELECT CompanyId FROM Company WHERE CompanyName='BUGS BD'), 'ceo@bugsbd.com', '8801761616261', 'Delwar Alam'),
((SELECT CompanyId FROM Company WHERE CompanyName='Sarprize limited'), 'N/A', '8801779245531', 'Sohan'),
((SELECT CompanyId FROM Company WHERE CompanyName='Learning Skills IT Institute'), 'info.skills8555@gmail.com', '8801767905737', 'Sararah Mahjabin'),
((SELECT CompanyId FROM Company WHERE CompanyName='Learning Skills IT Institute'), 'info.skills8555@gmail.com', '8801813690485', 'MD. Nazrul Islam'),
((SELECT CompanyId FROM Company WHERE CompanyName='RAHIM GROUP'), 'hr.manager@rahimgroup.com.bd', '8801717462931', 'Md Ibne Hasan'),
((SELECT CompanyId FROM Company WHERE CompanyName='Hoque Consultancy Ltd'), 'bd@hclimited.org.uk', '8801841953234', 'Akramul Hoque'),
((SELECT CompanyId FROM Company WHERE CompanyName='Fast Engineering Solutions Ltd'), 'md@feslbd.com', '8801912474041', 'Engr. Md. Shahfayet Jinnah'),
((SELECT CompanyId FROM Company WHERE CompanyName='SBS'), 'N/A', '8801704755996', 'Subrota Biswas'),
((SELECT CompanyId FROM Company WHERE CompanyName='SBS'), 'subarna.sbsgroup@gmail.com', '8801335123685', 'Kankon Halder'),
((SELECT CompanyId FROM Company WHERE CompanyName='SOFTZINO'), 'linkon@softzino.com', '8801712508063', 'MD.ABDUL AHAD LINKON'),
((SELECT CompanyId FROM Company WHERE CompanyName='SOFTZINO'), 'shourov@softzino.com', '8801746524039', 'Shourov Sarker'),
((SELECT CompanyId FROM Company WHERE CompanyName='Electro Mart Limited'), 'electromarthrd1@gmail.com', '8801755696233', 'Md.Imrul Kayes Mozumder'),
((SELECT CompanyId FROM Company WHERE CompanyName='HAMEEM Group'), 'pavelhr@hameemgroup.com', '8801735384160', 'Md. Pavel Hossain'),
((SELECT CompanyId FROM Company WHERE CompanyName='Primitek Group'), 'N/A', '8801335166802', 'Abdul Gaffar Chowdhury'),
((SELECT CompanyId FROM Company WHERE CompanyName='Primitek Group'), 'N/A', '8801896057224', 'Md. Shamim Hassen'),
((SELECT CompanyId FROM Company WHERE CompanyName='Byteliberty'), 'N/A', '8801608570727', 'Asif'),
((SELECT CompanyId FROM Company WHERE CompanyName='Byteliberty'), 'N/A', '8801876927467', 'Hazma Al Tamas'),
((SELECT CompanyId FROM Company WHERE CompanyName='SBS Group'), 'N/A', '8801322892977', 'Hasan'),
((SELECT CompanyId FROM Company WHERE CompanyName='Nitol Niloy Group'), 'akm.atiqur@nitolniloy.com.bd', '8801615235455', 'Atikur Rahman'),
((SELECT CompanyId FROM Company WHERE CompanyName='Matribhumi Group'), 'N/A', '8801758877635', 'Ashraful Alom Limon'),
((SELECT CompanyId FROM Company WHERE CompanyName='Matribhumi Group'), 'N/A', '8801324730520', 'Arzu Hasan'),
((SELECT CompanyId FROM Company WHERE CompanyName='Somvob Jobs'), 'sajib@somvob.co', '8801404071351', 'Md. Jahirul Islam Sajib'),
((SELECT CompanyId FROM Company WHERE CompanyName='Rokomari.Com'), 'admin@rokomari.com', '8801708166238', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='SoClose Dhaka'), 'mmirazmmahmud@gmail.com', '8801850090055', 'Miraz Hossain'),
((SELECT CompanyId FROM Company WHERE CompanyName='VISER X'), 'hello@viserx.com', '8801842088100', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Augmex Technologies Ltd.'), 'hello@augmex.io', '8809642602466', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Expert Advice Tours & Travels bd'), 'info.expertadvicebd@gmail.com', '8801869817330', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='e-zonebd'), 'contact@e-zonebd.com', '8801714013100', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Founder Sheba'), 'hello@foundersheba.com', '8801721458479', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Pinewood Cafe n Restaurant'), 'N/A', '8801914426939', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Santoor Restaurant'), 'N/A', '8801937144419', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Shorisha Bari Dhanmondi'), 'N/A', '8801701826077', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Waterfall Restaurant and Convention Hall'), 'N/A', '8801616070808', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Cafe Sao Paulo Dhanmondi 27'), 'N/A', '8801730791648', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Churrasco Dhanmondi'), 'N/A', '8801820518629', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Rustic Eatery'), 'N/A', '8801825081554', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='The Forest Lounge'), 'N/A', '8801322853811', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Alfresco Dhanmondi'), 'N/A', '8801701757781', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Yum Cha District'), 'N/A', '8801730944216', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Garlic n Ginger Dhanmondi'), 'N/A', '8801913397175', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Bar B Q Tonite'), 'N/A', '8801763772110', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Savor'), 'N/A', '8801338892580', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Hotel Shopno Nibash'), 'N/A', '8801790887775', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Studio23 Hotel'), 'N/A', '8801329684666', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Hotel La Vinci'), 'N/A', '29119352', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Hotel Royal Bengal'), 'N/A', '8801324291800', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Shinepukur Suites at Concord'), 'N/A', '8801886998980', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='SEL Nibash Hotel & Serviced Apartments'), 'N/A', '8801819558151', 'N/A'),
((SELECT CompanyId FROM Company WHERE CompanyName='Somvob Jobs'), 'N/A', '8801404071394', 'Tonni');


Select * from CompanyContact





