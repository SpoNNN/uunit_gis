var express = require('express')
var router = express.Router()
var pool = require('../db')

router.get('/', async function (req, res, next) {
  try {
    var r = await pool.query(
      'SELECT layer, layer_group, floor, features FROM info_schema_2.v_layers_registry ORDER BY layer_group, layer, floor'
    )
    res.json(r.rows)
  } catch (err) { next(err) }
})

router.get('/:layer', async function (req, res, next) {
  try {
    var layer = req.params.layer
    var floor = req.query.floor
    var sql = 'SELECT ST_AsGeoJSON(geom_4326) AS geom_4326, properties, corp, floor FROM info_schema_2.v_all_layers WHERE layer = $1'
    var params = [layer]
    if (floor !== undefined) { sql += ' AND floor = $2'; params.push(parseInt(floor, 10)) }
    var r = await pool.query(sql, params)
    res.json({
      type: 'FeatureCollection',
      features: r.rows.map(row => ({
        type: 'Feature',
        geometry: row.geom_4326 ? JSON.parse(row.geom_4326) : null,
        properties: Object.assign({}, row.properties, { corp: row.corp, floor: row.floor }),
      })),
    })
  } catch (err) { next(err) }
})

module.exports = router
