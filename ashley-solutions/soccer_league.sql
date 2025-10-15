CREATE TABLE "players" (
  "id" int PRIMARY KEY,
  "first_name" varchar,
  "last_name" varchar,
  "team_id" int
);

CREATE TABLE "referee" (
  "id" int PRIMARY KEY,
  "first_name" varchar,
  "last_name" varchar
);

CREATE TABLE "matches" (
  "id" int PRIMARY KEY,
  "home_team_id" int,
  "away_team_id" int,
  "result_id" int,
  "date" date,
  "referee_id" int,
  "season_id" int
);

CREATE TABLE "goals" (
  "id" int PRIMARY KEY,
  "match_id" int,
  "player_id" int,
  "team_id" int
);

CREATE TABLE "season" (
  "id" int PRIMARY KEY,
  "start_date" date,
  "end_date" date
);

CREATE TABLE "results" (
  "id" int PRIMARY KEY,
  "match_id" int,
  "team_id" int,
  "results" varchar
);

CREATE TABLE "teams" (
  "id" int PRIMARY KEY,
  "name" varchar
);

ALTER TABLE "players" ADD FOREIGN KEY ("team_id") REFERENCES "teams" ("id");

ALTER TABLE "matches" ADD FOREIGN KEY ("home_team_id") REFERENCES "teams" ("id");

ALTER TABLE "matches" ADD FOREIGN KEY ("away_team_id") REFERENCES "teams" ("id");

ALTER TABLE "matches" ADD FOREIGN KEY ("result_id") REFERENCES "results" ("id");

ALTER TABLE "matches" ADD FOREIGN KEY ("referee_id") REFERENCES "referee" ("id");

ALTER TABLE "matches" ADD FOREIGN KEY ("season_id") REFERENCES "season" ("id");

ALTER TABLE "goals" ADD FOREIGN KEY ("match_id") REFERENCES "matches" ("id");

ALTER TABLE "goals" ADD FOREIGN KEY ("player_id") REFERENCES "players" ("id");

ALTER TABLE "goals" ADD FOREIGN KEY ("team_id") REFERENCES "teams" ("id");

ALTER TABLE "results" ADD FOREIGN KEY ("match_id") REFERENCES "matches" ("id");

ALTER TABLE "results" ADD FOREIGN KEY ("team_id") REFERENCES "teams" ("id");
