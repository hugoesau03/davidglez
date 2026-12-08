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
-- Class Announcement as table announcement
--
CREATE TABLE "announcement" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "eventId" uuid NOT NULL,
    "title" text NOT NULL,
    "body" text NOT NULL,
    "createdByUserId" uuid,
    "readByClientAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "announcement_event_idx" ON "announcement" USING btree ("eventId");

--
-- Class AppUser as table app_user
--
CREATE TABLE "app_user" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid,
    "authUserId" uuid,
    "email" text NOT NULL,
    "name" text NOT NULL,
    "role" text NOT NULL,
    "active" boolean NOT NULL DEFAULT true,
    "permissions" json,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "app_user_email_idx" ON "app_user" USING btree ("email");
CREATE UNIQUE INDEX "app_user_auth_user_idx" ON "app_user" USING btree ("authUserId");

--
-- Class Appointment as table appointment
--
CREATE TABLE "appointment" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "eventId" uuid,
    "responsibleUserId" uuid,
    "type" text NOT NULL,
    "title" text NOT NULL,
    "startsAt" timestamp without time zone NOT NULL,
    "durationMinutes" bigint NOT NULL DEFAULT 60,
    "place" text,
    "status" text NOT NULL DEFAULT 'pendiente'::text,
    "confirmation" text NOT NULL DEFAULT 'sinConfirmar'::text,
    "reminderSentAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "appointment_starts_idx" ON "appointment" USING btree ("tenantId", "startsAt");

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
    "actor" text NOT NULL,
    "userId" uuid,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "audit_log_entity_idx" ON "audit_log" USING btree ("entity", "entityId");

--
-- Class ClosedDay as table closed_day
--
CREATE TABLE "closed_day" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "date" timestamp without time zone NOT NULL,
    "note" text,
    "closedByUserId" uuid,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "closed_day_tenant_date_idx" ON "closed_day" USING btree ("tenantId", "date");

--
-- Class ElementoMapa as table elemento_mapa
--
CREATE TABLE "elemento_mapa" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "eventId" uuid NOT NULL,
    "shape" text NOT NULL,
    "label" text NOT NULL,
    "x" double precision NOT NULL,
    "y" double precision NOT NULL,
    "width" double precision NOT NULL,
    "height" double precision NOT NULL
);

-- Indexes
CREATE INDEX "elemento_mapa_evento_idx" ON "elemento_mapa" USING btree ("tenantId", "eventId");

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
    "guests" bigint,
    "notes" text,
    "inviteMessage" text,
    "inviteDressCode" text,
    "inviteGiftLinks" json,
    "coordinatorUserId" uuid,
    "quoteFormId" uuid,
    "quoteItems" json,
    "quoteGuestsMin" bigint,
    "quoteGuestsMax" bigint,
    "portalTokenHash" text,
    "portalTokenExpiresAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "event_portal_token_hash_idx" ON "event" USING btree ("portalTokenHash");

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
    "utmSource" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- Class EventCost as table event_cost
--
CREATE TABLE "event_cost" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "eventId" uuid NOT NULL,
    "vendorName" text,
    "concept" text NOT NULL,
    "category" text,
    "amount" bigint NOT NULL,
    "paid" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "event_cost_event_idx" ON "event_cost" USING btree ("eventId");

--
-- Class EventModule as table event_module
--
CREATE TABLE "event_module" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "eventId" uuid NOT NULL,
    "module" text NOT NULL,
    "active" boolean NOT NULL DEFAULT true,
    "closesAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "event_module_unique_idx" ON "event_module" USING btree ("eventId", "module");

--
-- Class EventPayment as table event_payment
--
CREATE TABLE "event_payment" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "eventId" uuid NOT NULL,
    "concept" text NOT NULL,
    "amount" bigint NOT NULL,
    "dueDate" timestamp without time zone NOT NULL,
    "status" text NOT NULL DEFAULT 'pendiente'::text,
    "method" text,
    "paidAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "event_payment_event_idx" ON "event_payment" USING btree ("eventId");

