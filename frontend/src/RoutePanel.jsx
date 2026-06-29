import { useState } from 'react'

const API = import.meta.env.VITE_API_URL || 'http://localhost:3000'

export default function RoutePanel({ rooms, onRoute, onClear }) {
  const [fromId, setFromId] = useState('')
  const [toId, setToId] = useState('')
  const [result, setResult] = useState(null)
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState(null)

  const byFloor = rooms.reduce((acc, r) => {
    const f = r.floor ?? '?'
    if (!acc[f]) acc[f] = []
    acc[f].push(r)
    return acc
  }, {})

  async function buildRoute() {
    if (!fromId || !toId) return
    setLoading(true)
    setError(null)
    setResult(null)
    try {
      const r = await fetch(`${API}/api/route?from=${fromId}&to=${toId}`)
      const d = await r.json()
      if (d.error) { setError(d.error); onClear() }
      else { setResult(d); onRoute(d) }
    } catch {
      setError('Ошибка соединения')
      onClear()
    } finally {
      setLoading(false)
    }
  }

  function swap() {
    const tmp = fromId
    setFromId(toId)
    setToId(tmp)
    setResult(null)
    onClear()
  }

  function clear() {
    setFromId('')
    setToId('')
    setResult(null)
    setError(null)
    onClear()
  }

  function RoomSelect({ value, onChange, label }) {
    return (
      <div className="control-group">
        <label className="control-label">{label}</label>
        <select
          className="control-select"
          value={value}
          onChange={e => { onChange(e.target.value); setResult(null); onClear() }}
        >
          <option value="">— выберите аудиторию —</option>
          {Object.keys(byFloor).sort((a, b) => Number(a) - Number(b)).map(floor => (
            <optgroup key={floor} label={`Этаж ${floor}`}>
              {byFloor[floor].map(r => (
                <option key={r.node_id} value={r.node_id}>
                  {r.display_name}{r.room_type ? ' · ' + r.room_type : ''}{r.department ? ' · ' + r.department : ''}
                </option>
              ))}
            </optgroup>
          ))}
        </select>
      </div>
    )
  }

  return (
    <div className="route-panel">
      <RoomSelect label="Откуда" value={fromId} onChange={setFromId} />
      <button className="swap-btn" onClick={swap}>⇅</button>
      <RoomSelect label="Куда" value={toId} onChange={setToId} />

      <div className="route-actions">
        <button
          className="route-go-btn"
          disabled={!fromId || !toId || loading}
          onClick={buildRoute}
        >
          {loading ? 'Строю…' : '→ Маршрут'}
        </button>
        {(result || error) && (
          <button className="route-clear-btn" onClick={clear}>✕</button>
        )}
      </div>

      {error && <p className="route-error">⚠ {error}</p>}

      {result && (
        <div className="route-result">
          <div className="route-summary">
            <span className="route-dist">{result.distance_m} м</span>
            <span className="route-time">⏱ {result.time_label}</span>
          </div>
          <ol className="route-steps">
            {result.steps.map((s, i) => (
              <li key={i} className={`step step-${s.type}`}>
                <span className="step-icon">
                  {s.type === 'stair' ? (s.label.startsWith('Подъём') ? '▲' : '▼') : '●'}
                </span>
                <span className="step-label">{s.label}</span>
                <span className="step-floor">эт. {s.floor}</span>
              </li>
            ))}
          </ol>

        </div>
      )}
    </div>
  )
}
