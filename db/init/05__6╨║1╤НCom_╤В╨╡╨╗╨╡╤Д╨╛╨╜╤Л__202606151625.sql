DROP TABLE IF EXISTS info_schema_2."6к1эCom телефоны" CASCADE;
CREATE TABLE info_schema_2."6к1эCom телефоны" (
    "geom" geometry(MULTILINESTRING,3857),
    "id" text,
    "id_" integer,
    "floor" integer,
    "elevation" integer,
    "height" integer,
    "shape_leng" double precision
);

INSERT INTO info_schema_2."6к1эCom телефоны" ("geom", "id", "id_", "floor", "elevation", "height", "shape_leng") VALUES
  ('SRID=3857;MULTILINESTRING ((6227352.445275271 7308641.017031999, 6227351.603967385 7308641.254483823, 6227351.606920494 7308641.265093138, 6227351.204203953 7308639.83808534, 6227352.036761886 7308642.78813166))'::public.geometry, '00050001C256', 0, 1, 1, 0, 3.17922149748);
