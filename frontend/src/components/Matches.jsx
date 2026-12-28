import { useState } from 'react';
import api from '../api/axios';
import { ItemPhoto } from './Photo';

export function Matches({ item }) {
  const [list, setList] = useState(null);
  const [error, setError] = useState('');
  const [busy, setBusy] = useState(false);

  const find = async () => {
    setBusy(true); setError('');
    try { setList((await api.get(`/lostfound/${item.id}/matches`)).data); }
    catch { setError('Could not look for matches. Try again.'); }
    finally { setBusy(false); }
  };

  return (
    <div style={{ marginTop: 8 }}>
      <button type="button" className="btn btn-secondary btn-sm" onClick={find} disabled={busy}>
        {busy ? 'Looking…' : 'Find matches'}
      </button>
      {error && <p className="muted small">{error}</p>}
      {list && !list.length && <p className="muted small">No likely matches yet. Check again later.</p>}
      {list?.map((m) => (
        <div key={m.id} className="row">
          <strong>Possible match: {m.item_name}</strong>
          <div className="row-meta">{m.kind} · {m.location || 'Location not given'} · posted by {m.reported_by_name}</div>
          {m.description && <p className="small">{m.description}</p>}
          {m.contact_info && <p className="muted small">Contact: {m.contact_info}</p>}
          {m.has_photo ? <ItemPhoto type="lostfound" id={m.id} /> : null}
        </div>
      ))}
    </div>
  );
}
