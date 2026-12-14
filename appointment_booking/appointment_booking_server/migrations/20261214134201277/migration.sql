BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "appointment" (
    "id" bigserial PRIMARY KEY,
    "providerId" bigint NOT NULL,
    "userId" text NOT NULL,
    "startsAt" timestamp without time zone NOT NULL,
    "endsAt" timestamp without time zone NOT NULL,
    "status" text NOT NULL,
    "notes" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "appointment_provider_time_idx" ON "appointment" USING btree ("providerId", "startsAt", "status");
CREATE INDEX "appointment_user_idx" ON "appointment" USING btree ("userId", "startsAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "appointment_reminder" (
    "id" bigserial PRIMARY KEY,
    "appointmentId" bigint NOT NULL,
    "userId" text NOT NULL,
    "message" text NOT NULL,
    "dueAt" timestamp without time zone NOT NULL,
    "dismissed" boolean NOT NULL
);

-- Indexes
CREATE INDEX "appointment_reminder_user_idx" ON "appointment_reminder" USING btree ("userId", "dismissed");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "availability_rule" (
    "id" bigserial PRIMARY KEY,
    "providerId" bigint NOT NULL,
    "weekday" bigint NOT NULL,
    "startMinute" bigint NOT NULL,
    "endMinute" bigint NOT NULL,
    "slotMinutes" bigint NOT NULL
);

-- Indexes
CREATE INDEX "availability_provider_day_idx" ON "availability_rule" USING btree ("providerId", "weekday");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "provider" (
    "id" bigserial PRIMARY KEY,
    "userId" text NOT NULL,
    "displayName" text NOT NULL,
    "specialty" text NOT NULL,
    "locationZone" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "provider_user_idx" ON "provider" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_profile" (
    "id" bigserial PRIMARY KEY,
    "userId" text NOT NULL,
    "displayName" text NOT NULL,
    "role" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "user_profile_user_id_idx" ON "user_profile" USING btree ("userId");


--
-- MIGRATION VERSION FOR appointment_booking
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('appointment_booking', '20261214134201277', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261214134201277', "timestamp" = now();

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
