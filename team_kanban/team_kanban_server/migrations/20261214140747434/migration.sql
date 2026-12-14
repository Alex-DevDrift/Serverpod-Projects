BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "board" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "description" text NOT NULL,
    "inviteCode" text NOT NULL,
    "ownerId" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "board_invite_idx" ON "board" USING btree ("inviteCode");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "board_card" (
    "id" bigserial PRIMARY KEY,
    "boardId" bigint NOT NULL,
    "columnId" bigint NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "assigneeId" text,
    "dueDate" timestamp without time zone,
    "sortOrder" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "board_card_col_idx" ON "board_card" USING btree ("boardId", "columnId", "sortOrder");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "board_column" (
    "id" bigserial PRIMARY KEY,
    "boardId" bigint NOT NULL,
    "title" text NOT NULL,
    "sortOrder" bigint NOT NULL
);

-- Indexes
CREATE INDEX "board_column_board_idx" ON "board_column" USING btree ("boardId", "sortOrder");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "board_member" (
    "id" bigserial PRIMARY KEY,
    "boardId" bigint NOT NULL,
    "userId" text NOT NULL,
    "role" text NOT NULL,
    "joinedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "board_member_unique_idx" ON "board_member" USING btree ("boardId", "userId");
CREATE INDEX "board_member_user_idx" ON "board_member" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "card_comment" (
    "id" bigserial PRIMARY KEY,
    "cardId" bigint NOT NULL,
    "authorId" text NOT NULL,
    "body" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "card_comment_card_idx" ON "card_comment" USING btree ("cardId", "createdAt");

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
-- MIGRATION VERSION FOR team_kanban
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('team_kanban', '20261214140747434', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261214140747434', "timestamp" = now();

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
