import { useEffect, useState } from 'react'
import { MapContainer, TileLayer, GeoJSON, Polyline, Marker, Popup, useMap } from 'react-leaflet'
import L from 'leaflet'
import 'leaflet/dist/leaflet.css'
import './App.css'
import RoutePanel from './RoutePanel.jsx'

const API = import.meta.env.VITE_API_URL || 'http://localhost:3000'

const LAYER_COLORS = {
  аудитории:              { color: '#2563eb', fillColor: '#93c5fd', fillOpacity: 0.5 },
  двери:                  { color: '#7c3aed', fillColor: '#c4b5fd', fillOpacity: 0.6 },
  окна:                   { color: '#0891b2', fillColor: '#67e8f9', fillOpacity: 0.5 },
  стены_внутренние:       { color: '#374151', fillColor: '#9ca3af', fillOpacity: 0.4 },
  стены_наружные:         { color: '#111827', fillColor: '#6b7280', fillOpacity: 0.6 },
  лестница:               { color: '#d97706', fillColor: '#fcd34d', fillOpacity: 0.5 },
  пол:                    { color: '#65a30d', fillColor: '#bef264', fillOpacity: 0.3 },
  потолок:                { color: '#a16207', fillColor: '#fde68a', fillOpacity: 0.3 },
  водопровод:             { color: '#0369a1', fillColor: '#38bdf8', fillOpacity: 0.7 },
  отопление_и_вентиляция: { color: '#dc2626', fillColor: '#fca5a5', fillOpacity: 0.7 },
  кабель:                 { color: '#7c3aed', fillColor: '#a78bfa', fillOpacity: 0.7 },
}

function styleFor(layer) {
  return LAYER_COLORS[layer] || { color: '#64748b', fillColor: '#cbd5e1', fillOpacity: 0.4 }
}

function FitBounds({ geojson }) {
  const map = useMap()
  useEffect(() => {
    if (!geojson?.features?.length) return
    try {
      const b = L.geoJSON(geojson).getBounds()
      if (b.isValid()) map.fitBounds(b, { padding: [20, 20] })
    } catch (_) {}
  }, [geojson, map])
  return null
}

function FitLine({ coords }) {
  const map = useMap()
  useEffect(() => {
    if (!coords?.length) return
    try {
      const b = L.latLngBounds(coords)
      if (b.isValid()) map.fitBounds(b, { padding: [40, 40] })
    } catch (_) {}
  }, [coords])
  return null
}

function pinIcon(color, letter) {
  return L.divIcon({
    className: '',
    html: `<div style="background:${color};border:2px solid #fff;border-radius:50% 50% 50% 0;width:26px;height:26px;transform:rotate(-45deg);display:flex;align-items:center;justify-content:center;box-shadow:0 2px 6px rgba(0,0,0,.4)"><span style="transform:rotate(45deg);font-size:9px;color:#fff;font-weight:700">${letter}</span></div>`,
    iconSize:   [26, 26],
    iconAnchor: [13, 26],
  })
}

const ICON_A = pinIcon('#22c55e', 'A')
const ICON_B = pinIcon('#ef4444', 'B')

