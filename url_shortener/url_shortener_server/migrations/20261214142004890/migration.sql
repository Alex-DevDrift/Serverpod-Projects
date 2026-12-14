BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "click" (
    "id" bigserial PRIMARY KEY,
    "linkId" bigint NOT NULL,
    "clickedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "click_link_idx" ON "click" USING btree ("linkId", "clickedAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "short_link" (
    "id" bigserial PRIMARY KEY,
    "slug" text NOT NULL,
    "targetUrl" text NOT NULL,
    "ownerId" text NOT NULL,
    "isActive" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "short_link_slug_idx" ON "short_link" USING btree ("slug");
CREATE INDEX "short_link_owner_idx" ON "short_link" USING btree ("ownerId", "createdAt");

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
-- MIGRATION VERSION FOR url_shortener
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('url_shortener', '20261214142004890', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261214142004890', "timestamp" = now();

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
