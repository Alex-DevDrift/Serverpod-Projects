BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "expense" (
    "id" bigserial PRIMARY KEY,
    "groupId" bigint NOT NULL,
    "payerId" text NOT NULL,
    "title" text NOT NULL,
    "amountCents" bigint NOT NULL,
    "splitType" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "expense_group_idx" ON "expense" USING btree ("groupId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "expense_group" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "description" text NOT NULL,
    "inviteCode" text NOT NULL,
    "createdByUserId" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "expense_group_invite_idx" ON "expense_group" USING btree ("inviteCode");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "expense_share" (
    "id" bigserial PRIMARY KEY,
    "expenseId" bigint NOT NULL,
    "userId" text NOT NULL,
    "shareCents" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "expense_share_unique_idx" ON "expense_share" USING btree ("expenseId", "userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "group_member" (
    "id" bigserial PRIMARY KEY,
    "groupId" bigint NOT NULL,
    "userId" text NOT NULL,
    "role" text NOT NULL,
    "joinedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "group_member_unique_idx" ON "group_member" USING btree ("groupId", "userId");
CREATE INDEX "group_member_user_idx" ON "group_member" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "settlement" (
    "id" bigserial PRIMARY KEY,
    "groupId" bigint NOT NULL,
    "fromUserId" text NOT NULL,
    "toUserId" text NOT NULL,
    "amountCents" bigint NOT NULL,
    "note" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "settlement_group_idx" ON "settlement" USING btree ("groupId", "createdAt");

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
-- MIGRATION VERSION FOR expense_splitter
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('expense_splitter', '20261214132849890', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261214132849890', "timestamp" = now();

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