export default function App() {
  const CENTER = [54.7241, 55.9408]
  const [registry, setRegistry]     = useState([])
  const [rooms, setRooms]           = useState([])
  const [activeLayer, setActiveLayer] = useState('аудитории')
  const [activeFloor, setActiveFloor] = useState(1)
  const [geojson, setGeojson]       = useState(null)
  const [loading, setLoading]       = useState(false)
  const [popup, setPopup]           = useState(null)
  const [routeResult, setRouteResult] = useState(null)
  const [tab, setTab]               = useState('layers')

  useEffect(() => {
    fetch(`${API}/api/layers`).then(r => r.json()).then(setRegistry).catch(console.error)
    fetch(`${API}/api/route/rooms`).then(r => r.json()).then(setRooms).catch(console.error)
  }, [])

  const layers = [...new Set(registry.map(r => r.layer))].sort()
  const floors = [...new Set(
    registry.filter(r => r.layer === activeLayer).map(r => r.floor).filter(f => f != null)
  )].sort((a, b) => a - b)

  useEffect(() => {
    if (floors.length && !floors.includes(activeFloor)) setActiveFloor(floors[0])
  }, [activeLayer])

  useEffect(() => {
    if (tab !== 'layers') return
    setLoading(true)
    setGeojson(null)
    fetch(`${API}/api/layers/${encodeURIComponent(activeLayer)}?floor=${activeFloor}`)
      .then(r => r.json())
      .then(d => { setGeojson(d); setLoading(false) })
      .catch(() => setLoading(false))
  }, [activeLayer, activeFloor, tab])

  const routeCoords = routeResult?.geojson?.geometry?.coordinates?.map(([lng, lat]) => [lat, lng]) || []
  const routeFrom   = routeResult ? [routeResult.from.lat, routeResult.from.lng] : null
  const routeTo     = routeResult ? [routeResult.to.lat,   routeResult.to.lng]   : null

  return (
    <div className="app">
      <aside className="sidebar">
        <h2 className="sidebar-title">ГИС УУНиТ · к.6</h2>

        <div className="tabs">
          <button className={`tab${tab === 'layers' ? ' active' : ''}`} onClick={() => setTab('layers')}>Слои</button>
          <button className={`tab${tab === 'route'  ? ' active' : ''}`} onClick={() => setTab('route')}>Маршрут</button>
        </div>

        {tab === 'layers' && <>
          <section className="control-group">
            <label className="control-label">Слой</label>
            <select className="control-select" value={activeLayer} onChange={e => setActiveLayer(e.target.value)}>
              {layers.map(l => <option key={l} value={l}>{l.replace(/_/g, ' ')}</option>)}
            </select>
          </section>

          <section className="control-group">
            <label className="control-label">Этаж</label>
            <div className="floor-buttons">
              {floors.map(f => (
                <button key={f} className={`floor-btn${f === activeFloor ? ' active' : ''}`} onClick={() => setActiveFloor(f)}>{f}</button>
              ))}
            </div>
          </section>

          {loading && <p className="status loading">Загрузка…</p>}
          {!loading && geojson && <p className="status">Объектов: <strong>{geojson.features?.length ?? 0}</strong></p>}

          {popup && (
            <section className="popup-panel">
              <div className="popup-header">
                <span>Свойства</span>
                <button className="popup-close" onClick={() => setPopup(null)}>✕</button>
              </div>
              <dl className="popup-props">
                {Object.entries(popup).filter(([, v]) => v != null && v !== '').map(([k, v]) => (
                  <div key={k} className="popup-row">
                    <dt>{k}</dt><dd>{String(v)}</dd>
                  </div>
                ))}
              </dl>
            </section>
          )}
        </>}

        {tab === 'route' && (
          <RoutePanel rooms={rooms} onRoute={setRouteResult} onClear={() => setRouteResult(null)} />
        )}
      </aside>

      <main className="map-wrap">
        <MapContainer center={CENTER} zoom={17} className="map">
          <TileLayer
            attribution='&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a>'
            url="https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png"
          />

          {tab === 'layers' && geojson && <>
            <GeoJSON
              key={`${activeLayer}-${activeFloor}`}
              data={geojson}
              style={() => ({ weight: 1.5, ...styleFor(activeLayer) })}
              onEachFeature={(feat, l) => l.on('click', () => setPopup(feat.properties || {}))}
            />
            <FitBounds geojson={geojson} />
          </>}

          {tab === 'route' && routeResult && routeCoords.length > 1 && <>
            <Polyline positions={routeCoords} pathOptions={{ color: '#f97316', weight: 5, opacity: 0.85, dashArray: '8 4' }} />
            {routeFrom && <Marker position={routeFrom} icon={ICON_A}><Popup>Откуда: {routeResult.from.room_name || routeResult.from.room_number}<br/>Этаж {routeResult.from.floor}</Popup></Marker>}
            {routeTo   && <Marker position={routeTo}   icon={ICON_B}><Popup>Куда: {routeResult.to.room_name   || routeResult.to.room_number}<br/>Этаж {routeResult.to.floor}</Popup></Marker>}
            <FitLine coords={routeCoords} />
          </>}
        </MapContainer>
      </main>
    </div>
  )
}
