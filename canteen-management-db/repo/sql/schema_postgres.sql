-- ----------------------------------------------------------
-- MDB Tools - A library for reading MS Access database files
-- Copyright (C) 2000-2011 Brian Bruns and others.
-- Files in libmdb are licensed under LGPL and the utilities under
-- the GPL, see COPYING.LIB and COPYING files respectively.
-- Check out http://mdbtools.sourceforge.net
-- ----------------------------------------------------------

SET client_encoding = 'UTF-8';

CREATE TABLE IF NOT EXISTS "admin"
 (
	"adminid"			SERIAL, 
	"username"			VARCHAR (255), 
	"passwordhash"			VARCHAR (255), 
	"fullname"			VARCHAR (50)
);

-- CREATE INDEXES ...
CREATE INDEX "admin_adminid_idx" ON "admin" ("adminid");
ALTER TABLE "admin" ADD CONSTRAINT "admin_pkey" PRIMARY KEY ("adminid");
CREATE UNIQUE INDEX "admin_username_idx" ON "admin" ("username");

CREATE TABLE IF NOT EXISTS "canteen"
 (
	"canteenid"			SERIAL, 
	"canteenname"			VARCHAR (255), 
	"subname"			VARCHAR (255), 
	"location"			VARCHAR (255), 
	"usertype"			VARCHAR (255), 
	"status"			VARCHAR (255), 
	"phone"			VARCHAR (255), 
	"description"			VARCHAR (255)
);

-- CREATE INDEXES ...
CREATE INDEX "canteen_canteenid_idx" ON "canteen" ("canteenid");
ALTER TABLE "canteen" ADD CONSTRAINT "canteen_pkey" PRIMARY KEY ("canteenid");

CREATE TABLE IF NOT EXISTS "canteendish"
 (
	"canteendishid"			SERIAL, 
	"canteenid"			INTEGER, 
	"dishid"			INTEGER, 
	"price"			NUMERIC(15,2), 
	"isavailable"			BOOLEAN NOT NULL, 
	"availablestart"			TIMESTAMP WITHOUT TIME ZONE, 
	"availableend"			TIMESTAMP WITHOUT TIME ZONE, 
	"availabletimenote"			VARCHAR (255), 
	"combonote"			VARCHAR (255)
);

-- CREATE INDEXES ...
CREATE INDEX "canteendish_canteendishid_idx" ON "canteendish" ("canteendishid");
CREATE INDEX "canteendish_canteenid_idx" ON "canteendish" ("canteenid");
CREATE INDEX "canteendish_dishid_idx" ON "canteendish" ("dishid");
ALTER TABLE "canteendish" ADD CONSTRAINT "canteendish_pkey" PRIMARY KEY ("canteendishid");

CREATE TABLE IF NOT EXISTS "dish"
 (
	"dishid"			SERIAL, 
	"dishname"			VARCHAR (150) NOT NULL, 
	"category"			VARCHAR (30), 
	"tastetags"			VARCHAR (100), 
	"description"			TEXT
);

-- CREATE INDEXES ...
CREATE INDEX "dish_dishid_idx" ON "dish" ("dishid");
ALTER TABLE "dish" ADD CONSTRAINT "dish_pkey" PRIMARY KEY ("dishid");

CREATE TABLE IF NOT EXISTS "holiday"
 (
	"holidayid"			SERIAL, 
	"holidaydate"			DATE, 
	"holidayname"			VARCHAR (50)
);

-- CREATE INDEXES ...
CREATE INDEX "holiday_holidayid_idx" ON "holiday" ("holidayid");
ALTER TABLE "holiday" ADD CONSTRAINT "holiday_pkey" PRIMARY KEY ("holidayid");

CREATE TABLE IF NOT EXISTS "operatinghours"
 (
	"hoursid"			SERIAL, 
	"canteenid"			INTEGER, 
	"daytype"			VARCHAR (20) NOT NULL, 
	"opentime"			TIMESTAMP WITHOUT TIME ZONE, 
	"closetime"			TIMESTAMP WITHOUT TIME ZONE, 
	"notes"			VARCHAR (255)
);

-- CREATE INDEXES ...
CREATE INDEX "operatinghours_canteenid_idx" ON "operatinghours" ("canteenid");
CREATE INDEX "operatinghours_hoursid_idx" ON "operatinghours" ("hoursid");
ALTER TABLE "operatinghours" ADD CONSTRAINT "operatinghours_pkey" PRIMARY KEY ("hoursid");

CREATE TABLE IF NOT EXISTS "systemlog"
 (
	"logid"			SERIAL, 
	"adminid"			INTEGER, 
	"actiontype"			VARCHAR (20) NOT NULL, 
	"tablename"			VARCHAR (50), 
	"actiontime"			TIMESTAMP WITHOUT TIME ZONE, 
	"description"			TEXT
);

-- CREATE INDEXES ...
CREATE INDEX "systemlog_adminid_idx" ON "systemlog" ("adminid");
CREATE INDEX "systemlog_logid_idx" ON "systemlog" ("logid");
ALTER TABLE "systemlog" ADD CONSTRAINT "systemlog_pkey" PRIMARY KEY ("logid");

CREATE TABLE IF NOT EXISTS "userpreferencetemp"
 (
	"queryid"			SERIAL, 
	"querytext"			VARCHAR (255), 
	"querytime"			TIMESTAMP WITHOUT TIME ZONE, 
	"resultcount"			INTEGER
);

-- CREATE INDEXES ...
ALTER TABLE "userpreferencetemp" ADD CONSTRAINT "userpreferencetemp_pkey" PRIMARY KEY ("queryid");
CREATE INDEX "userpreferencetemp_queryid_idx" ON "userpreferencetemp" ("queryid");


-- CREATE Relationships ...
ALTER TABLE "SystemLog" ADD CONSTRAINT "systemlog_adminid_fk" FOREIGN KEY ("adminid") REFERENCES "Admin"("adminid") DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE "CanteenDish" ADD CONSTRAINT "canteendish_canteenid_fk" FOREIGN KEY ("canteenid") REFERENCES "Canteen"("canteenid") ON UPDATE CASCADE ON DELETE CASCADE DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE "OperatingHours" ADD CONSTRAINT "operatinghours_canteenid_fk" FOREIGN KEY ("canteenid") REFERENCES "Canteen"("canteenid") ON UPDATE CASCADE ON DELETE CASCADE DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE "CanteenDish" ADD CONSTRAINT "canteendish_dishid_fk" FOREIGN KEY ("dishid") REFERENCES "Dish"("dishid") ON UPDATE CASCADE ON DELETE CASCADE DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE "MSysNavPaneGroups" ADD CONSTRAINT "msysnavpanegroups_groupcategoryid_fk" FOREIGN KEY ("groupcategoryid") REFERENCES "MSysNavPaneGroupCategories"("id") ON UPDATE CASCADE ON DELETE CASCADE DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE "MSysNavPaneGroupToObjects" ADD CONSTRAINT "msysnavpanegrouptoobjects_groupid_fk" FOREIGN KEY ("groupid") REFERENCES "MSysNavPaneGroups"("id") ON UPDATE CASCADE ON DELETE CASCADE DEFERRABLE INITIALLY IMMEDIATE;
