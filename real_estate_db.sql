DROP TABLE IF EXISTS [deal];
DROP TABLE IF EXISTS [demand];
DROP TABLE IF EXISTS [offer];
DROP TABLE IF EXISTS [buyer];
DROP TABLE IF EXISTS [seller];
DROP TABLE IF EXISTS [property_type];
GO
/*
Created: 20.04.2026
Modified: 20.04.2026
Model: Universal
Database: MS SQL Server 2019
*/


-- Create tables section -------------------------------------------------

-- Table property_type

CREATE TABLE [property_type]
(
 [id_type] Int IDENTITY(1,1) NOT NULL,
 [name] Nvarchar(100) NOT NULL,
 [description] Nvarchar(max) NULL
)
go

-- Add keys for table property_type

ALTER TABLE [property_type] ADD CONSTRAINT [PK_property_type] PRIMARY KEY ([id_type])
go

-- Table seller

CREATE TABLE [seller]
(
 [id_seller] Int IDENTITY(1,1) NOT NULL,
 [last_name] Nvarchar(50) NOT NULL,
 [first_name] Nvarchar(50) NOT NULL,
 [middle_name] Nvarchar(50) NOT NULL,
 [address] Nvarchar(255) NULL,
 [phone] Nvarchar(20) NOT NULL,
 [passport] Nvarchar(100) NOT NULL
)
go

-- Add keys for table seller

ALTER TABLE [seller] ADD CONSTRAINT [PK_seller] PRIMARY KEY ([id_seller])
go

-- Table buyer

CREATE TABLE [buyer]
(
 [id_buyer] Int IDENTITY(1,1) NOT NULL,
 [last_name] Nvarchar(50) NOT NULL,
 [first_name] Nvarchar(50) NOT NULL,
 [middle_name] Nvarchar(50) NOT NULL,
 [address] Nvarchar(255) NULL,
 [phone] Nvarchar(20) NOT NULL,
 [passport] Nvarchar(100) NOT NULL
)
go

-- Add keys for table buyer

ALTER TABLE [buyer] ADD CONSTRAINT [PK_buyer] PRIMARY KEY ([id_buyer])
go

-- Table offer

CREATE TABLE [offer]
(
 [id_offer] Int IDENTITY(1,1) NOT NULL,
 [id_type] Int NOT NULL,
 [id_seller] Int NOT NULL,
 [address] Nvarchar(255) NOT NULL,
 [area] Decimal(10,2) NOT NULL
        CONSTRAINT [chk_area] CHECK (area>0),
 [floor] Int NULL,
 [kol_rooms] Int NOT NULL,
 [price] Money NOT NULL,
 [photoPath] Nvarchar(max) NULL,
 [O_date] Date NULL,
  CONSTRAINT [CheckPrice] CHECK (price>0)
)
go

-- Create indexes for table offer

CREATE INDEX [IX_Relationship12] ON [offer] ([id_type])
go

CREATE INDEX [IX_Relationship14] ON [offer] ([id_seller])
go

-- Add keys for table offer

ALTER TABLE [offer] ADD CONSTRAINT [PK_offer] PRIMARY KEY ([id_offer])
go

-- Table demand

CREATE TABLE [demand]
(
 [id_demand] Int IDENTITY(1,1) NOT NULL,
 [id_buyer] Int NOT NULL,
 [id_type] Int NOT NULL,
 [min_area] Decimal(10,2) NULL,
 [max_area] Decimal(10,2) NULL,
 [min_price] Money NULL,
 [max_price] Money NULL,
 [min_floor] Int NULL,
 [max_floor] Int NULL,
 [min_rooms] Int NULL,
 [max_rooms] Int NULL,
 [D_date] Date NULL,
  CONSTRAINT [checkA] CHECK ((min_area IS NULL OR min_area > 0) AND (max_area IS NULL OR max_area > 0)),
  CONSTRAINT [CheckP] CHECK ((min_price IS NULL OR min_price > 0) AND (max_price IS NULL OR max_price > 0)),
  CONSTRAINT [CheckFloor] CHECK ((min_floor IS NULL OR min_floor > 0) AND( max_floor IS NULL OR max_floor > 0)),
  CONSTRAINT [CheckRoom] CHECK ((min_rooms IS NULL OR min_rooms > 0) AND (max_rooms IS NULL OR max_rooms > 0))
)
go

