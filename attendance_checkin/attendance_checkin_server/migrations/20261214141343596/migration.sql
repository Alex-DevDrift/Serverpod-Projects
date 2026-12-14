BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "attendance_session" (
    "id" bigserial PRIMARY KEY,
    "organiserId" text NOT NULL,
    "title" text NOT NULL,
    "code" text NOT NULL,
    "status" text NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "attendance_session_code_idx" ON "attendance_session" USING btree ("code");
CREATE INDEX "attendance_session_org_idx" ON "attendance_session" USING btree ("organiserId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "check_in" (
    "id" bigserial PRIMARY KEY,
    "sessionId" bigint NOT NULL,
    "participantId" text NOT NULL,
    "participantName" text NOT NULL,
    "checkedInAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "check_in_unique_idx" ON "check_in" USING btree ("sessionId", "participantId");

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
-- MIGRATION VERSION FOR attendance_checkin
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('attendance_checkin', '20261214141343596', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261214141343596', "timestamp" = now();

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
