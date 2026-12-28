const SYNONYMS = {
  specs: 'glasses', spectacles: 'glasses', eyeglasses: 'glasses',
  mobile: 'phone', smartphone: 'phone', earbuds: 'earphone', airpods: 'earphone', headphone: 'earphone',
  purse: 'wallet', bagpack: 'backpack', bag: 'backpack', identity: 'id', idcard: 'id'
};
const STOP = new Set(('a an the and or of in on at to my is was it with for from near lost found item ' +
  'i some has have between pm am please').split(' '));

function words(text) {
  return new Set(String(text || '').toLowerCase().match(/[a-z0-9]+/g)?.map((w) => {
    if (SYNONYMS[w]) return SYNONYMS[w];
    const single = w.length > 3 && w.endsWith('s') && !w.endsWith('ss') && w !== 'glasses' ? w.slice(0, -1) : w;
    return SYNONYMS[single] || single;
  }).filter((w) => !STOP.has(w) && !/^\d{1,2}$/.test(w)) || []);
}

const shared = (a, b) => [...a].filter((w) => b.has(w)).length;
const all = (i) => words(`${i.item_name} ${i.category || ''} ${i.description || ''}`);

/** 0 means no match. Higher is more likely to be the same item. */
function score(a, b) {
  const nameHit = shared(words(a.item_name), all(b)) + shared(words(b.item_name), all(a));
  if (!nameHit) return 0; // place and date alone are not evidence

  let points = nameHit * 3 + shared(all(a), all(b));
  points += Math.min(shared(words(a.location), words(b.location)), 2) * 2;
  if (a.occurred_on && b.occurred_on) {
    const days = Math.abs(new Date(a.occurred_on) - new Date(b.occurred_on)) / 86400000;
    if (days <= 3) points += 2;
  }
  return points;
}

module.exports = { score };