-- Create indexes for table demand

CREATE INDEX [IX_Relationship10] ON [demand] ([id_buyer])
go

CREATE INDEX [IX_Relationship11] ON [demand] ([id_type])
go

-- Add keys for table demand

ALTER TABLE [demand] ADD CONSTRAINT [PK_demand] PRIMARY KEY ([id_demand])
go

-- Table deal

CREATE TABLE [deal]
(
 [id_deal] Int IDENTITY(1,1) NOT NULL,
 [id_offer] Int NOT NULL,
 [id_buyer] Int NOT NULL,
 [date] Date NOT NULL,
 [amount] Money NOT NULL,
 [id_seller] Int NULL,
  CONSTRAINT [CheckMoney] CHECK (amount>0)
)
go

-- Create indexes for table deal

CREATE INDEX [IX_Relationship7] ON [deal] ([id_seller])
go

CREATE INDEX [IX_Relationship8] ON [deal] ([id_buyer])
go

CREATE INDEX [IX_Relationship13] ON [deal] ([id_offer])
go

-- Add keys for table deal

ALTER TABLE [deal] ADD CONSTRAINT [PK_deal] PRIMARY KEY ([id_deal])
go

-- Create foreign keys (relationships) section ------------------------------------------------- 


ALTER TABLE [deal] ADD CONSTRAINT [участвует] FOREIGN KEY ([id_seller]) REFERENCES [seller] ([id_seller]) ON UPDATE NO ACTION ON DELETE NO ACTION
go



ALTER TABLE [deal] ADD CONSTRAINT [покупает] FOREIGN KEY ([id_buyer]) REFERENCES [buyer] ([id_buyer]) ON UPDATE NO ACTION ON DELETE NO ACTION
go



ALTER TABLE [demand] ADD CONSTRAINT [оставляет заявку] FOREIGN KEY ([id_buyer]) REFERENCES [buyer] ([id_buyer]) ON UPDATE NO ACTION ON DELETE NO ACTION
go



ALTER TABLE [demand] ADD CONSTRAINT [FK_demand_property_type] FOREIGN KEY ([id_type]) REFERENCES [property_type] ([id_type])
go



ALTER TABLE [offer] ADD CONSTRAINT [связывает] FOREIGN KEY ([id_type]) REFERENCES [property_type] ([id_type]) ON UPDATE NO ACTION ON DELETE NO ACTION
go



ALTER TABLE [deal] ADD CONSTRAINT [становится основой] FOREIGN KEY ([id_offer]) REFERENCES [offer] ([id_offer]) ON UPDATE NO ACTION ON DELETE NO ACTION
go



ALTER TABLE [offer] ADD CONSTRAINT [размещает] FOREIGN KEY ([id_seller]) REFERENCES [seller] ([id_seller]) ON UPDATE NO ACTION ON DELETE NO ACTION
go

ALTER TABLE [buyer] ADD CONSTRAINT [UQ_buyer_phone] UNIQUE ([phone]);
ALTER TABLE [buyer] ADD CONSTRAINT [UQ_buyer_passport] UNIQUE ([passport]);


ALTER TABLE [seller] ADD CONSTRAINT [UQ_seller_phone] UNIQUE ([phone]);
ALTER TABLE [seller] ADD CONSTRAINT [UQ_seller_passport] UNIQUE ([passport]);



INSERT INTO [property_type] ([name], [description])
VALUES 
(N'Квартира', N'Жилье в многоквартирном доме'),
(N'Дом', N'Частный жилой дом'),
(N'Комната', N'Доля в жилом помещении'),
(N'Офис', N'Коммерческая недвижимость'),
(N'Склад', N'Промышленное помещение'),
(N'Дача', N'Сезонное жилье'), (N'Гараж', N'Для авто'), (N'Участок', N'Земля'),
(N'Таунхаус', N'Сблокированный дом'), (N'Пентхаус', N'Верхний этаж'),
(N'Студия', N'Малогабаритная кв'), (N'Лофт', N'Свободная планировка'),
(N'Вилла', N'Элитное жилье'), (N'Магазин', N'Торговая площадь'),
(N'Производство', N'Заводской цех');
GO


