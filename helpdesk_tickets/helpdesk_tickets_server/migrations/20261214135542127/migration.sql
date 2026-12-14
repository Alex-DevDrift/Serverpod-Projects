BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ticket" (
    "id" bigserial PRIMARY KEY,
    "requesterId" text NOT NULL,
    "assigneeId" text,
    "category" text NOT NULL,
    "priority" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "status" text NOT NULL,
    "photoMimeType" text,
    "photoBytes" bytea,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "ticket_requester_idx" ON "ticket" USING btree ("requesterId", "status");
CREATE INDEX "ticket_status_idx" ON "ticket" USING btree ("status", "priority");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ticket_comment" (
    "id" bigserial PRIMARY KEY,
    "ticketId" bigint NOT NULL,
    "authorId" text NOT NULL,
    "body" text NOT NULL,
    "isInternal" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "ticket_comment_ticket_idx" ON "ticket_comment" USING btree ("ticketId", "createdAt");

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
-- MIGRATION VERSION FOR helpdesk_tickets
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('helpdesk_tickets', '20261214135542127', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261214135542127', "timestamp" = now();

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
