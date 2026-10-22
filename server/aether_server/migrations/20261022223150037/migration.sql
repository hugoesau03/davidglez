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
CREATE TABLE "audit_log" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "entity" text NOT NULL,
    "entityId" uuid NOT NULL,
    "action" text NOT NULL,
    "before" text,
    "after" text,
    "userId" uuid,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "audit_log_entity_idx" ON "audit_log" USING btree ("entity", "entityId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "quote" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "eventId" uuid NOT NULL,
    "formId" uuid NOT NULL,
    "version" bigint NOT NULL,
    "status" text NOT NULL DEFAULT 'borrador'::text,
    "eventDate" timestamp without time zone NOT NULL,
    "eventType" text NOT NULL,
    "guests" bigint NOT NULL,
    "selectedCategoryIds" json NOT NULL,
    "singleAnswers" json NOT NULL,
    "multipleAnswers" json NOT NULL,
    "quantityAnswers" json NOT NULL,
    "ivaIncluido" boolean NOT NULL,
    "adjustments" json NOT NULL,
    "subtotal" bigint NOT NULL,
    "base" bigint NOT NULL,
    "iva" bigint NOT NULL,
    "total" bigint NOT NULL,
    "estimatedCost" bigint NOT NULL,
    "tables" bigint NOT NULL,
    "tableCapacity" bigint NOT NULL,
    "sentAt" timestamp without time zone,
    "acceptedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "quote_event_version_idx" ON "quote" USING btree ("eventId", "version");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "quote_line" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "quoteId" uuid NOT NULL,
    "categoryId" uuid NOT NULL,
    "categoryName" text NOT NULL,
    "fieldId" uuid NOT NULL,
    "fieldLabel" text NOT NULL,
    "optionId" uuid NOT NULL,
    "optionName" text NOT NULL,
    "unit" text NOT NULL,
    "quantity" bigint NOT NULL,
    "unitPrice" bigint NOT NULL,
    "amount" bigint NOT NULL,
    "unitCost" bigint NOT NULL,
    "totalCost" bigint NOT NULL,
    "inventoryItemId" uuid,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "audit_log"
    ADD CONSTRAINT "audit_log_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "quote"
    ADD CONSTRAINT "quote_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "quote"
    ADD CONSTRAINT "quote_fk_1"
    FOREIGN KEY("eventId")
    REFERENCES "event"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "quote"
    ADD CONSTRAINT "quote_fk_2"
    FOREIGN KEY("formId")
    REFERENCES "quote_form"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "quote_line"
    ADD CONSTRAINT "quote_line_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "quote_line"
    ADD CONSTRAINT "quote_line_fk_1"
    FOREIGN KEY("quoteId")
    REFERENCES "quote"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR aether
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('aether', '20261022223150037', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261022223150037', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260824182259319', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182259319', "timestamp" = now();


COMMIT;