INSERT INTO [seller] ([last_name], [first_name], [middle_name], [address], [phone], [passport])
VALUES 
(N'Иванов', N'Иван', N'Иванович', N'Москва, ул. Ленина, 1', '89001112233', '4500 123456'),
(N'Петров', N'Петр', N'Сергеевич', N'Москва, ул. Мира, 5', '89002263344', '4500 654321'),
(N'Сидоров', N'Олег', N'Игоревич', N'Москва, пр-т Мира, 10', '89303334455', '4521 111222'),
(N'Михайлов', N'Дмитрий', N'Антонович', N'Москва, ул. Полевая, 4', '81004445566', '4511 333444'),
(N'Федоров', N'Артем', N'Павлович', N'Москва, ул. Новая, 12', '89008556677', '4512 555666'),
(N'Степанов', N'Игорь', N'Юрьевич', N'Москва, ул. Садовая, 7', '89000667788', '4512 777888'),
(N'Николаев', N'Сергей', N'Алексеевич', N'Москва, ул. Речная, 2', '89907778899', '4513 999000'),
(N'Козлов', N'Вадим', N'Валерьевич', N'Москва, ул. Горная, 9', '89008887900', '4513 121212'),
(N'Морозов', N'Леонид', N'Станиславович', N'Москва, ул. Лесная, 3', '89019990011', '4514 343434'),
(N'Волков', N'Максим', N'Денисович', N'Москва, ул. Озерная, 11', '89000051122', '4514 565656'),
(N'Алексеев', N'Алексей', N'Алексеевич', N'Москва, ул. Центральная, 15', '89106112233', '4515 111022'),
(N'Егоров', N'Егор', N'Егорович', N'Москва, ул. Северная, 8', '89102213344', '4515 333444'),
(N'Семенов', N'Семен', N'Сергеевич', N'Москва, ул. Южная, 22', '89103394455', '4516 555666'),
(N'Андреев', N'Андрей', N'Андреевич', N'Москва, ул. Восточная, 4', '89134445566', '4516 777888'),
(N'Кириллов', N'Кирилл', N'Кириллович', N'Москва, ул. Западная, 9', '89104556677', '4517 999000');
GO


INSERT INTO [buyer] ([last_name], [first_name], [middle_name], [address], [phone], [passport])
VALUES 
(N'Смирнова', N'Анна', N'Павловна', N'Тула, ул. Зеленая, 3', '89991112233', '7001 333444'),
(N'Кузнецов', N'Андрей', N'Борисович', N'Москва, ул. Новая, 8', '89993556677', '4520 555666'),
(N'Васильева', N'Мария', N'Викторовна', N'Химки, ул. Лесная, 12', '89977778899', '4600 777888'),
(N'Попова', N'Ольга', N'Сергеевна', N'Москва, ул. Тверская, 20', '89991510000', '4521 111222'),
(N'Соколов', N'Виктор', N'Ильич', N'Москва, ул. Чехова, 5', '89992021100', '4521 333444'),
(N'Лебедев', N'Роман', N'Артурович', N'Москва, ул. Гоголя, 14', '89993232211', '4522 555666'),
(N'Новиков', N'Илья', N'Валентинович', N'Москва, ул. Пушкина, 3', '89974443322', '4522 777888'),
(N'Королева', N'Дарья', N'Олеговна', N'Москва, ул. Кирова, 10', '89995504433', '4523 999000'),
(N'Виноградова', N'Инна', N'Егоровна', N'Москва, ул. Гагарина, 6', '89993665544', '4523 121212'),
(N'Тихонов', N'Константин', N'Юрьевич', N'Москва, ул. Чкалова, 1', '89997676655', '4524 343434'),
(N'Максимова', N'Елена', N'Игоревна', N'Красногорск, ул. Речная, 5', '89992001122', '7002 111222'),
(N'Романов', N'Роман', N'Романович', N'Москва, ул. Парковая, 12', '89994112233', '4525 333444'),
(N'Орлова', N'Светлана', N'Владимировна', N'Москва, ул. Луговая, 3', '89962223344', '4525 555666'),
(N'Никитин', N'Никита', N'Никитич', N'Москва, ул. Солнечная, 7', '89993374455', '4526 777888'),
(N'Павлова', N'Татьяна', N'Алексеевна', N'Москва, ул. Цветочная, 1', '89954445566', '4526 999000');
GO


