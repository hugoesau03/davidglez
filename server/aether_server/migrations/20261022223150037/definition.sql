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
-- Class AppUser as table app_user
--
CREATE TABLE "app_user" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid,
    "email" text NOT NULL,
    "name" text NOT NULL,
    "role" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "app_user_email_idx" ON "app_user" USING btree ("email");

--
-- Class AuditLog as table audit_log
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
-- Class Event as table event
--
CREATE TABLE "event" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "clientId" uuid NOT NULL,
    "type" text NOT NULL,
    "date" timestamp without time zone NOT NULL,
    "place" text,
    "status" text NOT NULL DEFAULT 'prospecto'::text,
    "coordinatorUserId" uuid,
    "quoteFormId" uuid,
    "portalToken" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "event_portal_token_idx" ON "event" USING btree ("portalToken");

--
-- Class EventClient as table event_client
--
CREATE TABLE "event_client" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "name" text NOT NULL,
    "phone" text,
    "email" text,
    "origin" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- Class PricingRule as table pricing_rule
--
CREATE TABLE "pricing_rule" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "name" text NOT NULL,
    "type" text NOT NULL,
    "orderIndex" bigint NOT NULL DEFAULT 0,
    "percentageValue" double precision,
    "fixedValue" bigint,
    "weekdays" json,
    "eventTypes" json,
    "validFrom" timestamp without time zone,
    "validUntil" timestamp without time zone,
    "active" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- Class Quote as table quote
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
-- Class QuoteCategory as table quote_category
--
CREATE TABLE "quote_category" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "formId" uuid NOT NULL,
    "name" text NOT NULL,
    "orderIndex" bigint NOT NULL DEFAULT 0,
    "imageUrl" text,
    "active" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- Class QuoteField as table quote_field
--
CREATE TABLE "quote_field" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "categoryId" uuid NOT NULL,
    "label" text NOT NULL,
    "type" text NOT NULL,
    "role" text NOT NULL DEFAULT 'ninguno'::text,
    "orderIndex" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- Class QuoteForm as table quote_form
--
CREATE TABLE "quote_form" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "name" text NOT NULL,
    "eventTypes" json,
    "guestsLabel" text NOT NULL DEFAULT 'Invitados'::text,
    "guestsMin" bigint NOT NULL DEFAULT 10,
    "guestsMax" bigint NOT NULL DEFAULT 500,
    "guestsStep" bigint NOT NULL DEFAULT 1,
    "version" bigint NOT NULL DEFAULT 1,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- Class QuoteLine as table quote_line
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
-- Class QuoteOption as table quote_option
--
CREATE TABLE "quote_option" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "fieldId" uuid NOT NULL,
    "name" text NOT NULL,
    "photoUrl" text,
    "price" bigint NOT NULL,
    "cost" bigint NOT NULL DEFAULT 0,
    "unit" text NOT NULL,
    "capacity" bigint,
    "inventoryItemId" uuid,
    "maxQuantity" bigint,
    "active" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- Class Tenant as table tenant
--
CREATE TABLE "tenant" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "name" text NOT NULL,
    "subdomain" text NOT NULL,
    "customDomain" text,
    "logoUrl" text,
    "primaryColor" text,
    "secondaryColor" text,
    "plan" text NOT NULL DEFAULT 'fundador'::text,
    "ivaIncluido" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "tenant_subdomain_idx" ON "tenant" USING btree ("subdomain");

--
-- Class CloudStorageEntry as table serverpod_cloud_storage
--
CREATE TABLE "serverpod_cloud_storage" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "addedTime" timestamp without time zone NOT NULL,
    "expiration" timestamp without time zone,
    "byteData" bytea NOT NULL,
    "verified" boolean NOT NULL,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_path_idx" ON "serverpod_cloud_storage" USING btree ("storageId", "path");
CREATE INDEX "serverpod_cloud_storage_expiration" ON "serverpod_cloud_storage" USING btree ("expiration");

--
-- Class CloudStorageDirectDownloadEntry as table serverpod_cloud_storage_direct_download
--
CREATE TABLE "serverpod_cloud_storage_direct_download" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "downloadFileName" text,
    "contentType" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_download_auth_key" ON "serverpod_cloud_storage_direct_download" USING btree ("authKey");
