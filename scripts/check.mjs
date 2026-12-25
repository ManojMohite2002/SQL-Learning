import { DatabaseSync } from 'node:sqlite';
import { readFileSync, readdirSync } from 'node:fs';
import assert from 'node:assert/strict';

const read = path => readFileSync(new URL('../' + path, import.meta.url), 'utf8');
const db = new DatabaseSync(':memory:');
db.exec(read('datasets/sales/schema.sql'));
db.exec(read('datasets/sales/seed.sql'));
assert.throws(() => db.exec("INSERT INTO payments VALUES (6,999,100)"), /FOREIGN KEY/);
assert.throws(() => db.exec("INSERT INTO payments VALUES (6,101,-1)"), /CHECK/);
db.exec('PRAGMA query_only = ON');
let tested = 0;
for (const root of ['modules', 'business-scenarios']) {
  const dir = new URL('../' + root + '/', import.meta.url);
  for (const entry of readdirSync(dir, {withFileTypes:true})) {
    if (!entry.isDirectory()) continue;
    const path = root + '/' + entry.name;
    const rows = db.prepare(read(path + '/query.sql')).all();
    assert.deepEqual(rows.map(row => Object.values(row)), JSON.parse(read(path + '/expected.json')), path);
    console.log('PASS', path);
    if (process.argv.includes('--show')) console.table(rows);
    tested++;
  }
}
assert.ok(tested > 0);
console.log(tested + ' query results and 2 integrity checks passed');
db.close();
