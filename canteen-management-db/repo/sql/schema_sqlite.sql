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
	`AdminID`			INTEGER, 
	`Username`			varchar, 
	`PasswordHash`			varchar, 
	`FullName`			varchar
);

CREATE TABLE `Canteen`
 (
	`CanteenID`			INTEGER, 
	`CanteenName`			varchar, 
	`SubName`			varchar, 
	`Location`			varchar, 
	`UserType`			varchar, 
	`Status`			varchar, 
	`Phone`			varchar, 
	`Description`			varchar
);

CREATE TABLE `CanteenDish`
 (
	`CanteenDishID`			INTEGER, 
	`CanteenID`			INTEGER, 
	`DishID`			INTEGER, 
	`Price`			REAL, 
	`IsAvailable`			INTEGER, 
	`AvailableStart`			DateTime, 
	`AvailableEnd`			DateTime, 
	`AvailableTimeNote`			varchar, 
	`ComboNote`			varchar
);

CREATE TABLE `Dish`
 (
	`DishID`			INTEGER, 
	`DishName`			varchar, 
	`Category`			varchar, 
	`TasteTags`			varchar, 
	`Description`			TEXT
);

CREATE TABLE `Holiday`
 (
	`HolidayID`			INTEGER, 
	`HolidayDate`			DateTime, 
	`HolidayName`			varchar
);

CREATE TABLE `OperatingHours`
 (
	`HoursID`			INTEGER, 
	`CanteenID`			INTEGER, 
	`DayType`			varchar, 
	`OpenTime`			DateTime, 
	`CloseTime`			DateTime, 
	`Notes`			varchar
);

CREATE TABLE `SystemLog`
 (
	`LogID`			INTEGER, 
	`AdminID`			INTEGER, 
	`ActionType`			varchar, 
	`TableName`			varchar, 
	`ActionTime`			DateTime, 
	`Description`			TEXT
);

CREATE TABLE `UserPreferenceTemp`
 (
	`QueryID`			INTEGER, 
	`QueryText`			varchar, 
	`QueryTime`			DateTime, 
	`ResultCount`			INTEGER
);