INSERT INTO [offer] ([id_type], [id_seller], [address], [area], [floor], [kol_rooms], [price])
VALUES 
(1, 1, N'Москва, Тверская 10', 55.5, 4, 2, 15000000), (2, 2, N'МО, Лапино 44', 120.0, 2, 4, 25000000),
(1, 3, N'Москва, Осенняя 2', 40.0, 8, 1, 9000000), (3, 4, N'Москва, Арбат 5', 15.0, 3, 1, 5000000),
(1, 5, N'Москва, Ленина 10', 60.0, 5, 2, 11000000), (2, 6, N'МО, Мытищи 1', 100.0, 1, 3, 18000000),
(4, 7, N'Москва, Сити 12', 45.0, 20, 2, 30000000), (5, 8, N'Москва, Южная 50', 500.0, 1, 0, 45000000),
(1, 9, N'Москва, Мира 15', 75.0, 10, 3, 17000000), (1, 10, N'Москва, Садовая 3', 33.0, 2, 1, 7500000),
(1, 1, N'Москва, Тверская 12', 62.0, 6, 2, 16500000), (2, 2, N'МО, Одинцово 15', 140.0, 2, 5, 28000000),
(1, 3, N'Москва, Осенняя 5', 42.5, 12, 1, 9500000), (3, 4, N'Москва, Арбат 7', 18.0, 2, 1, 5500000),
(1, 5, N'Москва, Ленина 15', 65.0, 7, 3, 13000000), (2, 6, N'МО, Мытищи 5', 110.0, 2, 3, 19500000),
(4, 7, N'Москва, Сити 15', 55.0, 25, 2, 35000000), (5, 8, N'Москва, Южная 55', 600.0, 1, 0, 50000000),
(1, 9, N'Москва, Мира 20', 80.0, 15, 3, 18500000), (1, 10, N'Москва, Садовая 5', 36.0, 4, 1, 8000000),
(1, 1, N'Ул. Новая 1', 45, 2, 2, 8000000), (1, 2, N'Ул. Новая 2', 46, 3, 2, 8100000),
(1, 3, N'Ул. Новая 3', 47, 4, 2, 8200000), (1, 4, N'Ул. Новая 4', 48, 5, 2, 8300000),
(1, 5, N'Ул. Новая 5', 49, 6, 2, 8400000), (1, 6, N'Ул. Новая 6', 50, 7, 2, 8500000),
(1, 7, N'Ул. Новая 7', 51, 8, 2, 8600000), (1, 8, N'Ул. Новая 8', 52, 9, 2, 8700000),
(1, 9, N'Ул. Новая 9', 53, 10, 2, 8800000), (1, 10, N'Ул. Новая 10', 54, 11, 2, 8900000),
(2, 1, N'Ул. Полевая 1', 100, 1, 3, 15000000), (2, 2, N'Ул. Полевая 2', 110, 1, 3, 16000000),
(2, 3, N'Ул. Полевая 3', 120, 1, 4, 17000000), (2, 4, N'Ул. Полевая 4', 130, 1, 4, 18000000),
(2, 5, N'Ул. Полевая 5', 140, 1, 5, 19000000),(6, 11, N'Московская обл., Истра, дачный пос., 15', 80.0, 1, 3, 12000000),  
(7, 12, N'Москва, ул. Автозаводская, 8', 25.0, 1, 1, 2500000), (8, 13, N'МО, Солнечногорский р-н, 25 км', 600.0, NULL, 0, 4500000),  
(9, 14, N'Москва, Рублевское ш., 10', 180.0, 3, 4, 45000000), (10, 15, N'Москва, ЦАО, ул. Тверская, 1', 120.0, 14, 3, 75000000),           
(11, 1, N'Москва, ул. Профсоюзная, 25', 28.0, 5, 1, 6500000),  (12, 2, N'Москва, ул. Бахрушина, 4', 95.0, 3, 2, 22000000),                  
(13, 3, N'МО, Рублево-Успенское ш., 5', 350.0, 2, 5, 120000000), (14, 4, N'Москва, ул. Магазинная, 12', 150.0, 1, 0, 35000000),               
(15, 5, N'МО, Подольск, Заводская, 1', 2000.0, 1, 0, 85000000),  (1, 6, N'Москва, ул. Весенняя, 7', 42.0, 4, 2, 9200000),
(2, 7, N'МО, Красногорск, ул. Лесная, 12', 135.0, 2, 4, 21000000),(3, 8, N'Москва, ул. Сретенка, 3', 14.0, 2, 1, 4300000),
(4, 9, N'Москва, БЦ "Белые Сады", оф. 45', 68.0, 7, 0, 19000000),(5, 10, N'МО, Дмитров, Индустриальная, 8', 450.0, 1, 0, 32000000);
GO


