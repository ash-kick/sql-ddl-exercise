CREATE TABLE "posts" (
  "id" integer PRIMARY KEY,
  "title" text,
  "text" text,
  "user_id" integer,
  "location" text,
  "region_id" integer,
  "category_id" integer
);

CREATE TABLE "users" (
  "id" integer PRIMARY KEY,
  "username" varchar,
  "password" varchar,
  "preferred_region_id" integer,
  "first_name" text,
  "last_name" text
);

CREATE TABLE "regions" (
  "id" integer PRIMARY KEY,
  "name" text
);

CREATE TABLE "categories" (
  "id" integer PRIMARY KEY,
  "name" text
);

ALTER TABLE "posts" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "posts" ADD FOREIGN KEY ("region_id") REFERENCES "regions" ("id");

ALTER TABLE "posts" ADD FOREIGN KEY ("category_id") REFERENCES "categories" ("id");

ALTER TABLE "users" ADD FOREIGN KEY ("preferred_region_id") REFERENCES "regions" ("id");
