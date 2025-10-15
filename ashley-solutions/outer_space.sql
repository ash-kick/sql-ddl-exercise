CREATE TABLE "planets" (
  "id" int PRIMARY KEY,
  "name" varchar,
  "galaxy_id" int,
  "orbits_around" varchar,
  "orbital_period_in_years" float
);

CREATE TABLE "galaxies" (
  "id" int PRIMARY KEY,
  "name" varchar
);

CREATE TABLE "moons" (
  "id" int PRIMARY KEY,
  "planet_id" int,
  "name" varchar
);

ALTER TABLE "planets" ADD FOREIGN KEY ("galaxy_id") REFERENCES "galaxies" ("id");

ALTER TABLE "moons" ADD FOREIGN KEY ("planet_id") REFERENCES "planets" ("id");
