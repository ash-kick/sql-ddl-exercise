CREATE TABLE "tickets" (
  "id" int PRIMARY KEY,
  "passenger_id" int,
  "seat" varchar,
  "departure" datetime,
  "arrival" datetime,
  "airline_id" int,
  "from_location_id" int,
  "to_location_id" int
);

CREATE TABLE "passenger" (
  "id" int PRIMARY KEY,
  "first_name" varchar,
  "last_name" varchar
);

CREATE TABLE "airlines" (
  "id" int PRIMARY KEY,
  "name" varchar
);

CREATE TABLE "locations" (
  "id" int PRIMARY KEY,
  "city" varchar,
  "country" varchar
);

ALTER TABLE "tickets" ADD FOREIGN KEY ("passenger_id") REFERENCES "passenger" ("id");

ALTER TABLE "tickets" ADD FOREIGN KEY ("airline_id") REFERENCES "airlines" ("id");

ALTER TABLE "tickets" ADD FOREIGN KEY ("from_location_id") REFERENCES "locations" ("id");

ALTER TABLE "tickets" ADD FOREIGN KEY ("to_location_id") REFERENCES "locations" ("id");
