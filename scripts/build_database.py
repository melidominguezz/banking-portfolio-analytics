"""Load synthetic CSVs into SQLite and export analytical results."""
import argparse
import csv
import json
import sqlite3
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

def load_database(data_dir=ROOT/'datos', database=':memory:'):
    schema = json.loads((ROOT/'datos/schema.json').read_text())
    db = sqlite3.connect(database)
    db.row_factory = sqlite3.Row
    db.executescript((ROOT/'sql/01_schema.sql').read_text())
    for table, fields in schema.items():
        with (Path(data_dir)/f'{table}.csv').open(encoding='utf-8-sig', newline='') as file:
            reader = csv.DictReader(file)
            if reader.fieldnames != list(fields):
                raise ValueError(f'Invalid schema: {table}')
            rows = []
            for row in reader:
                if None in row or any(v is None for v in row.values()):
                    raise ValueError(f'Invalid row shape: {table}')
                rows.append(tuple(None if not v.strip() else float(v) if fields[k]=='REAL' else v.strip() for k,v in row.items()))
            db.executemany(f'INSERT INTO {table} VALUES ({",".join("?" for _ in fields)})', rows)
    db.executescript((ROOT/'sql/02_views.sql').read_text())
    db.commit()
    return db

def metrics(db):
    return dict(db.execute('''SELECT COUNT(*) AS registros, COUNT(DISTINCT CLIENTE_ID) AS clientes, COUNT(DISTINCT EMPRESA_ID) AS empresas, SUM(calidad_ok) AS registros_validos, ROUND(100.0*AVG(calidad_ok),2) AS calidad_pct, SUM(op_tarjeta) AS op_tarjeta, SUM(op_seguro) AS op_seguro, SUM(op_ahorro) AS op_ahorro, SUM(CASE WHEN op_tarjeta+op_seguro+op_ahorro>0 THEN 1 ELSE 0 END) AS clientes_con_oportunidad, ROUND(AVG(HABER_UMES),2) AS haber_promedio FROM cartera_analitica''').fetchone())

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--data-dir',type=Path,default=ROOT/'datos')
    parser.add_argument('--output',type=Path,default=ROOT/'outputs')
    args=parser.parse_args()
    args.output.mkdir(parents=True,exist_ok=True)
    dest=args.output/'cartera.sqlite'
    if dest.exists():
        raise SystemExit(f'{dest} already exists; choose a new output directory or remove the generated database.')
    with load_database(args.data_dir,str(dest)) as db:
        summary=metrics(db)
        (args.output/'resumen.json').write_text(json.dumps(summary,indent=2),encoding='utf-8')
        for view in ('cartera_analitica','historial_mensual'):
            query=db.execute(f'SELECT * FROM {view}')
            with (args.output/f'{view}.csv').open('w',encoding='utf-8',newline='') as file:
                writer=csv.writer(file); writer.writerow([c[0] for c in query.description]); writer.writerows(query)
        print(json.dumps(summary,indent=2))

if __name__=='__main__': main()
