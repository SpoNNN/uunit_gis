var express      = require('express')
var path         = require('path')
var cookieParser = require('cookie-parser')
var logger       = require('morgan')
var cors         = require('cors')

var layersRouter = require('./routes/layers')
var routeRouter  = require('./routes/route')

var app = express()

app.use(logger('dev'))
app.use(cors())
app.use(express.json())
app.use(express.urlencoded({ extended: false }))
app.use(cookieParser())
app.use(express.static(path.join(__dirname, 'public')))

app.use('/api/layers', layersRouter)
app.use('/api/route',  routeRouter)

app.use(function (err, req, res, next) {
  console.error(err.message)
  res.status(err.status || 500).json({ error: err.message || 'Internal Server Error' })
})

module.exports = app