--
-- Class EventTask as table event_task
--
CREATE TABLE "event_task" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "eventId" uuid NOT NULL,
    "title" text NOT NULL,
    "dueDate" timestamp without time zone,
    "done" boolean NOT NULL DEFAULT false,
    "doneAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "event_task_event_idx" ON "event_task" USING btree ("eventId");

--
-- Class EventType as table event_type
--
CREATE TABLE "event_type" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "key" text NOT NULL,
    "name" text NOT NULL,
    "color" text,
    "active" boolean NOT NULL DEFAULT true,
    "sortOrder" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "event_type_clave_idx" ON "event_type" USING btree ("tenantId", "key");

--
-- Class ExtraEvento as table extra_evento
--
CREATE TABLE "extra_evento" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "eventId" uuid NOT NULL,
    "service" text NOT NULL,
    "detail" text NOT NULL,
    "inspirationPhotos" json,
    "budget" bigint,
    "amount" bigint,
    "status" text NOT NULL,
    "revision" bigint NOT NULL DEFAULT 1,
    "history" json NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "extra_evento_event_idx" ON "extra_evento" USING btree ("tenantId", "eventId");

--
-- Class Guest as table guest
--
CREATE TABLE "guest" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "eventId" uuid NOT NULL,
    "name" text NOT NULL,
    "phone" text,
    "seatsAssigned" bigint NOT NULL DEFAULT 1,
    "seatsConfirmed" bigint,
    "tableLabel" text,
    "personalMessage" text,
    "openedAt" timestamp without time zone,
    "lastOpenedAt" timestamp without time zone,
    "openCount" bigint NOT NULL DEFAULT 0,
    "respondedAt" timestamp without time zone,
    "rsvp" text NOT NULL DEFAULT 'pendiente'::text,
    "optOut" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "guest_event_idx" ON "guest" USING btree ("eventId");

--
-- Class GuestCheckin as table guest_checkin
--
CREATE TABLE "guest_checkin" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "guestId" uuid NOT NULL,
    "eventId" uuid NOT NULL,
    "people" bigint NOT NULL,
    "scannedByUserId" uuid,
    "scannedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "guest_checkin_guest_idx" ON "guest_checkin" USING btree ("guestId");
CREATE INDEX "guest_checkin_event_idx" ON "guest_checkin" USING btree ("eventId");

--
-- Class InventoryItem as table inventory_item
--
CREATE TABLE "inventory_item" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "name" text NOT NULL,
    "category" text,
    "photoUrl" text,
    "total" bigint NOT NULL,
    "cost" bigint NOT NULL DEFAULT 0,
    "inMaintenance" bigint NOT NULL DEFAULT 0,
    "active" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "inventory_item_tenant_idx" ON "inventory_item" USING btree ("tenantId");

--
-- Class InventoryReservation as table inventory_reservation
--
CREATE TABLE "inventory_reservation" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "itemId" uuid NOT NULL,
    "eventId" uuid NOT NULL,
    "quantity" bigint NOT NULL,
    "outDate" timestamp without time zone NOT NULL,
    "returnDate" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "inventory_reservation_item_idx" ON "inventory_reservation" USING btree ("itemId");
CREATE INDEX "inventory_reservation_event_idx" ON "inventory_reservation" USING btree ("eventId");

--
-- Class MesaEvento as table mesa_evento
--
CREATE TABLE "mesa_evento" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "eventId" uuid NOT NULL,
    "label" text NOT NULL,
    "capacity" bigint NOT NULL DEFAULT 10,
    "x" double precision NOT NULL DEFAULT 40.0,
    "y" double precision NOT NULL DEFAULT 40.0,
    "shape" text NOT NULL DEFAULT 'redonda'::text,
    "width" double precision NOT NULL DEFAULT 170.0,
    "height" double precision NOT NULL DEFAULT 160.0
);

-- Indexes
CREATE UNIQUE INDEX "mesa_evento_label_idx" ON "mesa_evento" USING btree ("tenantId", "eventId", "label");

--
-- Class Notificacion as table notificacion
--
CREATE TABLE "notificacion" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "userId" uuid NOT NULL,
    "eventId" uuid,
    "kind" text NOT NULL,
    "title" text NOT NULL,
    "body" text NOT NULL,
    "dedupeKey" text,
    "readAt" timestamp without time zone,
    "pushedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "notificacion_usuario_idx" ON "notificacion" USING btree ("userId", "createdAt");