INSERT INTO [demand] ( [id_buyer], [id_type],  [min_area], [max_area],  [min_price], [max_price], [min_floor], [max_floor], [min_rooms], [max_rooms], [D_date])
VALUES 
(1, 1, 30.0, 60.0, 5000000, 12000000, 1, 4, 2, 2, '2026-04-01'), (2, 2, 100.0, 200.0, 15000000, 30000000, 1, 1, 4, 4, '2026-04-02'),
(3, 1, 40.0, 50.0, 8000000, 10000000, 1, 2, 3, 4, '2026-04-03'), (4, 1, 50.0, 70.0, 10000000, 16000000, 4, 7, 1, 1, '2026-04-04'),
(5, 3, 10.0, 20.0, 3000000, 6000000, 2, 5, 1, 3, '2026-04-05'), (6, 2, 90.0, 150.0, 17000000, 25000000, 2, 2, 3, 3, '2026-04-06'),
(7, 4, 40.0, 60.0, 25000000, 40000000, 4, 4, 1, 1, '2026-04-07'), (8, 5, 400.0, 800.0, 30000000, 60000000, 2, 2, NULL, NULL, '2026-04-08'),
(9, 1, 70.0, 90.0, 15000000, 20000000, 1, 2, 2, 2, '2026-04-09'),(10, 1, 30.0, 40.0, 7000000, 9000000, 5, 7, 3, 3, '2026-04-10'),
(1, 2, 80.0, 130.0, 12000000, 20000000, 1, 3, 3, 4, '2026-04-11'),(2, 3, 12.0, 20.0, 3000000, 5500000, 1, 5, 1, 1, '2026-04-12'),
(3, 4, 40.0, 70.0, 18000000, 30000000, 3, 10, 1, 2, '2026-04-13'),(4, 5, 300.0, 600.0, 25000000, 45000000, 1, 1, NULL, NULL, '2026-04-14'),
(5, 6, 60.0, 100.0, 8000000, 15000000, 1, 2, 3, 4, '2026-04-15'),(6, 7, 20.0, 30.0, 1500000, 3000000, 1, 1, 1, 1, '2026-04-16'),
(7, 8, 500.0, 1000.0, 3000000, 7000000, NULL, NULL, NULL, NULL, '2026-04-17'),(8, 9, 120.0, 200.0, 25000000, 45000000, 2, 4, 3, 5, '2026-04-18'),
(9, 10, 80.0, 150.0, 50000000, 90000000, 10, 25, 2, 4, '2026-04-19'),(10, 11, 25.0, 35.0, 5000000, 8000000, 3, 8, 1, 1, '2026-04-20'),
(11, 12, 70.0, 110.0, 15000000, 28000000, 2, 6, 2, 3, '2026-04-21'),(12, 13, 200.0, 400.0, 70000000, 150000000, 1, 3, 4, 6, '2026-04-22'),
(13, 14, 100.0, 180.0, 20000000, 45000000, 1, 2, NULL, NULL, '2026-04-23'),(14, 15, 800.0, 2500.0, 50000000, 120000000, 1, 1, NULL, NULL, '2026-04-24'),
(15, 1, 35.0, 55.0, 7500000, 12000000, 2, 8, 1, 2, '2026-04-25'),(1, 4, 50.0, 80.0, 22000000, 38000000, 5, 15, 2, 3, '2026-04-26'),
(2, 5, 400.0, 700.0, 28000000, 55000000, 1, 1, NULL, NULL, '2026-04-27'),(3, 1, 45.0, 65.0, 9000000, 14000000, 1, 6, 2, 3, '2026-04-28'),
(4, 2, 90.0, 160.0, 14000000, 26000000, 1, 3, 3, 5, '2026-04-29'),(5, 3, 10.0, 18.0, 2800000, 5200000, 1, 4, 1, 1, '2026-04-30'),
(6, 6, 65.0, 110.0, 10000000, 18000000, 1, 2, 3, 4, '2026-05-01'),(7, 7, 22.0, 28.0, 1800000, 2800000, 1, 1, 1, 1, '2026-05-02'),
(8, 8, 550.0, 900.0, 4000000, 6000000, NULL, NULL, NULL, NULL, '2026-05-03'),(9, 9, 130.0, 210.0, 30000000, 50000000, 2, 4, 3, 5, '2026-05-04'),
(10, 10, 90.0, 160.0, 60000000, 100000000, 12, 28, 3, 5, '2026-05-05'),(11, 11, 28.0, 38.0, 6000000, 8500000, 4, 9, 1, 1, '2026-05-06'),
(12, 12, 80.0, 120.0, 18000000, 30000000, 2, 7, 2, 3, '2026-05-07'),(13, 13, 250.0, 450.0, 85000000, 160000000, 1, 3, 4, 6, '2026-05-08'),
(14, 14, 120.0, 200.0, 25000000, 50000000, 1, 2, NULL, NULL, '2026-05-09'),(15, 15, 1000.0, 3000.0, 70000000, 150000000, 1, 1, NULL, NULL, '2026-05-10'),
(1, 1, 40.0, 70.0, 8000000, 13000000, 3, 9, 2, 3, '2026-05-11'),(2, 2, 85.0, 140.0, 13000000, 24000000, 1, 3, 3, 4, '2026-05-12'),
(3, 3, 14.0, 22.0, 3500000, 6000000, 1, 5, 1, 1, '2026-05-13'),(4, 4, 45.0, 75.0, 20000000, 35000000, 4, 12, 1, 2, '2026-05-14'),
(5, 5, 350.0, 650.0, 30000000, 50000000, 1, 1, NULL, NULL, '2026-05-15'),(6, 6, 70.0, 120.0, 10000000, 18000000, 1, 2, 3, 4, '2026-05-16'),
(7, 7, 24.0, 32.0, 2000000, 3200000, 1, 1, 1, 1, '2026-05-17'),(8, 8, 600.0, 1100.0, 4500000, 8000000, NULL, NULL, NULL, NULL, '2026-05-18'),
(9, 9, 140.0, 220.0, 35000000, 55000000, 2, 5, 3, 5, '2026-05-19'),(10, 10, 100.0, 170.0, 70000000, 110000000, 15, 30, 3, 5, '2026-05-20');
GO


