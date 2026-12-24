BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "energy_trade" (
    "id" bigserial PRIMARY KEY,
    "sellerName" text NOT NULL,
    "buyerName" text NOT NULL,
    "kwhTransferred" double precision NOT NULL,
    "pricePerKwh" double precision NOT NULL,
    "co2SavedKg" double precision NOT NULL,
    "timestamp" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "grid_node" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "nodeType" text NOT NULL,
    "currentGenerationKw" double precision NOT NULL,
    "currentLoadKw" double precision NOT NULL,
    "batteryPercent" double precision NOT NULL,
    "greenCredits" double precision NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "grid_state" (
    "id" bigserial PRIMARY KEY,
    "scenarioName" text NOT NULL,
    "currentTariff" double precision NOT NULL,
    "gridFrequencyHz" double precision NOT NULL,
    "totalCo2SavedKg" double precision NOT NULL
);


--
-- MIGRATION VERSION FOR gridpulse_vpp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('gridpulse_vpp', '20261223053509614-gridpulse-vpp-phase1', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261223053509614-gridpulse-vpp-phase1', "timestamp" = now();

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
