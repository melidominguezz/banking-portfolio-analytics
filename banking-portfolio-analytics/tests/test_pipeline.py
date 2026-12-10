import csv
import tempfile
import unittest
from pathlib import Path
from scripts.build_database import load_database, metrics, ROOT
from scripts.generate_data import generate

class PipelineTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls): cls.db=load_database()
    @classmethod
    def tearDownClass(cls): cls.db.close()
    def test_snapshot_counts(self):
        self.assertEqual({t:self.db.execute(f'SELECT COUNT(*) FROM {t}').fetchone()[0] for t in ['cartera','empresas','nuevos','remod','historial']},{'cartera':862,'empresas':96,'nuevos':70,'remod':505,'historial':862})
    def test_identity_and_references(self):
        m=metrics(self.db); self.assertEqual(m['clientes'],862); self.assertEqual(m['empresas'],96)
        self.assertEqual(self.db.execute('SELECT COUNT(*) FROM cartera_analitica WHERE duplicado=1 OR integridad=0').fetchone()[0],0)
        for table in ['nuevos','remod','historial']:
            self.assertEqual(self.db.execute(f'SELECT COUNT(*) FROM {table} a LEFT JOIN cartera c ON a.CLIENTE_ID=c.CLIENTE_ID WHERE c.CLIENTE_ID IS NULL').fetchone()[0],0)
    def test_intentional_anomalies(self):
        self.assertEqual(metrics(self.db)['registros_validos'],853)
        self.assertEqual(self.db.execute('SELECT COUNT(*) FROM cartera_analitica WHERE completitud=0').fetchone()[0],7)
    def test_exclusion_rules(self):
        self.assertEqual(self.db.execute('SELECT COUNT(*) FROM cartera_analitica WHERE (calidad_ok=0 OR restrictivo=1) AND op_tarjeta+op_seguro+op_ahorro>0').fetchone()[0],0)
    def test_history(self):
        self.assertEqual(self.db.execute('SELECT COUNT(*) FROM historial_mensual').fetchone()[0],862*12)
        self.assertEqual(self.db.execute("SELECT COUNT(*) FROM historial_mensual h JOIN cartera c USING(CLIENTE_ID) WHERE mes='2025-12-01' AND h.haber IS NOT c.HABER_UMES").fetchone()[0],0)
    def test_no_join_fanout(self):
        self.assertEqual(self.db.execute('SELECT COUNT(*) FROM cartera_analitica').fetchone()[0],862)
    def test_fictional_identifiers(self):
        with (ROOT/'datos/cartera.csv').open(encoding='utf-8-sig') as f:
            for row in csv.DictReader(f):
                self.assertRegex(row['CLIENTE_ID'],r'^FIC-C\d+$'); self.assertRegex(row['EMPRESA_ID'],r'^FIC-E\d+$'); self.assertTrue(row['CLIENTE'].startswith('Cliente ficticio ')); self.assertTrue(row['EMPRESA'].startswith('Empresa ficticia '))
    def test_generator_reproducible(self):
        with tempfile.TemporaryDirectory() as tmp:
            a,b=Path(tmp)/'a',Path(tmp)/'b'; generate(a,99,100,10); generate(b,99,100,10)
            for file in a.glob('*.csv'): self.assertEqual(file.read_bytes(),(b/file.name).read_bytes())
            db=load_database(a)
            try:
                self.assertEqual(metrics(db)['registros_validos'],91); self.assertEqual(metrics(db)['clientes'],100)
            finally: db.close()
    def test_quality_mutations(self):
        db=load_database()
        try:
            db.execute("INSERT INTO cartera SELECT * FROM cartera WHERE CLIENTE_ID='FIC-C0001'")
            self.assertEqual(db.execute("SELECT SUM(duplicado) FROM cartera_analitica WHERE CLIENTE_ID='FIC-C0001'").fetchone()[0],2)
            db.execute("UPDATE cartera SET EMPRESA_ID='FIC-E999' WHERE CLIENTE_ID='FIC-C0002'")
            self.assertEqual(db.execute("SELECT integridad FROM cartera_analitica WHERE CLIENTE_ID='FIC-C0002'").fetchone()[0],0)
        finally: db.close()

if __name__=='__main__': unittest.main()
