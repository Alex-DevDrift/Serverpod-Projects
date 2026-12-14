BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "participant" (
    "id" bigserial PRIMARY KEY,
    "pollId" bigint NOT NULL,
    "participantToken" text NOT NULL,
    "displayName" text NOT NULL,
    "joinedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "participant_token_idx" ON "participant" USING btree ("pollId", "participantToken");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "poll" (
    "id" bigserial PRIMARY KEY,
    "question" text NOT NULL,
    "code" text NOT NULL,
    "hostSecret" text NOT NULL,
    "status" text NOT NULL,
    "isQuiz" boolean NOT NULL,
    "correctOptionId" bigint,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "poll_code_idx" ON "poll" USING btree ("code");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "poll_option" (
    "id" bigserial PRIMARY KEY,
    "pollId" bigint NOT NULL,
    "label" text NOT NULL,
    "sortOrder" bigint NOT NULL,
    "voteCount" bigint NOT NULL
);

-- Indexes
CREATE INDEX "poll_option_poll_idx" ON "poll_option" USING btree ("pollId", "sortOrder");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "vote" (
    "id" bigserial PRIMARY KEY,
    "pollId" bigint NOT NULL,
    "participantId" bigint NOT NULL,
    "optionId" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "vote_unique_participant_idx" ON "vote" USING btree ("pollId", "participantId");


--
-- MIGRATION VERSION FOR live_poll
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('live_poll', '20261212125354973', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261212125354973', "timestamp" = now();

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