INSERT INTO [deal] ([id_offer], [id_buyer], [id_seller], [date], [amount])
VALUES 
(1, 1, 1, '2026-04-10', 14900000), (2, 2, 2, '2026-04-12', 24500000),
(3, 3, 3, '2026-04-15', 8800000), (5, 4, 5, '2026-04-16', 10500000),
(4, 5, 4, '2026-04-17', 5000000), (6, 6, 6, '2026-04-18', 18000000),
(7, 7, 7, '2026-04-19', 30000000), (8, 8, 8, '2026-04-20', 44000000),
(9, 9, 9, '2026-04-21', 17000000), (10, 10, 10, '2026-04-22', 7500000),
(11, 2, 3, '2026-04-23', 16200000),(12, 4, 5, '2026-04-24', 27500000),
(13, 6, 7, '2026-04-25', 9300000),(14, 8, 9, '2026-04-26', 5400000),
(15, 10, 11, '2026-04-27', 12800000),(16, 12, 13, '2026-04-28', 19200000),
(17, 14, 15, '2026-04-29', 34500000),(18, 1, 2, '2026-04-30', 49000000),
(19, 3, 4, '2026-05-01', 18200000),(20, 5, 6, '2026-05-02', 7900000),
(21, 7, 8, '2026-05-03', 8100000),(22, 9, 10, '2026-05-04', 8400000),
(23, 11, 12, '2026-05-05', 8600000),(24, 13, 14, '2026-05-06', 8800000),
(25, 15, 1, '2026-05-07', 9000000),(26, 2, 3, '2026-05-08', 9200000),
(27, 4, 5, '2026-05-09', 15500000),(28, 6, 7, '2026-05-10', 16500000),
(29, 8, 9, '2026-05-11', 17500000),(30, 10, 11, '2026-05-12', 18500000),
(31, 12, 13, '2026-05-13', 19500000),(32, 14, 15, '2026-05-14', 20500000),
(33, 1, 2, '2026-05-15', 12000000),(34, 3, 4, '2026-05-16', 12500000),
(35, 5, 6, '2026-05-17', 13000000),(36, 7, 8, '2026-05-18', 13500000),
(37, 9, 10, '2026-05-19', 14000000),(38, 11, 12, '2026-05-20', 14500000),
(39, 13, 14, '2026-05-21', 15000000),(40, 15, 1, '2026-05-22', 15500000),
(41, 2, 3, '2026-05-23', 16000000),(42, 4, 5, '2026-05-24', 16500000),
(43, 6, 7, '2026-05-25', 17000000),(44, 8, 9, '2026-05-26', 17500000),
(45, 10, 11, '2026-05-27', 18000000),(46, 12, 13, '2026-05-28', 18500000),
(47, 14, 15, '2026-05-29', 19000000),(48, 1, 2, '2026-05-30', 19500000),
(49, 3, 4, '2026-05-31', 20000000),(50, 5, 6, '2026-06-01', 20500000);
GO
UPDATE [offer] SET [O_date] = '2026-04-01' WHERE [id_offer] BETWEEN 1 AND 10;
UPDATE [offer] SET [O_date] = '2026-04-15' WHERE [id_offer] BETWEEN 11 AND 20;
UPDATE [offer] SET [O_date] = '2026-05-01' WHERE [id_offer] BETWEEN 21 AND 35;
UPDATE [offer] SET [O_date] = '2026-05-15' WHERE [id_offer] BETWEEN 36 AND 50;



