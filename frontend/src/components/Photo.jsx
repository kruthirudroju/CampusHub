import { useEffect, useState } from 'react';
import api from '../api/axios';

/** Shrinks any picked image to a JPEG small enough to upload. */
async function compress(file) {
  const img = await createImageBitmap(file);
  for (let size = 1280; size >= 320; size = Math.round(size * 0.75)) {
    const scale = Math.min(1, size / Math.max(img.width, img.height));
    const canvas = document.createElement('canvas');
    canvas.width = Math.round(img.width * scale);
    canvas.height = Math.round(img.height * scale);
    const ctx = canvas.getContext('2d');
    ctx.fillStyle = '#fff';
    ctx.fillRect(0, 0, canvas.width, canvas.height);
    ctx.drawImage(img, 0, 0, canvas.width, canvas.height);
    const url = canvas.toDataURL('image/jpeg', 0.75);
    if (url.length < 700000) return url;
  }
  throw new Error('too large');
}

export function PhotoPicker({ value, onChange }) {
  const [error, setError] = useState('');
  const pick = async (e) => {
    const file = e.target.files[0];
    e.target.value = '';
    if (!file) return;
    setError('');
    try { onChange(await compress(file)); }
    catch { setError('That image could not be read. Try a JPG or PNG.'); }
  };
  return (
    <div style={{ marginBottom: 14 }}>
      <label className="field">Photo (optional)</label>
      <input type="file" accept="image/*" onChange={pick} />
      {error && <p className="muted small">{error}</p>}
      {value && (
        <div>
          <img src={value} alt="Selected" style={{ maxWidth: '100%', maxHeight: 160, marginTop: 8, borderRadius: 8 }} />
          <div><button type="button" className="btn btn-ghost btn-sm" onClick={() => onChange('')}>Remove photo</button></div>
        </div>
      )}
    </div>
  );
}

/** Photos need the login token, so fetch them through axios. Loads on demand. */
export function ItemPhoto({ type, id }) {
  const [url, setUrl] = useState('');
  const [label, setLabel] = useState('View photo');
  useEffect(() => () => { if (url) URL.revokeObjectURL(url); }, [url]);
  const load = async () => {
    setLabel('Loading…');
    try {
      const r = await api.get(`/photos/${type}/${id}`, { responseType: 'blob' });
      setUrl(URL.createObjectURL(r.data));
    } catch { setLabel('Could not load. Try again'); }
  };
  return url
    ? <img src={url} alt="Attached" style={{ display: 'block', maxWidth: '100%', maxHeight: 320, marginTop: 8, borderRadius: 8 }} />
    : <button type="button" className="btn btn-ghost btn-sm" style={{ marginTop: 8 }} onClick={load}>{label}</button>;
}
