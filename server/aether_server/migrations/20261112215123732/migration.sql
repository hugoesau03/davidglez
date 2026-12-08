BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "guest" ADD COLUMN "openedAt" timestamp without time zone;
ALTER TABLE "guest" ADD COLUMN "lastOpenedAt" timestamp without time zone;
ALTER TABLE "guest" ADD COLUMN "openCount" bigint NOT NULL DEFAULT 0;
ALTER TABLE "guest" ADD COLUMN "respondedAt" timestamp without time zone;

--
-- MIGRATION VERSION FOR aether
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('aether', '20261112215123732', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261112215123732', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260824182259319', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182259319', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20260924105404509', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260924105404509', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260924105232991', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260924105232991', "timestamp" = now();


COMMIT;
