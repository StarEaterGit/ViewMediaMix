BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_profile_extra" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "nickname" text,
    "nicknameNormalized" text,
    "countryCode" text,
    "birthDate" timestamp without time zone,
    "preferredLocale" text,
    "isCompleted" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "auth_user_id_unique_idx" ON "user_profile_extra" USING btree ("authUserId");
CREATE UNIQUE INDEX "nickname_normalized_unique_idx" ON "user_profile_extra" USING btree ("nicknameNormalized");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_profile_extra"
    ADD CONSTRAINT "user_profile_extra_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR view_media_mix
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('view_media_mix', '20260306094612839', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260306094612839', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20251208110333922-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110333922-v3-0-0', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20251208110420531-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110420531-v3-0-0', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_admin
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_admin', '20251229043006674', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251229043006674', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20251208110412389-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110412389-v3-0-0', "timestamp" = now();


COMMIT;
