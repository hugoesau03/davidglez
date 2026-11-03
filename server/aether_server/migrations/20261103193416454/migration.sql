BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "event_client" ADD COLUMN "utmSource" text;
--
-- ACTION ALTER TABLE
--
ALTER TABLE "tenant" ADD COLUMN "siteAbout" text;
ALTER TABLE "tenant" ADD COLUMN "siteHeroImageUrl" text;
ALTER TABLE "tenant" ADD COLUMN "siteReviews" json;
ALTER TABLE "tenant" ADD COLUMN "siteGallery" json;
ALTER TABLE "tenant" ADD COLUMN "siteMaxEventsPerDay" bigint NOT NULL DEFAULT 1;

--
-- MIGRATION VERSION FOR aether
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('aether', '20261103193416454', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261103193416454', "timestamp" = now();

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
