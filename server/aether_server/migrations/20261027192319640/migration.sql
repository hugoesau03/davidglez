BEGIN;

--
-- Function: gen_random_uuid_v7()
-- Source: https://gist.github.com/kjmph/5bd772b2c2df145aa645b837da7eca74
-- License: MIT (copyright notice included on the generator source code).
--
create or replace function gen_random_uuid_v7()
returns uuid
as $$
begin
  -- use random v4 uuid as starting point (which has the same variant we need)
  -- then overlay timestamp
  -- then set version 7 by flipping the 2 and 1 bit in the version 4 string
  return encode(
    set_bit(
      set_bit(
        overlay(uuid_send(gen_random_uuid())
                placing substring(int8send(floor(extract(epoch from clock_timestamp()) * 1000)::bigint) from 3)
                from 1 for 6
        ),
        52, 1
      ),
      53, 1
    ),
    'hex')::uuid;
end
$$
language plpgsql
volatile;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "whatsapp_message" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "guestId" uuid,
    "eventId" uuid,
    "toPhone" text NOT NULL,
    "template" text NOT NULL,
    "params" text NOT NULL DEFAULT '[]'::text,
    "status" text NOT NULL DEFAULT 'encolado'::text,
    "providerMessageId" text,
    "attempts" bigint NOT NULL DEFAULT 0,
    "lastError" text,
    "nextAttemptAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "whatsapp_message_queue_idx" ON "whatsapp_message" USING btree ("status", "nextAttemptAt");
CREATE INDEX "whatsapp_message_provider_idx" ON "whatsapp_message" USING btree ("providerMessageId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "whatsapp_message"
    ADD CONSTRAINT "whatsapp_message_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR aether
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('aether', '20261027192319640', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261027192319640', "timestamp" = now();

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
