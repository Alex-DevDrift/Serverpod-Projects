BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "event" (
    "id" bigserial PRIMARY KEY,
    "organiserId" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "venueZone" text NOT NULL,
    "startsAt" timestamp without time zone NOT NULL,
    "endsAt" timestamp without time zone NOT NULL,
    "capacity" bigint NOT NULL,
    "photoMimeType" text,
    "photoBytes" bytea,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "event_starts_idx" ON "event" USING btree ("startsAt");
CREATE INDEX "event_organiser_idx" ON "event" USING btree ("organiserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "event_reminder" (
    "id" bigserial PRIMARY KEY,
    "eventId" bigint NOT NULL,
    "userId" text NOT NULL,
    "eventTitle" text NOT NULL,
    "message" text NOT NULL,
    "dueAt" timestamp without time zone NOT NULL,
    "dismissed" boolean NOT NULL
);

-- Indexes
CREATE INDEX "event_reminder_user_idx" ON "event_reminder" USING btree ("userId", "dismissed");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "rsvp" (
    "id" bigserial PRIMARY KEY,
    "eventId" bigint NOT NULL,
    "userId" text NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "rsvp_unique_idx" ON "rsvp" USING btree ("eventId", "userId");
CREATE INDEX "rsvp_event_status_idx" ON "rsvp" USING btree ("eventId", "status", "createdAt");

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
-- MIGRATION VERSION FOR club_events
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('club_events', '20261214133553922', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261214133553922', "timestamp" = now();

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
