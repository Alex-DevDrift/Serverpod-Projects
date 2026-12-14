BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "community" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "description" text NOT NULL,
    "mode" text NOT NULL,
    "inviteCode" text NOT NULL,
    "createdByUserId" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "community_invite_code_idx" ON "community" USING btree ("inviteCode");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "community_member" (
    "id" bigserial PRIMARY KEY,
    "communityId" bigint NOT NULL,
    "userId" text NOT NULL,
    "role" text NOT NULL,
    "status" text NOT NULL,
    "joinedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "community_member_unique_idx" ON "community_member" USING btree ("communityId", "userId");
CREATE INDEX "community_member_user_idx" ON "community_member" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "conversation" (
    "id" bigserial PRIMARY KEY,
    "communityId" bigint NOT NULL,
    "listingId" bigint NOT NULL,
    "initiatorId" text NOT NULL,
    "ownerId" text NOT NULL,
    "claimStatus" text NOT NULL,
    "claimAnswer" text,
    "blockedByUserId" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "conversation_unique_idx" ON "conversation" USING btree ("listingId", "initiatorId");
CREATE INDEX "conversation_community_idx" ON "conversation" USING btree ("communityId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "favourite" (
    "id" bigserial PRIMARY KEY,
    "userId" text NOT NULL,
    "listingId" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "favourite_unique_idx" ON "favourite" USING btree ("userId", "listingId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "listing" (
    "id" bigserial PRIMARY KEY,
    "communityId" bigint NOT NULL,
    "ownerId" text NOT NULL,
    "type" text NOT NULL,
    "category" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "price" bigint,
    "zone" text NOT NULL,
    "zoneNote" text NOT NULL,
    "status" text NOT NULL,
    "verificationQuestion" text,
    "expiresAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "listing_community_status_idx" ON "listing" USING btree ("communityId", "status", "createdAt");
CREATE INDEX "listing_owner_idx" ON "listing" USING btree ("ownerId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "listing_photo" (
    "id" bigserial PRIMARY KEY,
    "listingId" bigint NOT NULL,
    "mimeType" text NOT NULL,
    "sizeBytes" bigint NOT NULL,
    "bytes" bytea NOT NULL,
    "sortOrder" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "listing_photo_listing_idx" ON "listing_photo" USING btree ("listingId", "sortOrder");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "message" (
    "id" bigserial PRIMARY KEY,
    "conversationId" bigint NOT NULL,
    "senderId" text NOT NULL,
    "body" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "message_conversation_idx" ON "message" USING btree ("conversationId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "moderation_action" (
    "id" bigserial PRIMARY KEY,
    "communityId" bigint NOT NULL,
    "moderatorId" text NOT NULL,
    "action" text NOT NULL,
    "targetId" text NOT NULL,
    "reason" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "moderation_action_community_idx" ON "moderation_action" USING btree ("communityId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "report" (
    "id" bigserial PRIMARY KEY,
    "communityId" bigint NOT NULL,
    "reporterId" text NOT NULL,
    "targetType" text NOT NULL,
    "targetId" text NOT NULL,
    "reason" text NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "report_community_status_idx" ON "report" USING btree ("communityId", "status");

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
-- MIGRATION VERSION FOR community_exchange
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('community_exchange', '20261212123519513', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261212123519513', "timestamp" = now();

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
