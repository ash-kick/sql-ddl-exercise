CREATE TABLE "doctors" (
  "id" integer PRIMARY KEY,
  "fist_name" text,
  "last_name" text,
  "specialty" text
);

CREATE TABLE "patients" (
  "id" integer PRIMARY KEY,
  "first_name" text,
  "last_name" text
);

CREATE TABLE "visits" (
  "id" integer PRIMARY KEY,
  "patient_id" integer,
  "doctor_id" integer,
  "date" timestamp
);

CREATE TABLE "diagnosis" (
  "id" integer PRIMARY KEY,
  "visit_id" integer,
  "disease_id" integer
);

CREATE TABLE "diseases" (
  "id" integer PRIMARY KEY,
  "name" text
);

ALTER TABLE "visits" ADD FOREIGN KEY ("patient_id") REFERENCES "patients" ("id");

ALTER TABLE "visits" ADD FOREIGN KEY ("doctor_id") REFERENCES "doctors" ("id");

ALTER TABLE "diagnosis" ADD FOREIGN KEY ("visit_id") REFERENCES "visits" ("id");

ALTER TABLE "diagnosis" ADD FOREIGN KEY ("disease_id") REFERENCES "diseases" ("id");
