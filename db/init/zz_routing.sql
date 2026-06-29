DROP MATERIALIZED VIEW IF EXISTS info_schema_2.mv_routing_nodes CASCADE;
CREATE MATERIALIZED VIEW info_schema_2.mv_routing_nodes AS
WITH ranked AS (
  SELECT
    properties->>'number'           AS room_number,
    properties->>'name'             AS room_name,
    properties->>'department'       AS department,
    properties->>'type'             AS room_type,
    (properties->>'vmest')::integer AS capacity,
    floor, geom, geom_4326,
    ROW_NUMBER() OVER (
      PARTITION BY floor, properties->>'number'
      ORDER BY ST_Area(geom) DESC
    ) AS rn
  FROM info_schema_2.v_all_layers
  WHERE layer = 'аудитории'
    AND properties->>'number' IS NOT NULL
    AND properties->>'number' != ''
    AND floor IS NOT NULL
)
SELECT
  'room_' || floor || '_' || room_number AS node_id,
  'room' AS node_type,
  room_number, room_name, department, room_type, capacity,
  floor,
  ST_Centroid(geom)                       AS geom,
  ST_Centroid(geom_4326)                  AS geom_4326
FROM ranked WHERE rn = 1
UNION ALL
SELECT
  'stair_' || floor AS node_id,
  'stair'           AS node_type,
  NULL, NULL, NULL, NULL, NULL,
  floor,
  ST_Centroid(ST_Union(geom))                     AS geom,
  ST_Transform(ST_Centroid(ST_Union(geom)), 4326) AS geom_4326
FROM info_schema_2.v_all_layers
WHERE layer = 'лестница' AND floor IS NOT NULL
GROUP BY floor;

CREATE INDEX ON info_schema_2.mv_routing_nodes USING GIST (geom);
CREATE INDEX ON info_schema_2.mv_routing_nodes (node_id);
CREATE INDEX ON info_schema_2.mv_routing_nodes (node_type, floor);

DROP MATERIALIZED VIEW IF EXISTS info_schema_2.mv_routing_edges CASCADE;
CREATE MATERIALIZED VIEW info_schema_2.mv_routing_edges AS
SELECT r.node_id AS from_node, s.node_id AS to_node, 'room_stair' AS edge_type,
  ROUND(ST_Distance(r.geom, s.geom)::numeric, 2) AS cost_m
FROM info_schema_2.mv_routing_nodes r
JOIN info_schema_2.mv_routing_nodes s
  ON r.floor = s.floor AND r.node_type = 'room' AND s.node_type = 'stair'
UNION ALL
SELECT a.node_id, b.node_id, 'room_room',
  ROUND(ST_Distance(a.geom, b.geom)::numeric, 2)
FROM (
  SELECT a.node_id AS a_node, b.node_id AS b_node
  FROM info_schema_2.mv_routing_nodes a
  JOIN info_schema_2.mv_routing_nodes b
    ON a.floor = b.floor AND a.node_type = 'room' AND b.node_type = 'room'
    AND a.node_id < b.node_id AND ST_DWithin(a.geom, b.geom, 250)
) sub
JOIN info_schema_2.mv_routing_nodes a ON a.node_id = sub.a_node
JOIN info_schema_2.mv_routing_nodes b ON b.node_id = sub.b_node
UNION ALL
SELECT s1.node_id, s2.node_id, 'stair_stair',
  ROUND((ABS(s1.floor - s2.floor) * 15 + ST_Distance(s1.geom, s2.geom))::numeric, 2)
FROM info_schema_2.mv_routing_nodes s1
JOIN info_schema_2.mv_routing_nodes s2
  ON s1.node_type = 'stair' AND s2.node_type = 'stair'
  AND s1.node_id != s2.node_id
  AND ABS(s1.floor - s2.floor) BETWEEN 1 AND 2;

CREATE INDEX ON info_schema_2.mv_routing_edges (from_node);
CREATE INDEX ON info_schema_2.mv_routing_edges (to_node);

DROP VIEW IF EXISTS info_schema_2.v_rooms_search;
CREATE VIEW info_schema_2.v_rooms_search AS
SELECT
  node_id, room_number,
  COALESCE(room_name, 'ауд. ' || room_number) AS display_name,
  department, room_type, capacity, floor,
  ST_Y(geom_4326) AS lat,
  ST_X(geom_4326) AS lng
FROM info_schema_2.mv_routing_nodes
WHERE node_type = 'room'
ORDER BY floor, room_number;

GRANT SELECT ON info_schema_2.mv_routing_nodes TO gis;
GRANT SELECT ON info_schema_2.mv_routing_edges TO gis;
GRANT SELECT ON info_schema_2.v_rooms_search   TO gis;