CREATE UNIQUE INDEX "notificacion_clave_idx" ON "notificacion" USING btree ("userId", "dedupeKey");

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
-- Class ProgramItem as table program_item
--
CREATE TABLE "program_item" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "eventId" uuid NOT NULL,
    "minuteOfDay" bigint NOT NULL,
    "title" text NOT NULL,
    "notes" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "program_item_event_idx" ON "program_item" USING btree ("eventId");

--
-- Class Quote as table quote
--
CREATE TABLE "quote" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "eventId" uuid NOT NULL,
    "formId" uuid,
    "version" bigint NOT NULL,
    "status" text NOT NULL DEFAULT 'borrador'::text,
    "eventDate" timestamp without time zone NOT NULL,
    "eventType" text NOT NULL,
    "guests" bigint NOT NULL,
    "selectedCategoryIds" json NOT NULL,
    "singleAnswers" json NOT NULL,
    "multipleAnswers" json NOT NULL,
    "quantityAnswers" json NOT NULL,
    "customizationNotes" json,
    "inspirationPhotos" json,
    "customerBudgets" json,
    "offeredAmounts" json,
    "ivaIncluido" boolean NOT NULL,
    "adjustments" json NOT NULL,
    "manualAdjustments" json,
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
    "formId" uuid,
    "name" text NOT NULL,
    "orderIndex" bigint NOT NULL DEFAULT 0,
    "imageUrl" text,
    "active" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- Class QuoteChangeRequest as table quote_change_request
--
CREATE TABLE "quote_change_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "tenantId" uuid NOT NULL,
    "eventId" uuid NOT NULL,
    "proposal" text NOT NULL,
    "description" text NOT NULL,
    "total" bigint NOT NULL,
    "budgetLabels" json,
    "status" text NOT NULL DEFAULT 'pendiente'::text,
    "resolvedByUserId" uuid,
    "resolvedAt" timestamp without time zone,
    "quoteId" uuid,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "quote_change_request_event_idx" ON "quote_change_request" USING btree ("eventId", "status");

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
    "items" json,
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
    "photoUrls" json,
    "price" bigint NOT NULL,
    "cost" bigint NOT NULL DEFAULT 0,
    "unit" text NOT NULL,
    "capacity" bigint,
    "inventoryItemId" uuid,
    "maxQuantity" bigint,
    "acceptsBudget" boolean NOT NULL DEFAULT false,
    "requiredInQuote" boolean NOT NULL DEFAULT false,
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
    "logoOnLightUrl" text,
    "primaryColor" text,
    "secondaryColor" text,
    "plan" text NOT NULL DEFAULT 'fundador'::text,
    "ivaIncluido" boolean NOT NULL DEFAULT false,
    "quoteValidityDays" bigint NOT NULL DEFAULT 15,
    "paymentMethods" json,
    "paymentPlanTemplate" json,
    "baseChecklist" json,
    "siteHeadline" text,
    "siteSubheadline" text,
    "siteWhatsapp" text,
    "sitePhone" text,
    "siteEmail" text,
    "siteAddress" text,
    "siteInstagram" text,
    "siteFacebook" text,
    "siteEventsDone" bigint,
    "siteRating" double precision,
    "siteFaq" json,
    "siteAbout" text,
    "siteHeroImageUrl" text,
    "siteHeroVideoUrl" text,
    "siteReelUrl" text,
    "siteAboutImageUrl" text,
    "siteBannerImageUrl" text,
    "siteReviews" json,
    "siteGallery" json,
    "siteCelebrations" json,
    "siteProcess" json,
    "siteValues" json,
    "siteMaxEventsPerDay" bigint NOT NULL DEFAULT 1,
    "privacyNoticeUrl" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "tenant_subdomain_idx" ON "tenant" USING btree ("subdomain");

