BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "tenant" ADD COLUMN "quoteValidityDays" bigint NOT NULL DEFAULT 15;
ALTER TABLE "tenant" ADD COLUMN "paymentMethods" json;
ALTER TABLE "tenant" ADD COLUMN "paymentPlanTemplate" json;
ALTER TABLE "tenant" ADD COLUMN "baseChecklist" json;
ALTER TABLE "tenant" ADD COLUMN "siteHeadline" text;
ALTER TABLE "tenant" ADD COLUMN "siteSubheadline" text;
ALTER TABLE "tenant" ADD COLUMN "siteWhatsapp" text;
ALTER TABLE "tenant" ADD COLUMN "sitePhone" text;
ALTER TABLE "tenant" ADD COLUMN "siteEmail" text;
ALTER TABLE "tenant" ADD COLUMN "siteAddress" text;
ALTER TABLE "tenant" ADD COLUMN "siteInstagram" text;
ALTER TABLE "tenant" ADD COLUMN "siteFacebook" text;
ALTER TABLE "tenant" ADD COLUMN "siteEventsDone" bigint;
ALTER TABLE "tenant" ADD COLUMN "siteRating" double precision;
ALTER TABLE "tenant" ADD COLUMN "siteFaq" json;

--
-- MIGRATION VERSION FOR aether
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('aether', '20261027194652053', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261027194652053', "timestamp" = now();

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
