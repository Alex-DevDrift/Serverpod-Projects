BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "access_log" (
    "id" bigserial PRIMARY KEY,
    "fileId" bigint NOT NULL,
    "shareLinkId" bigint NOT NULL,
    "accessorLabel" text NOT NULL,
    "accessedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "access_log_file_idx" ON "access_log" USING btree ("fileId", "accessedAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "share_link" (
    "id" bigserial PRIMARY KEY,
    "fileId" bigint NOT NULL,
    "ownerId" text NOT NULL,
    "tokenHash" text NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "revokedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "share_link_hash_idx" ON "share_link" USING btree ("tokenHash");
CREATE INDEX "share_link_file_idx" ON "share_link" USING btree ("fileId", "createdAt");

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
-- ACTION CREATE TABLE
--
CREATE TABLE "vault_file" (
    "id" bigserial PRIMARY KEY,
    "ownerId" text NOT NULL,
    "fileName" text NOT NULL,
    "mimeType" text NOT NULL,
    "sizeBytes" bigint NOT NULL,
    "bytes" bytea NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "vault_file_owner_idx" ON "vault_file" USING btree ("ownerId", "createdAt");


--
-- MIGRATION VERSION FOR secure_file_vault
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('secure_file_vault', '20261214142620039', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261214142620039', "timestamp" = now();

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
