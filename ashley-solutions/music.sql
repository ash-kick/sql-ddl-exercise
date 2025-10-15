CREATE TABLE "songs" (
  "id" int PRIMARY KEY,
  "title" varchar,
  "duration_in_seconds" int,
  "release_date" date,
  "album_id" int
);

CREATE TABLE "producers" (
  "id" int PRIMARY KEY,
  "name" varchar
);

CREATE TABLE "artists" (
  "id" int PRIMARY KEY,
  "name" varchar
);

CREATE TABLE "albums" (
  "id" int PRIMARY KEY,
  "name" varchar,
  "release_date" date
);

CREATE TABLE "song_artists" (
  "id" int PRIMARY KEY,
  "artist_id" int,
  "song_id" int
);

CREATE TABLE "song_producers" (
  "id" int PRIMARY KEY,
  "producer_id" int,
  "song_id" int
);

ALTER TABLE "songs" ADD FOREIGN KEY ("album_id") REFERENCES "albums" ("id");

ALTER TABLE "song_artists" ADD FOREIGN KEY ("artist_id") REFERENCES "artists" ("id");

ALTER TABLE "song_artists" ADD FOREIGN KEY ("song_id") REFERENCES "songs" ("id");

ALTER TABLE "song_producers" ADD FOREIGN KEY ("producer_id") REFERENCES "producers" ("id");

ALTER TABLE "song_producers" ADD FOREIGN KEY ("song_id") REFERENCES "songs" ("id");
