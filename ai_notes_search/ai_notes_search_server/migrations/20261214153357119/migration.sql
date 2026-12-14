BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "api_provider_config" (
    "id" bigserial PRIMARY KEY,
    "ownerId" uuid NOT NULL,
    "providerName" text NOT NULL,
    "mode" text NOT NULL,
    "baseUrl" text NOT NULL,
    "modelName" text NOT NULL,
    "apiKey" text NOT NULL,
    "isActive" boolean NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "api_provider_owner_idx" ON "api_provider_config" USING btree ("ownerId", "updatedAt");


--
-- MIGRATION VERSION FOR ai_notes_search
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('ai_notes_search', '20261214153357119', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261214153357119', "timestamp" = now();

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
