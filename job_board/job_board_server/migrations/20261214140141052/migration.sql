BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "application" (
    "id" bigserial PRIMARY KEY,
    "jobPostId" bigint NOT NULL,
    "candidateId" text NOT NULL,
    "coverNote" text NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "application_unique_idx" ON "application" USING btree ("jobPostId", "candidateId");
CREATE INDEX "application_candidate_idx" ON "application" USING btree ("candidateId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "job_post" (
    "id" bigserial PRIMARY KEY,
    "employerId" text NOT NULL,
    "title" text NOT NULL,
    "company" text NOT NULL,
    "jobType" text NOT NULL,
    "location" text NOT NULL,
    "description" text NOT NULL,
    "deadline" timestamp without time zone NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "job_post_status_deadline_idx" ON "job_post" USING btree ("status", "deadline");
CREATE INDEX "job_post_employer_idx" ON "job_post" USING btree ("employerId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "resume_file" (
    "id" bigserial PRIMARY KEY,
    "applicationId" bigint NOT NULL,
    "candidateId" text NOT NULL,
    "employerId" text NOT NULL,
    "fileName" text NOT NULL,
    "mimeType" text NOT NULL,
    "sizeBytes" bigint NOT NULL,
    "bytes" bytea NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "resume_file_app_idx" ON "resume_file" USING btree ("applicationId");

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
-- MIGRATION VERSION FOR job_board
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('job_board', '20261214140141052', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261214140141052', "timestamp" = now();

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
