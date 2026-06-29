DROP TABLE IF EXISTS info_schema_2."6к2эCom электроосвещение_incn" CASCADE;
CREATE TABLE info_schema_2."6к2эCom электроосвещение_incn" (
    "geom" geometry(MULTILINESTRING,3857),
    "id" text,
    "x" text,
    "floor" integer,
    "elevation" integer,
    "height" integer,
    "shape_leng" double precision
);

INSERT INTO info_schema_2."6к2эCom электроосвещение_incn" ("geom", "id", "x", "floor", "elevation", "height", "shape_leng") VALUES
  ('SRID=3857;MULTILINESTRING ((6227293.170803505 7308547.819433797, 6227293.151116113 7308547.75096542))'::public.geometry, '00050001C3E2', NULL, 2, 4, 0, 0.0416873426678);