--
-- Class WhatsappMessage as table whatsapp_message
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
-- Class AnonymousAccount as table serverpod_auth_idp_anonymous_account
--
CREATE TABLE "serverpod_auth_idp_anonymous_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- Class AppleAccount as table serverpod_auth_idp_apple_account
--
CREATE TABLE "serverpod_auth_idp_apple_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userIdentifier" text NOT NULL,
    "refreshToken" text NOT NULL,
    "refreshTokenRequestedWithBundleIdentifier" boolean NOT NULL,
    "lastRefreshedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "email" text,
    "isEmailVerified" boolean,
    "isPrivateEmail" boolean,
    "firstName" text,
    "lastName" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_apple_account_identifier" ON "serverpod_auth_idp_apple_account" USING btree ("userIdentifier");

--
-- Class EmailAccount as table serverpod_auth_idp_email_account
--
CREATE TABLE "serverpod_auth_idp_email_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "email" text NOT NULL,
    "passwordHash" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_email" ON "serverpod_auth_idp_email_account" USING btree ("email");

--
-- Class EmailAccountPasswordResetRequest as table serverpod_auth_idp_email_account_password_reset_request
--
CREATE TABLE "serverpod_auth_idp_email_account_password_reset_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "emailAccountId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "challengeId" uuid NOT NULL,
    "setPasswordChallengeId" uuid
);

--
-- Class EmailAccountRequest as table serverpod_auth_idp_email_account_request
--
CREATE TABLE "serverpod_auth_idp_email_account_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "email" text NOT NULL,
    "challengeId" uuid NOT NULL,
    "createAccountChallengeId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_request_email" ON "serverpod_auth_idp_email_account_request" USING btree ("email");

--
-- Class FacebookAccount as table serverpod_auth_idp_facebook_account
--
CREATE TABLE "serverpod_auth_idp_facebook_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "fullName" text,
    "firstName" text,
    "lastName" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_facebook_account_user_identifier" ON "serverpod_auth_idp_facebook_account" USING btree ("userIdentifier");

--
-- Class FirebaseAccount as table serverpod_auth_idp_firebase_account
--
CREATE TABLE "serverpod_auth_idp_firebase_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "created" timestamp without time zone NOT NULL,
    "email" text,
    "phone" text,
    "userIdentifier" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_firebase_account_user_identifier" ON "serverpod_auth_idp_firebase_account" USING btree ("userIdentifier");

--
-- Class GitHubAccount as table serverpod_auth_idp_github_account
--
CREATE TABLE "serverpod_auth_idp_github_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_github_account_user_identifier" ON "serverpod_auth_idp_github_account" USING btree ("userIdentifier");

--
-- Class GoogleAccount as table serverpod_auth_idp_google_account
--
CREATE TABLE "serverpod_auth_idp_google_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "created" timestamp without time zone NOT NULL,
    "email" text NOT NULL,
    "userIdentifier" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_google_account_user_identifier" ON "serverpod_auth_idp_google_account" USING btree ("userIdentifier");

--
-- Class MicrosoftAccount as table serverpod_auth_idp_microsoft_account
--
CREATE TABLE "serverpod_auth_idp_microsoft_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_microsoft_account_user_identifier" ON "serverpod_auth_idp_microsoft_account" USING btree ("userIdentifier");

--
-- Class PasskeyAccount as table serverpod_auth_idp_passkey_account
--
CREATE TABLE "serverpod_auth_idp_passkey_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "keyId" bytea NOT NULL,
    "keyIdBase64" text NOT NULL,
    "clientDataJSON" bytea NOT NULL,
    "attestationObject" bytea NOT NULL,
    "originalChallenge" bytea NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_passkey_account_key_id_base64" ON "serverpod_auth_idp_passkey_account" USING btree ("keyIdBase64");

--
-- Class PasskeyChallenge as table serverpod_auth_idp_passkey_challenge
--
CREATE TABLE "serverpod_auth_idp_passkey_challenge" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "challenge" bytea NOT NULL
);

--
-- Class RateLimitedRequestAttempt as table serverpod_auth_idp_rate_limited_request_attempt
--
CREATE TABLE "serverpod_auth_idp_rate_limited_request_attempt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "domain" text NOT NULL,
    "source" text NOT NULL,
    "key" text NOT NULL,
    "ipAddress" text,
    "attemptedAt" timestamp without time zone NOT NULL,
    "extraData" json
);

