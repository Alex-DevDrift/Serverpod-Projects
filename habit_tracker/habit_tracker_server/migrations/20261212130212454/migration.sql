BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "check_in" (
    "id" bigserial PRIMARY KEY,
    "habitId" bigint NOT NULL,
    "ownerId" text NOT NULL,
    "date" text NOT NULL,
    "done" boolean NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "check_in_unique_idx" ON "check_in" USING btree ("habitId", "date");
CREATE INDEX "check_in_owner_idx" ON "check_in" USING btree ("ownerId", "date");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "due_reminder" (
    "id" bigserial PRIMARY KEY,
    "ownerId" text NOT NULL,
    "habitId" bigint NOT NULL,
    "habitName" text NOT NULL,
    "message" text NOT NULL,
    "dueAt" timestamp without time zone NOT NULL,
    "dismissed" boolean NOT NULL
);

-- Indexes
CREATE INDEX "due_reminder_owner_idx" ON "due_reminder" USING btree ("ownerId", "dismissed");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "habit" (
    "id" bigserial PRIMARY KEY,
    "ownerId" text NOT NULL,
    "name" text NOT NULL,
    "target" text NOT NULL,
    "reminderTime" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "habit_owner_idx" ON "habit" USING btree ("ownerId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_profile" (
    "id" bigserial PRIMARY KEY,
    "userId" text NOT NULL,
    "displayName" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "user_profile_user_id_idx" ON "user_profile" USING btree ("userId");


--
-- MIGRATION VERSION FOR habit_tracker
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('habit_tracker', '20261212130212454', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261212130212454', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