-- 1. Список предложений недвижимости по заданному виду 
SELECT o.address, o.area, o.price, t.name as [Тип]
FROM [offer] o
JOIN [property_type] t ON o.id_type = t.id_type
WHERE t.name = N'Квартира';
GO

-- 2. Список покупателей по фамилии
SELECT * FROM [buyer] WHERE [last_name] LIKE N'Смирнова%';
GO

-- 3. Список сделок по заданному продавцу 
SELECT d.date, d.amount, s.last_name as [Продавец], b.last_name as [Покупатель]
FROM [deal] d
JOIN [seller] s ON d.id_seller = s.id_seller
JOIN [buyer] b ON d.id_buyer = b.id_buyer
WHERE s.last_name = N'Иванов';
GO

-- 4. Статистика по количеству и сумме сделок за период (апрель 2026)
SELECT 
    COUNT([id_deal]) AS [Количество сделок], 
    SUM([amount]) AS [Общая сумма сделок],
    AVG([amount]) AS [Средний чек]
FROM [deal]
WHERE [date] BETWEEN '2026-04-01' AND '2026-04-30';
GO

-- 5. Поиск предложений, подходящих под конкретный спрос
SELECT * FROM [offer]
WHERE [id_type] = 1 
  AND [area] BETWEEN 40 AND 60
  AND [price] <= 12000000;
GO

-- 6. Список видов недвижимости по заданному названию 
PRINT '=== 6. Виды недвижимости по названию "Квартира" ===';
SELECT * FROM [property_type] WHERE [name] = N'Квартира';
GO

-- 7. Список видов недвижимости по заданному описанию
PRINT '=== 7. Виды недвижимости по описанию, содержащему "жилой" ===';
SELECT * FROM [property_type] WHERE [description] LIKE N'%жилой%';
GO

-- 8. Список предложений по заданному адресу
PRINT '=== 8. Предложения по адресу с "Тверская" ===';
SELECT * FROM [offer] WHERE [address] LIKE N'%Тверская%';
GO

-- 9. Список спросов по заданному виду (Квартира)
PRINT '=== 9. Спросы на квартиры ===';
SELECT d.*, t.name 
FROM [demand] d 
JOIN [property_type] t ON d.id_type = t.id_type 
WHERE t.name = N'Квартира';
GO

-- 10. Список спросов по заданной цене 
PRINT '=== 10. Спросы с максимальной ценой до 10 млн ===';
SELECT * FROM [demand] WHERE [max_price] <= 10000000;
GO

-- 11. Список продавцов по заданному телефону
PRINT '=== 11. Продавец с телефоном 89001112233 ===';
SELECT * FROM [seller] WHERE [phone] = '89001112233';
GO

-- 12. Список покупателей по заданному телефону
PRINT '=== 12. Покупатель с телефоном 89991112233 ===';
SELECT * FROM [buyer] WHERE [phone] = '89991112233';
GO