-- Indexes
CREATE INDEX "serverpod_auth_idp_rate_limited_request_attempt_composite" ON "serverpod_auth_idp_rate_limited_request_attempt" USING btree ("domain", "source", "key", "attemptedAt");

--
-- Class SecretChallenge as table serverpod_auth_idp_secret_challenge
--
CREATE TABLE "serverpod_auth_idp_secret_challenge" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "challengeCodeHash" text NOT NULL
);

--
-- Class RefreshToken as table serverpod_auth_core_jwt_refresh_token
--
CREATE TABLE "serverpod_auth_core_jwt_refresh_token" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "extraClaims" text,
    "method" text NOT NULL,
    "fixedSecret" bytea NOT NULL,
    "rotatingSecretHash" text NOT NULL,
    "lastUpdatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "serverpod_auth_core_jwt_refresh_token_last_updated_at" ON "serverpod_auth_core_jwt_refresh_token" USING btree ("lastUpdatedAt");

--
-- Class UserProfile as table serverpod_auth_core_profile
--
CREATE TABLE "serverpod_auth_core_profile" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userName" text,
    "fullName" text,
    "email" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "imageId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_profile_user_profile_email_auth_user_id" ON "serverpod_auth_core_profile" USING btree ("authUserId");

--
-- Class UserProfileImage as table serverpod_auth_core_profile_image
--
CREATE TABLE "serverpod_auth_core_profile_image" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userProfileId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "url" text NOT NULL
);

--
-- Class ServerSideSession as table serverpod_auth_core_session
--
CREATE TABLE "serverpod_auth_core_session" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastUsedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expiresAt" timestamp without time zone,
    "expireAfterUnusedFor" bigint,
    "sessionKeyHash" bytea NOT NULL,
    "sessionKeySalt" bytea NOT NULL,
    "method" text NOT NULL
);

--
-- Class AuthUser as table serverpod_auth_core_user
--
CREATE TABLE "serverpod_auth_core_user" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "scopeNames" json NOT NULL,
    "blocked" boolean NOT NULL
);

--
-- Foreign relations for "announcement" table
--
ALTER TABLE ONLY "announcement"
    ADD CONSTRAINT "announcement_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "announcement"
    ADD CONSTRAINT "announcement_fk_1"
    FOREIGN KEY("eventId")
    REFERENCES "event"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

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
-- Foreign relations for "appointment" table
--
ALTER TABLE ONLY "appointment"
    ADD CONSTRAINT "appointment_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "appointment"
    ADD CONSTRAINT "appointment_fk_1"
    FOREIGN KEY("eventId")
    REFERENCES "event"("id")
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
-- Foreign relations for "closed_day" table
--
ALTER TABLE ONLY "closed_day"
    ADD CONSTRAINT "closed_day_fk_0"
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
-- Foreign relations for "event_cost" table
--
ALTER TABLE ONLY "event_cost"
    ADD CONSTRAINT "event_cost_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "event_cost"
    ADD CONSTRAINT "event_cost_fk_1"
    FOREIGN KEY("eventId")
    REFERENCES "event"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "event_module" table
--
ALTER TABLE ONLY "event_module"
    ADD CONSTRAINT "event_module_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "event_module"
    ADD CONSTRAINT "event_module_fk_1"
    FOREIGN KEY("eventId")
    REFERENCES "event"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "event_payment" table
--
ALTER TABLE ONLY "event_payment"
    ADD CONSTRAINT "event_payment_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "event_payment"
    ADD CONSTRAINT "event_payment_fk_1"
    FOREIGN KEY("eventId")
    REFERENCES "event"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "event_task" table
--
ALTER TABLE ONLY "event_task"
    ADD CONSTRAINT "event_task_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "event_task"
    ADD CONSTRAINT "event_task_fk_1"
    FOREIGN KEY("eventId")
    REFERENCES "event"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "event_type" table
--
ALTER TABLE ONLY "event_type"
    ADD CONSTRAINT "event_type_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "guest" table
