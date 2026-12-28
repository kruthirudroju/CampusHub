import { useCallback, useEffect, useRef, useState } from 'react';
import QRCode from 'qrcode';
import jsQR from 'jsqr';
import api from '../api/axios';
import { Modal } from './ui';

export function EventPass({ event, autoOpen = false, onShown }) {
  const [open, setOpen] = useState(false);
  const [pass, setPass] = useState(null);
  const [error, setError] = useState('');

  const show = async () => {
    setOpen(true); setPass(null); setError('');
    try {
      const { data } = await api.get(`/events/${event.id}/pass`);
      setPass({ ...data, image: await QRCode.toDataURL(data.code, { width: 280, margin: 2 }) });
    } catch (err) { setError(err.response?.data?.message || 'Could not load your pass.'); }
  };

  // Generate the QR straight away after the student registers.
  useEffect(() => { if (autoOpen) { show(); onShown?.(); } }, []);

  return (
    <>
      <button className="btn btn-primary btn-sm" onClick={show}>Show QR pass</button>
      {open && (
        <Modal title={event.title} subtitle="Show this at the entrance" onClose={() => setOpen(false)}>
          {error && <div className="banner banner-err">{error}</div>}
          {pass && <img src={pass.image} alt="Your check-in QR code" style={{ display: 'block', margin: '0 auto', maxWidth: '100%' }} />}
          {pass?.checkedInAt && <p className="muted small" style={{ textAlign: 'center' }}>You are checked in.</p>}
          <button className="btn btn-secondary" onClick={() => setOpen(false)}>Close</button>
        </Modal>
      )}
    </>
  );
}

function Scanner({ onCode }) {
  const video = useRef(null);
  const [error, setError] = useState('');

  useEffect(() => {
    let stream, timer, last = '', stopped = false;
    const canvas = document.createElement('canvas');
    const scan = () => {
      const v = video.current;
      if (v?.videoWidth) {
        canvas.width = v.videoWidth; canvas.height = v.videoHeight;
        const ctx = canvas.getContext('2d', { willReadFrequently: true });
        ctx.drawImage(v, 0, 0);
        const { data, width, height } = ctx.getImageData(0, 0, canvas.width, canvas.height);
        const found = jsQR(data, width, height)?.data;
        if (found && found !== last) { last = found; onCode(found); }
      }
      timer = setTimeout(scan, 300);
    };
    (async () => {
      try {
        const s = await navigator.mediaDevices.getUserMedia({ video: { facingMode: 'environment' } });
        if (stopped) return s.getTracks().forEach((t) => t.stop());
        stream = s; video.current.srcObject = s; scan();
      } catch { setError('Camera unavailable. Allow camera access and open the site over HTTPS.'); }
    })();
    return () => { stopped = true; clearTimeout(timer); stream?.getTracks().forEach((t) => t.stop()); };
  }, [onCode]);

  return error
    ? <div className="banner banner-err">{error}</div>
    : <video ref={video} autoPlay muted playsInline style={{ width: '100%', maxHeight: '40vh', borderRadius: 8 }} />;
}

export function CheckinDesk({ event }) {
  const [open, setOpen] = useState(false);
  const [people, setPeople] = useState([]);
  const [result, setResult] = useState(null);

  const load = useCallback(() => api.get(`/events/${event.id}/attendance`).then((r) => setPeople(r.data)).catch(() => {}), [event.id]);
  useEffect(() => { if (open) load(); }, [open, load]);

  const onCode = useCallback(async (code) => {
    try {
      const r = await api.post(`/events/${event.id}/checkin`, { code });
      const s = r.data.student;
      setResult({ ok: true, text: [r.data.message, s.roll_number, s.department, s.email].filter(Boolean).join(', ') }); load();
    } catch (err) { setResult({ ok: false, text: err.response?.data?.message || 'Could not check in.' }); }
  }, [event.id, load]);

  const attended = people.filter((p) => p.checked_in_at);
  const present = attended.length;

  const copyList = async () => {
    const lines = attended.map((p) => [p.roll_number, p.name, p.department, p.email].map((v) => v || '').join('\t'));
    try {
      await navigator.clipboard.writeText(['Roll No\tName\tDepartment\tEmail', ...lines].join('\n'));
      setResult({ ok: true, text: `Copied ${present} students` });
    } catch { setResult({ ok: false, text: 'Could not copy the list.' }); }
  };

  const download = async () => {
    try {
      const r = await api.get(`/events/${event.id}/attendance.xlsx`, { responseType: 'blob' });
      const url = URL.createObjectURL(r.data);
      const a = document.createElement('a');
      a.href = url; a.download = `${event.title.replace(/[^\w]+/g, '-')}-attendance.xlsx`; a.click();
      setTimeout(() => URL.revokeObjectURL(url), 1000);
    } catch { setResult({ ok: false, text: 'Could not download the Excel file.' }); }
  };

  return (
    <>
      <button className="btn btn-secondary btn-sm" onClick={() => { setResult(null); setOpen(true); }}>Check in</button>
      {open && (
        <Modal title={event.title} subtitle={`${present} of ${people.length} checked in`} onClose={() => setOpen(false)}>
          <div style={{ maxHeight: '70vh', overflowY: 'auto' }}>
            <Scanner onCode={onCode} />
            {result && <div className={`banner ${result.ok ? '' : 'banner-err'}`} role="status">{result.text}</div>}
            {people.map((p, i) => (
              <div key={i} className="row">{p.roll_number ? `${p.roll_number} ` : ''}{p.name}<span className="muted small"> {p.checked_in_at ? 'Present' : 'Not yet'}</span></div>
            ))}
          </div>
          <button className="btn btn-primary" style={{ marginTop: 12, marginRight: 8 }} onClick={download} disabled={!present}>Download Excel</button>
          <button className="btn btn-secondary" style={{ marginTop: 12, marginRight: 8 }} onClick={copyList} disabled={!present}>Copy list</button>
          <button className="btn btn-secondary" style={{ marginTop: 12 }} onClick={() => setOpen(false)}>Close</button>
        </Modal>
      )}
    </>
  );
}
