BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "item" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "category" text NOT NULL,
    "description" text NOT NULL,
    "totalCopies" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "item_title_idx" ON "item" USING btree ("title");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "loan" (
    "id" bigserial PRIMARY KEY,
    "itemId" bigint NOT NULL,
    "memberId" text NOT NULL,
    "issuedByUserId" text NOT NULL,
    "issuedAt" timestamp without time zone NOT NULL,
    "dueAt" timestamp without time zone NOT NULL,
    "returnedAt" timestamp without time zone,
    "isOverdue" boolean NOT NULL
);

-- Indexes
CREATE INDEX "loan_item_returned_idx" ON "loan" USING btree ("itemId", "returnedAt");
CREATE INDEX "loan_member_idx" ON "loan" USING btree ("memberId", "issuedAt");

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
-- MIGRATION VERSION FOR library_lending
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('library_lending', '20261214134942265', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261214134942265', "timestamp" = now();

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
