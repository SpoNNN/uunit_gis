var express = require('express')
var router = express.Router()
var pool = require('../db')

var graphCache = null
var graphCacheTime = 0

function dijkstra(adj, start, end) {
  var dist = { [start]: 0 }
  var prev = {}
  var visited = new Set()
  var heap = [[0, start]]

  while (heap.length) {
    heap.sort((a, b) => a[0] - b[0])
    var [cost, cur] = heap.shift()
    if (visited.has(cur)) continue
    visited.add(cur)
    if (cur === end) break
    for (var [nb, w] of (adj[cur] || [])) {
      var nc = cost + w
      if (dist[nb] === undefined || nc < dist[nb]) {
        dist[nb] = nc
        prev[nb] = cur
        heap.push([nc, nb])
      }
    }
  }

  if (dist[end] === undefined) return null

  var path = [], cur = end
  while (cur) { path.unshift(cur); cur = prev[cur] }
  return { path, cost: dist[end] }
}

async function loadGraph() {
  if (graphCache && Date.now() - graphCacheTime < 3_600_000) return graphCache

  var nodes = await pool.query(
    'SELECT node_id, node_type, room_number, room_name, floor, ST_Y(geom_4326) AS lat, ST_X(geom_4326) AS lng FROM info_schema_2.mv_routing_nodes'
  )
  var edges = await pool.query('SELECT from_node, to_node, cost_m FROM info_schema_2.mv_routing_edges')

  var nodeMap = {}
  for (var n of nodes.rows) nodeMap[n.node_id] = n

  var adj = {}
  for (var e of edges.rows) {
    var c = parseFloat(e.cost_m)
    if (!adj[e.from_node]) adj[e.from_node] = []
    if (!adj[e.to_node]) adj[e.to_node] = []
    adj[e.from_node].push([e.to_node, c])
    adj[e.to_node].push([e.from_node, c])
  }

  graphCache = { nodeMap, adj }
  graphCacheTime = Date.now()
  return graphCache
}

router.get('/rooms', async function (req, res, next) {
  try {
    var r = await pool.query(
      'SELECT node_id, room_number, display_name, department, room_type, capacity, floor FROM info_schema_2.v_rooms_search ORDER BY floor, room_number'
    )
    res.json(r.rows)
  } catch (err) { next(err) }
})

router.get('/', async function (req, res, next) {
  try {
    var fromId = req.query.from
    var toId = req.query.to
    if (!fromId || !toId) return res.status(400).json({ error: 'Укажите from и to' })
    if (fromId === toId) return res.status(400).json({ error: 'Начало и конец совпадают' })

    var { nodeMap, adj } = await loadGraph()
    if (!nodeMap[fromId]) return res.status(404).json({ error: 'Не найдено: ' + fromId })
    if (!nodeMap[toId]) return res.status(404).json({ error: 'Не найдено: ' + toId })

    var result = dijkstra(adj, fromId, toId)
    if (!result) return res.status(404).json({ error: 'Маршрут не найден' })

    var steps = []
    var coords = []
    for (var i = 0; i < result.path.length; i++) {
      var node = nodeMap[result.path[i]]
      var prev = i > 0 ? nodeMap[result.path[i - 1]] : null
      coords.push([node.lng, node.lat])
      if (prev?.node_type === 'stair' && node.node_type === 'stair') {
        steps.push({ type: 'stair', label: (node.floor > prev.floor ? 'Подъём' : 'Спуск') + ' → этаж ' + node.floor, floor: node.floor })
      } else if (node.node_type === 'room') {
        steps.push({ type: 'room', label: node.room_name || 'ауд. ' + node.room_number, floor: node.floor, node_id: node.node_id })
      }
    }

    var distM = Math.round(result.cost)
    var sec = Math.round(result.cost / 1.4)
    var min = Math.floor(sec / 60)

    res.json({
      distance_m: distM,
      time_seconds: sec,
      time_label: min > 0 ? `${min} мин ${sec % 60} сек` : `${sec} сек`,
      from: nodeMap[fromId],
      to: nodeMap[toId],
      steps,
      geojson: { type: 'Feature', geometry: { type: 'LineString', coordinates: coords } },
    })
  } catch (err) { next(err) }
})

module.exports = router
