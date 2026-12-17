"""Ejecuta la demo ficticia en SQLite en memoria y compara resultados."""
import json
import sqlite3
from pathlib import Path

base = Path(__file__).resolve().parent
with sqlite3.connect(':memory:') as conn:
    conn.executescript((base / '01_datos_sinteticos.sql').read_text(encoding='utf-8'))
    assert conn.execute('SELECT COUNT(*) FROM demo_ventas').fetchone()[0] == 17
    expected = json.loads((base / 'resultados_demo.json').read_text(encoding='utf-8'))
    for name, target in expected.items():
        cur = conn.execute((base / name).read_text(encoding='utf-8'))
        actual = {'columns': [col[0] for col in cur.description], 'rows': [list(row) for row in cur.fetchall()]}
        assert actual == target, (name, actual, target)
        print(f'OK: {name}')
    assert next(r for r in expected['05_recuperacion.sql']['rows'] if r[0] == 1)[-1] == 0
    print('OK: reconciliación de efectos y 4 consultas verificadas')
