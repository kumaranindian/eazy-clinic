// Merges translation fragments into packages/app_core/lib/l10n/app_{en,ta,hi,ar}.arb.
//
// A fragment is a JSON object: key -> { en, ta, hi, ar, description?, placeholders? }.
// Keys already present with the same English text are skipped; a key present
// with different English text is a conflict and stops the merge.
//
// Usage: node scripts/l10n_merge.js <fragment.json> [more.json ...]
const fs = require('fs');
const path = require('path');

const dir = path.join(__dirname, '..', 'packages', 'app_core', 'lib', 'l10n');
const langs = ['en', 'ta', 'hi', 'ar'];
const arbs = Object.fromEntries(
  langs.map((l) => [l, JSON.parse(fs.readFileSync(path.join(dir, `app_${l}.arb`), 'utf8'))]),
);

const conflicts = [];
let added = 0;
for (const file of process.argv.slice(2)) {
  const frag = JSON.parse(fs.readFileSync(file, 'utf8'));
  for (const [key, v] of Object.entries(frag)) {
    if (!/^[a-z][a-zA-Z0-9]*$/.test(key)) {
      conflicts.push(`${file}: bad key "${key}"`);
      continue;
    }
    const missing = langs.filter((l) => typeof v[l] !== 'string');
    if (missing.length) {
      conflicts.push(`${file}: ${key} lacks ${missing.join(', ')}`);
      continue;
    }
    if (key in arbs.en) {
      if (arbs.en[key] !== v.en) {
        conflicts.push(`${file}: ${key} exists as "${arbs.en[key]}", fragment says "${v.en}"`);
      }
      continue;
    }
    for (const l of langs) arbs[l][key] = v[l];
    const meta = {};
    if (v.description) meta.description = v.description;
    if (v.placeholders) meta.placeholders = v.placeholders;
    if (Object.keys(meta).length) arbs.en[`@${key}`] = meta;
    added++;
  }
}
if (conflicts.length) {
  console.error(conflicts.join('\n'));
  process.exit(1);
}
for (const l of langs) {
  fs.writeFileSync(path.join(dir, `app_${l}.arb`), JSON.stringify(arbs[l], null, 2) + '\n');
}
console.log(`added ${added} keys`);