--
ALTER TABLE ONLY "guest"
    ADD CONSTRAINT "guest_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "guest"
    ADD CONSTRAINT "guest_fk_1"
    FOREIGN KEY("eventId")
    REFERENCES "event"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "guest_checkin" table
--
ALTER TABLE ONLY "guest_checkin"
    ADD CONSTRAINT "guest_checkin_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "guest_checkin"
    ADD CONSTRAINT "guest_checkin_fk_1"
    FOREIGN KEY("guestId")
    REFERENCES "guest"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "inventory_item" table
--
ALTER TABLE ONLY "inventory_item"
    ADD CONSTRAINT "inventory_item_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "inventory_reservation" table
--
ALTER TABLE ONLY "inventory_reservation"
    ADD CONSTRAINT "inventory_reservation_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "inventory_reservation"
    ADD CONSTRAINT "inventory_reservation_fk_1"
    FOREIGN KEY("itemId")
    REFERENCES "inventory_item"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "inventory_reservation"
    ADD CONSTRAINT "inventory_reservation_fk_2"
    FOREIGN KEY("eventId")
    REFERENCES "event"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "notificacion" table
--
ALTER TABLE ONLY "notificacion"
    ADD CONSTRAINT "notificacion_fk_0"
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
-- Foreign relations for "program_item" table
--
ALTER TABLE ONLY "program_item"
    ADD CONSTRAINT "program_item_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "program_item"
    ADD CONSTRAINT "program_item_fk_1"
    FOREIGN KEY("eventId")
    REFERENCES "event"("id")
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
-- Foreign relations for "quote_change_request" table
--
ALTER TABLE ONLY "quote_change_request"
    ADD CONSTRAINT "quote_change_request_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "quote_change_request"
    ADD CONSTRAINT "quote_change_request_fk_1"
    FOREIGN KEY("eventId")
    REFERENCES "event"("id")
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
-- Foreign relations for "whatsapp_message" table
--
ALTER TABLE ONLY "whatsapp_message"
    ADD CONSTRAINT "whatsapp_message_fk_0"
    FOREIGN KEY("tenantId")
    REFERENCES "tenant"("id")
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
-- Foreign relations for "serverpod_auth_idp_anonymous_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_anonymous_account"
    ADD CONSTRAINT "serverpod_auth_idp_anonymous_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_apple_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_apple_account"
    ADD CONSTRAINT "serverpod_auth_idp_apple_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_password_reset_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_0"
    FOREIGN KEY("emailAccountId")
    REFERENCES "serverpod_auth_idp_email_account"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_1"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_2"
    FOREIGN KEY("setPasswordChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_request_fk_0"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_request_fk_1"
    FOREIGN KEY("createAccountChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_facebook_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_facebook_account"
    ADD CONSTRAINT "serverpod_auth_idp_facebook_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_firebase_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_firebase_account"
    ADD CONSTRAINT "serverpod_auth_idp_firebase_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_github_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_github_account"
    ADD CONSTRAINT "serverpod_auth_idp_github_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_google_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_google_account"
    ADD CONSTRAINT "serverpod_auth_idp_google_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_microsoft_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_microsoft_account"
    ADD CONSTRAINT "serverpod_auth_idp_microsoft_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_passkey_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_passkey_account"
    ADD CONSTRAINT "serverpod_auth_idp_passkey_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_jwt_refresh_token" table
--
ALTER TABLE ONLY "serverpod_auth_core_jwt_refresh_token"
    ADD CONSTRAINT "serverpod_auth_core_jwt_refresh_token_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_profile" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_1"
    FOREIGN KEY("imageId")
    REFERENCES "serverpod_auth_core_profile_image"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
    DEFERRABLE INITIALLY DEFERRED;

--
-- Foreign relations for "serverpod_auth_core_profile_image" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile_image"
    ADD CONSTRAINT "serverpod_auth_core_profile_image_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "serverpod_auth_core_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_session" table
--
ALTER TABLE ONLY "serverpod_auth_core_session"
    ADD CONSTRAINT "serverpod_auth_core_session_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR aether
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('aether', '20261202222711301-mapa-editable', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261202222711301-mapa-editable', "timestamp" = now();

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