-- 13. Список сделок по заданному покупателю (
PRINT '=== 13. Сделки покупателя Смирнова ===';
SELECT d.*, s.last_name AS seller_last, b.last_name AS buyer_last
FROM [deal] d
JOIN [seller] s ON d.id_seller = s.id_seller
JOIN [buyer] b ON d.id_buyer = b.id_buyer
WHERE b.last_name = N'Смирнова';
GO

-- 14. Статистика по количеству и сумме предложений за период (апрель 2026)
PRINT '=== 14. Статистика по предложениям за апрель 2026 ===';
SELECT 
    COUNT(*) AS [Количество предложений],
    SUM(price) AS [Общая сумма],
    AVG(price) AS [Средняя цена]
FROM [offer]
WHERE [O_date] BETWEEN '2026-04-01' AND '2026-04-30';
GO

-- 15. Статистика по количеству и сумме спросов за период (апрель 2026)
PRINT '=== 15. Статистика по спросам за апрель 2026 ===';
SELECT 
    COUNT(*) AS [Количество спросов],
    AVG(min_price) AS [Средняя минимальная цена],
    AVG(max_price) AS [Средняя максимальная цена]
FROM [demand]
WHERE [D_date] BETWEEN '2026-04-01' AND '2026-04-30';
GO




PRINT 'Тест 1: Ошибка CHECK (Цена не может быть отрицательной)';
BEGIN TRY
    INSERT INTO [offer] (id_type, id_seller, address, area, floor, kol_rooms, price)
    VALUES (1, 1, 'Test Error', 50, 1, 1, -500);
END TRY
BEGIN CATCH
    PRINT 'Успешно: Ограничение CheckPrice сработало!';
END CATCH
GO

PRINT 'Тест 2: Ошибка Foreign Key (Типа недвижимости 999 не существует)';
BEGIN TRY
    INSERT INTO [offer] (id_type, id_seller, address, area, floor, kol_rooms, price)
    VALUES (999, 1, 'Test Error', 50, 1, 1, 5000000);
END TRY
BEGIN CATCH
    PRINT 'Успешно: Внешний ключ связывает/Relationship12 сработал!';
END CATCH
GO

PRINT 'Тест 3: Проверка IDENTITY (ID должен присвоиться автоматически)';
INSERT INTO [property_type] ([name], [description]) VALUES (N'Тестовый тип', N'Проверка ID');
SELECT TOP 1 * FROM [property_type] ORDER BY [id_type] DESC;
GO
DELETE FROM [property_type] WHERE [name] = N'Тестовый тип';


PRINT '=== Тест 4: Проверка UNIQUE на паспорт продавца (должна быть ошибка) ===';
BEGIN TRY
    INSERT INTO [seller] (last_name, first_name, middle_name, address, phone, passport)
    VALUES (N'Дубов', N'Иван', N'Иванович', N'Москва', '89000000000', '4500 123456'); 
    PRINT 'ОШИБКА: UNIQUE constraint не сработал!';
END TRY
BEGIN CATCH
    PRINT 'Успешно: UNIQUE constraint на паспорт сработал!';
END CATCH
GO

PRINT '=== Тест 5: Проверка CHECK на area > 0 (должна быть ошибка) ===';
BEGIN TRY
    INSERT INTO [offer] (id_type, id_seller, address, area, floor, kol_rooms, price)
    VALUES (1, 1, 'Test', -10, 1, 1, 1000000);
    PRINT 'ОШИБКА: CHECK на area не сработал!';
END TRY
BEGIN CATCH
    PRINT 'Успешно: CHECK на area сработал!';
END CATCH
GO

PRINT '=== Тест 6: Вставка корректного спроса с NULL (должна пройти успешно) ===';
BEGIN TRY
    INSERT INTO [demand] (id_buyer, id_type, min_area, max_area, min_price, max_price, min_floor, max_floor, min_rooms, max_rooms, D_date)
    VALUES (1, 8, 500, 1000, 3000000, 5000000, NULL, NULL, NULL, NULL, '2026-06-01');
    PRINT 'Успешно: NULL допустимы в CHECK';
END TRY
BEGIN CATCH
    PRINT 'ОШИБКА: CHECK не пропустил NULL';
END CATCH
GO

DELETE FROM [demand] WHERE D_date = '2026-06-01' AND id_buyer = 1 AND id_type = 8;
GO

