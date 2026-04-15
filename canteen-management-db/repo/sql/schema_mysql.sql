-- ----------------------------------------------------------
-- MDB Tools - A library for reading MS Access database files
-- Copyright (C) 2000-2011 Brian Bruns and others.
-- Files in libmdb are licensed under LGPL and the utilities under
-- the GPL, see COPYING.LIB and COPYING files respectively.
-- Check out http://mdbtools.sourceforge.net
-- ----------------------------------------------------------

-- That file uses encoding UTF-8

CREATE TABLE `Admin`
 (
	`AdminID`			int not null auto_increment unique, 
	`Username`			varchar (255), 
	`PasswordHash`			varchar (255), 
	`FullName`			varchar (50)
);

-- CREATE INDEXES ...
ALTER TABLE `Admin` ADD INDEX `AdminID` (`AdminID`);
ALTER TABLE `Admin` ADD PRIMARY KEY (`AdminID`);
ALTER TABLE `Admin` ADD UNIQUE INDEX `Username` (`Username`);

CREATE TABLE `Canteen`
 (
	`CanteenID`			int not null auto_increment unique, 
	`CanteenName`			varchar (255), 
	`SubName`			varchar (255), 
	`Location`			varchar (255), 
	`UserType`			varchar (255), 
	`Status`			varchar (255), 
	`Phone`			varchar (255), 
	`Description`			varchar (255)
);

-- CREATE INDEXES ...
ALTER TABLE `Canteen` ADD INDEX `CanteenID` (`CanteenID`);
ALTER TABLE `Canteen` ADD PRIMARY KEY (`CanteenID`);

CREATE TABLE `CanteenDish`
 (
	`CanteenDishID`			int not null auto_increment unique, 
	`CanteenID`			int, 
	`DishID`			int, 
	`Price`			float, 
	`IsAvailable`			boolean NOT NULL, 
	`AvailableStart`			datetime, 
	`AvailableEnd`			datetime, 
	`AvailableTimeNote`			varchar (255), 
	`ComboNote`			varchar (255)
);

-- CREATE INDEXES ...
ALTER TABLE `CanteenDish` ADD INDEX `CanteenDishID` (`CanteenDishID`);
ALTER TABLE `CanteenDish` ADD INDEX `CanteenID` (`CanteenID`);
ALTER TABLE `CanteenDish` ADD INDEX `DishID` (`DishID`);
ALTER TABLE `CanteenDish` ADD PRIMARY KEY (`CanteenDishID`);

CREATE TABLE `Dish`
 (
	`DishID`			int not null auto_increment unique, 
	`DishName`			varchar (150) NOT NULL, 
	`Category`			varchar (30), 
	`TasteTags`			varchar (100), 
	`Description`			text
);

-- CREATE INDEXES ...
ALTER TABLE `Dish` ADD INDEX `DishID` (`DishID`);
ALTER TABLE `Dish` ADD PRIMARY KEY (`DishID`);

CREATE TABLE `Holiday`
 (
	`HolidayID`			int not null auto_increment unique, 
	`HolidayDate`			date, 
	`HolidayName`			varchar (50)
);

-- CREATE INDEXES ...
ALTER TABLE `Holiday` ADD INDEX `HolidayID` (`HolidayID`);
ALTER TABLE `Holiday` ADD PRIMARY KEY (`HolidayID`);

CREATE TABLE `OperatingHours`
 (
	`HoursID`			int not null auto_increment unique, 
	`CanteenID`			int, 
	`DayType`			varchar (20) NOT NULL, 
	`OpenTime`			datetime, 
	`CloseTime`			datetime, 
	`Notes`			varchar (255)
);

-- CREATE INDEXES ...
ALTER TABLE `OperatingHours` ADD INDEX `CanteenID` (`CanteenID`);
ALTER TABLE `OperatingHours` ADD INDEX `HoursID` (`HoursID`);
ALTER TABLE `OperatingHours` ADD PRIMARY KEY (`HoursID`);

CREATE TABLE `SystemLog`
 (
	`LogID`			int not null auto_increment unique, 
	`AdminID`			int, 
	`ActionType`			varchar (20) NOT NULL, 
	`TableName`			varchar (50), 
	`ActionTime`			datetime, 
	`Description`			text
);

-- CREATE INDEXES ...
ALTER TABLE `SystemLog` ADD INDEX `AdminID` (`AdminID`);
ALTER TABLE `SystemLog` ADD INDEX `LogID` (`LogID`);
ALTER TABLE `SystemLog` ADD PRIMARY KEY (`LogID`);

CREATE TABLE `UserPreferenceTemp`
 (
	`QueryID`			int not null auto_increment unique, 
	`QueryText`			varchar (255), 
	`QueryTime`			datetime, 
	`ResultCount`			int
);

-- CREATE INDEXES ...
ALTER TABLE `UserPreferenceTemp` ADD PRIMARY KEY (`QueryID`);
ALTER TABLE `UserPreferenceTemp` ADD INDEX `QueryID` (`QueryID`);


-- CREATE Relationships ...
ALTER TABLE `SystemLog` ADD CONSTRAINT `SystemLog_AdminID_fk` FOREIGN KEY (`AdminID`) REFERENCES `Admin`(`AdminID`);
ALTER TABLE `CanteenDish` ADD CONSTRAINT `CanteenDish_CanteenID_fk` FOREIGN KEY (`CanteenID`) REFERENCES `Canteen`(`CanteenID`) ON UPDATE CASCADE ON DELETE CASCADE;
ALTER TABLE `OperatingHours` ADD CONSTRAINT `OperatingHours_CanteenID_fk` FOREIGN KEY (`CanteenID`) REFERENCES `Canteen`(`CanteenID`) ON UPDATE CASCADE ON DELETE CASCADE;
ALTER TABLE `CanteenDish` ADD CONSTRAINT `CanteenDish_DishID_fk` FOREIGN KEY (`DishID`) REFERENCES `Dish`(`DishID`) ON UPDATE CASCADE ON DELETE CASCADE;
ALTER TABLE `MSysNavPaneGroups` ADD CONSTRAINT `MSysNavPaneGroups_GroupCategoryID_fk` FOREIGN KEY (`GroupCategoryID`) REFERENCES `MSysNavPaneGroupCategories`(`Id`) ON UPDATE CASCADE ON DELETE CASCADE;
ALTER TABLE `MSysNavPaneGroupToObjects` ADD CONSTRAINT `MSysNavPaneGroupToObjects_GroupID_fk` FOREIGN KEY (`GroupID`) REFERENCES `MSysNavPaneGroups`(`Id`) ON UPDATE CASCADE ON DELETE CASCADE;
