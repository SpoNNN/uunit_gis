var { Pool } = require('pg')

var pool = new Pool({
  connectionString: process.env.DATABASE_URL || 'postgres://gis:gis@localhost:5432/gis_uust',
})

module.exports = pool
