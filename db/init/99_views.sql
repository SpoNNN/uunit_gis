DROP VIEW IF EXISTS info_schema_2.v_all_layers;
CREATE VIEW info_schema_2.v_all_layers AS
SELECT 'водопровод'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к1эCom водопровод" t
UNION ALL
SELECT 'отопление_и_вентиляция'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к1эCom отопление и вентиляция" t
UNION ALL
SELECT 'телефонные_линии1'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к1эCom телефонные линии1" t
UNION ALL
SELECT 'телефонные_линии2'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к1эCom телефонные линии2" t
UNION ALL
SELECT 'телефоны'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к1эCom телефоны" t
UNION ALL
SELECT 'эл_сети1'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к1эCom эл. сети1" t
UNION ALL
SELECT 'эл_сети2'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к1эCom эл. сети2" t
UNION ALL
SELECT 'аудитории'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к1э аудитории" t
UNION ALL
SELECT 'двери'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к1э двери" t
UNION ALL
SELECT 'лестница'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к1э лестница" t
UNION ALL
SELECT 'окна'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к1э окна" t
UNION ALL
SELECT 'пол'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к1э пол" t
UNION ALL
SELECT 'потолок'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к1э потолок" t
UNION ALL
SELECT 'стены_внутренние'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к1э стены внутренние" t
UNION ALL
SELECT 'стены_наружные'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к1э стены наружные" t
UNION ALL
SELECT 'фундамент'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к1э фундамент" t
UNION ALL
SELECT 'водопровод'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к2эCom водопровод" t
UNION ALL
SELECT 'отопление_и_вентиляция'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к2эCom отопление и вентиляция" t
UNION ALL
SELECT 'эл_сети1'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к2эCom эл. сети1" t
UNION ALL
SELECT 'эл_сети2'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к2эCom эл. сети2" t
UNION ALL
SELECT 'электролинии'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к2эCom электролинии" t
UNION ALL
SELECT 'электроосвещение'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к2эCom электроосвещение" t
UNION ALL
SELECT 'электроосвещение_incn'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к2эCom электроосвещение_incn" t
UNION ALL
SELECT 'аудитории'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к2э аудитории" t
UNION ALL
SELECT 'двери'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к2э двери" t
UNION ALL
SELECT 'лестница'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к2э лестница" t
UNION ALL
SELECT 'окна'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к2э окна" t
UNION ALL
SELECT 'пол'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к2э пол" t
UNION ALL
SELECT 'потолок'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к2э потолок" t
UNION ALL
SELECT 'стены_внутренние'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к2э стены внутренние" t
UNION ALL
SELECT 'стены_наружные'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к2э стены наружные" t
UNION ALL
SELECT 'водопровод'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к3эCom водопровод" t
UNION ALL
SELECT 'отопление_и_вентиляция'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к3эCom отопление и вентиляция" t
UNION ALL
SELECT 'эл_сети1'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к3эCom эл. сети1" t
UNION ALL
SELECT 'эл_сети2'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к3эCom эл. сети2" t
UNION ALL
SELECT 'аудитории'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к3э аудитории" t
UNION ALL
SELECT 'двери'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к3э двери" t
UNION ALL
SELECT 'лестница'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к3э лестница" t
UNION ALL
SELECT 'окна'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к3э окна" t
UNION ALL
SELECT 'пол'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к3э пол" t
UNION ALL
SELECT 'стены_внутренние'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к3э стены внутренние" t
UNION ALL
SELECT 'стены_наружные'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к3э стены наружные" t
UNION ALL
SELECT 'водопровод'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к4эCom водопровод" t
UNION ALL
SELECT 'кабель'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к4эCom кабель" t
UNION ALL
SELECT 'отопление_и_вентиляция'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к4эCom отопление и вентиляция" t
UNION ALL
SELECT 'эл_сети1'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к4эCom эл. сети1" t
UNION ALL
SELECT 'эл_сети2'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к4эCom эл. сети2" t
UNION ALL
SELECT 'электролинии'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к4эCom электролинии" t
UNION ALL
SELECT 'аудитории'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к4э аудитории" t
UNION ALL
SELECT 'двери'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к4э двери" t
UNION ALL
SELECT 'лестница'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к4э лестница" t
UNION ALL
SELECT 'окна'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к4э окна" t
UNION ALL
SELECT 'пол'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к4э пол" t
UNION ALL
SELECT 'стены_внутренние'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к4э стены внутренние" t
UNION ALL
SELECT 'стены_наружные'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к4э стены наружные" t
UNION ALL
SELECT 'водопровод'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к5эCom водопровод" t
UNION ALL
SELECT 'кабель'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к5эCom кабель" t
UNION ALL
SELECT 'линии_связи_и_телефоны'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к5эCom линии связи и телефоны" t
UNION ALL
SELECT 'отопление_и_вентиляция'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к5эCom отопление и вентиляция" t
UNION ALL
SELECT 'трубы_отопления'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к5эCom трубы отопления " t
UNION ALL
SELECT 'эл_сети'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к5эCom эл. сети" t
UNION ALL
SELECT 'электроосвещение'::text AS layer, 'communications'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к5эCom электроосвещение" t
UNION ALL
SELECT 'аудитории'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к5э аудитории" t
UNION ALL
SELECT 'двери'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к5э двери" t
UNION ALL
SELECT 'лестница'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к5э лестница" t
UNION ALL
SELECT 'окна'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к5э окна" t
UNION ALL
SELECT 'пол'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к5э пол" t
UNION ALL
SELECT 'потолок'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к5э потолок" t
UNION ALL
SELECT 'стены_внутренние'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к5э стены внутренние" t
UNION ALL
SELECT 'стены_наружные'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к5э стены наружные" t
UNION ALL
SELECT 'аудитории'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к6э аудитории" t
UNION ALL
SELECT 'двери'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к6э двери" t
UNION ALL
SELECT 'лестница'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к6э лестница" t
UNION ALL
SELECT 'окна'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к6э окна" t
UNION ALL
SELECT 'пол'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к6э пол" t
UNION ALL
SELECT 'потолок'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к6э потолок" t
UNION ALL
SELECT 'стены_внутренние'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к6э стены внутренние" t
UNION ALL
SELECT 'стены_наружные'::text AS layer, 'architecture'::text AS layer_group, 6::int AS corp, t.floor::int AS floor, t.geom, ST_Transform(t.geom, 4326) AS geom_4326, (to_jsonb(t) - 'geom') AS properties
FROM info_schema_2."6к6э стены наружные" t;

-- Реестр доступных слоёв с количеством объектов по этажам (для API /api/layers)
DROP VIEW IF EXISTS info_schema_2.v_layers_registry;
CREATE VIEW info_schema_2.v_layers_registry AS
SELECT layer, layer_group, floor, count(*) AS features
FROM info_schema_2.v_all_layers
GROUP BY layer, layer_group, floor
ORDER BY layer_group, layer, floor;

GRANT SELECT ON info_schema_2.v_all_layers       TO gis;
GRANT SELECT ON info_schema_2.v_layers_registry  TO gis;