CREATE INDEX "serverpod_cloud_storage_direct_download_expiration" ON "serverpod_cloud_storage_direct_download" USING btree ("expiration");

--
-- Class CloudStorageDirectUploadEntry as table serverpod_cloud_storage_direct_upload
--
CREATE TABLE "serverpod_cloud_storage_direct_upload" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "maxFileSize" bigint NOT NULL DEFAULT 10485760,
    "contentLength" bigint,
    "preventOverwrite" boolean NOT NULL DEFAULT false,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_upload_storage_path" ON "serverpod_cloud_storage_direct_upload" USING btree ("storageId", "path");

--
-- Class FutureCallEntry as table serverpod_future_call
--
CREATE TABLE "serverpod_future_call" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "serializedObject" text,
    "serverId" text NOT NULL,
    "identifier" text,
    "scheduling" json
);

-- Indexes
CREATE INDEX "serverpod_future_call_time_idx" ON "serverpod_future_call" USING btree ("time");
CREATE INDEX "serverpod_future_call_serverId_idx" ON "serverpod_future_call" USING btree ("serverId");
CREATE INDEX "serverpod_future_call_identifier_idx" ON "serverpod_future_call" USING btree ("identifier");

--
-- Class FutureCallClaimEntry as table serverpod_future_call_claim
--
CREATE TABLE "serverpod_future_call_claim" (
    "id" bigserial PRIMARY KEY,
    "futureCallId" bigint,
    "lastHeartbeatTime" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "future_call_unique_idx" ON "serverpod_future_call_claim" USING btree ("futureCallId");

--
-- Class ServerHealthConnectionInfo as table serverpod_health_connection_info
--
CREATE TABLE "serverpod_health_connection_info" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "active" bigint NOT NULL,
    "closing" bigint NOT NULL,
    "idle" bigint NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_connection_info_timestamp_idx" ON "serverpod_health_connection_info" USING btree ("timestamp", "serverId", "granularity");

--
-- Class ServerHealthMetric as table serverpod_health_metric
--
CREATE TABLE "serverpod_health_metric" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "isHealthy" boolean NOT NULL,
    "value" double precision NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_metric_timestamp_idx" ON "serverpod_health_metric" USING btree ("timestamp", "serverId", "name", "granularity");

--
-- Class LogEntry as table serverpod_log
--
CREATE TABLE "serverpod_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "reference" text,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "logLevel" bigint NOT NULL,
    "message" text NOT NULL,
    "error" text,
    "stackTrace" text,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_log_sessionLogId_idx" ON "serverpod_log" USING btree ("sessionLogId", "order");

--
-- Class MessageLogEntry as table serverpod_message_log
--
CREATE TABLE "serverpod_message_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "serverId" text NOT NULL,
    "messageId" bigint NOT NULL,
    "endpoint" text NOT NULL,
    "messageName" text NOT NULL,
    "duration" double precision NOT NULL,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_message_log_sessionLogId_idx" ON "serverpod_message_log" USING btree ("sessionLogId", "order");

--
-- Class MethodInfo as table serverpod_method
--
CREATE TABLE "serverpod_method" (
    "id" bigserial PRIMARY KEY,
    "endpoint" text NOT NULL,
    "method" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_method_endpoint_method_idx" ON "serverpod_method" USING btree ("endpoint", "method");

--
-- Class DatabaseMigrationVersion as table serverpod_migrations
--
CREATE TABLE "serverpod_migrations" (
    "id" bigserial PRIMARY KEY,
    "module" text NOT NULL,
    "version" text NOT NULL,
    "timestamp" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_migrations_ids" ON "serverpod_migrations" USING btree ("module");

--
-- Class QueryLogEntry as table serverpod_query_log
--
CREATE TABLE "serverpod_query_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "query" text NOT NULL,
    "duration" double precision NOT NULL,
    "numRows" bigint,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_query_log_sessionLogId_idx" ON "serverpod_query_log" USING btree ("sessionLogId", "order");

--
-- Class ReadWriteTestEntry as table serverpod_readwrite_test
--
CREATE TABLE "serverpod_readwrite_test" (
    "id" bigserial PRIMARY KEY,
    "number" bigint NOT NULL
);

--
-- Class RuntimeSettings as table serverpod_runtime_settings
--
CREATE TABLE "serverpod_runtime_settings" (
    "id" bigserial PRIMARY KEY,
    "logSettings" json NOT NULL,
    "logSettingsOverrides" json NOT NULL,
    "logServiceCalls" boolean NOT NULL,
    "logMalformedCalls" boolean NOT NULL
);

--
-- Class SessionLogEntry as table serverpod_session_log
--
CREATE TABLE "serverpod_session_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "module" text,
    "endpoint" text,
    "method" text,
    "duration" double precision,
    "numQueries" bigint,
    "slow" boolean,
    "error" text,
    "stackTrace" text,
    "authenticatedUserId" bigint,
    "userId" text,
    "isOpen" boolean,
    "touched" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_session_log_serverid_idx" ON "serverpod_session_log" USING btree ("serverId");
CREATE INDEX "serverpod_session_log_time_idx" ON "serverpod_session_log" USING btree ("time");
CREATE INDEX "serverpod_session_log_touched_idx" ON "serverpod_session_log" USING btree ("touched");
CREATE INDEX "serverpod_session_log_isopen_idx" ON "serverpod_session_log" USING btree ("isOpen");

--
-- Foreign relations for "app_user" table
--
ALTER TABLE ONLY "app_user"
    ADD CONSTRAINT "app_user_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "audit_log" table
--
ALTER TABLE ONLY "audit_log"
    ADD CONSTRAINT "audit_log_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "event" table
--
ALTER TABLE ONLY "event"
    ADD CONSTRAINT "event_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "event"
    ADD CONSTRAINT "event_fk_1"
    FOREIGN KEY("clientId")
    REFERENCES "event_client"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "event"
    ADD CONSTRAINT "event_fk_2"
    FOREIGN KEY("coordinatorUserId")
    REFERENCES "app_user"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "event"
    ADD CONSTRAINT "event_fk_3"
    FOREIGN KEY("quoteFormId")
    REFERENCES "quote_form"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "event_client" table
--
ALTER TABLE ONLY "event_client"
    ADD CONSTRAINT "event_client_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "pricing_rule" table
--
ALTER TABLE ONLY "pricing_rule"
    ADD CONSTRAINT "pricing_rule_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "quote" table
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
-- Foreign relations for "quote_category" table
--
ALTER TABLE ONLY "quote_category"
    ADD CONSTRAINT "quote_category_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "quote_category"
    ADD CONSTRAINT "quote_category_fk_1"
    FOREIGN KEY("formId")
    REFERENCES "quote_form"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "quote_field" table
--
ALTER TABLE ONLY "quote_field"
    ADD CONSTRAINT "quote_field_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "quote_field"
    ADD CONSTRAINT "quote_field_fk_1"
    FOREIGN KEY("categoryId")
    REFERENCES "quote_category"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "quote_form" table
--
ALTER TABLE ONLY "quote_form"
    ADD CONSTRAINT "quote_form_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "quote_line" table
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
-- Foreign relations for "quote_option" table
--
ALTER TABLE ONLY "quote_option"
    ADD CONSTRAINT "quote_option_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "quote_option"
    ADD CONSTRAINT "quote_option_fk_1"
    FOREIGN KEY("fieldId")
    REFERENCES "quote_field"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_future_call_claim" table
--
ALTER TABLE ONLY "serverpod_future_call_claim"
    ADD CONSTRAINT "serverpod_future_call_claim_fk_0"
    FOREIGN KEY("futureCallId")
    REFERENCES "serverpod_future_call"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_log" table
--
ALTER TABLE ONLY "serverpod_log"
    ADD CONSTRAINT "serverpod_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_message_log" table
--
ALTER TABLE ONLY "serverpod_message_log"
    ADD CONSTRAINT "serverpod_message_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_query_log" table
--
ALTER TABLE ONLY "serverpod_query_log"
    ADD CONSTRAINT "serverpod_query_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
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
