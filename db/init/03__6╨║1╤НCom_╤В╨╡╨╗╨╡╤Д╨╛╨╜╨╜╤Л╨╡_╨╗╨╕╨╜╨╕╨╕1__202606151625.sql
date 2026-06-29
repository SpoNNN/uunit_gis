DROP TABLE IF EXISTS info_schema_2."6к1эCom телефонные линии1" CASCADE;
CREATE TABLE info_schema_2."6к1эCom телефонные линии1" (
    "geom" geometry(MULTILINESTRING,3857),
    "id" text,
    "userid" integer,
    "floor" integer,
    "elevation" integer,
    "height" integer,
    "shape_leng" double precision,
    "tpp_10_2_" text
);

INSERT INTO info_schema_2."6к1эCom телефонные линии1" ("geom", "id", "userid", "floor", "elevation", "height", "shape_leng", "tpp_10_2_") VALUES
  ('SRID=3857;MULTILINESTRING ((6227302.99699961 7308649.304330295, 6227309.585713472 7308647.444965493, 6227308.777655405 7308644.581653073, 6227308.404907449 7308644.686761871, 6227307.685223896 7308642.136588359, 6227309.991055 7308641.485810678, 6227308.848530016 7308637.437207885))'::public.geometry, '00050001C1A8', 0, 1, 1, 0, 11.3874662065, NULL),
  ('SRID=3857;MULTILINESTRING ((6227301.955427198 7308645.2604306005, 6227308.079081112 7308643.532315079))'::public.geometry, '00050001C1A9', 0, 1, 1, 0, 3.72318103655, NULL);
