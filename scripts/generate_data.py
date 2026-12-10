"""Generate an independent fictional scenario. Never reads the original banking data."""
import argparse
import csv
import json
import random
from pathlib import Path
from collections import defaultdict

ROOT=Path(__file__).resolve().parents[1]

def generate(output, seed=202506, customers=862, companies=96):
    if not 9 <= customers or not 1 <= companies <= customers:
        raise ValueError('Require at least 9 clients and 1..clients companies')
    output=Path(output); output.mkdir(parents=True,exist_ok=True)
    schema=json.loads((ROOT/'datos/schema.json').read_text())
    rng=random.Random(seed)
    def blank(table): return {k:0 if t=='REAL' else '' for k,t in schema[table].items()}
    groups=defaultdict(list); cartera=[]; nuevos=[]; remod=[]; historial=[]; empresas=[]
    classes=['Estable','Desarrollo','Seguimiento','Restriccion','Expansion','Recuperacion','Revision','Sin clasificar']
    products=['CUENTA_USD','TARJETA_A','TARJETA_B','SEG_HOGAR','SEG_RC','SEG_AUTO','SEG_VIDA','SEG_PROTECCION','SEG_AHORRO','SEG_ACCIDENTES','CRED_PERSONALES','PLAZO_FIJO_PESOS','PLAZO_FIJO_USD']
    for i in range(1,customers+1):
        e=i if i<=companies else rng.randint(1,companies)
        c=blank('cartera'); c.update(EMPRESA_ID=f'FIC-E{e:03}',EMPRESA=f'Empresa ficticia {e:03}',CLIENTE_ID=f'FIC-C{i:04}',CLIENTE=f'Cliente ficticio {i:04}',NIVEL_RIESGO=rng.choices([1,2,3,4,5],[75,12,7,4,2])[0],SECTOR_RESTRINGIDO=int(rng.random()<.04),CLASIFICACION=rng.choice(classes),ANTIGUEDAD_MESES=rng.randint(0,180),HABER_UMES=rng.randint(45,260)*10000,HABER_PROM_U3M=rng.randint(45,260)*10000,TIPO_PLAN=rng.choice(['Basico','Plus','Premium','Sin plan']),SUCURSAL_FICTICIA=rng.randint(1,8),USUARIO_ID=f'FIC-U{rng.randint(1,8):02}',EJECUTIVO_ID=f'FIC-X{rng.randint(1,12):02}',PERSONA_ID=f'FIC-P{i:04}')
        for field in products: c[field]=int(rng.random() < (.55 if field.startswith('TARJETA') else .12))
        c['TIENE_PLAN']=int(c['TIPO_PLAN']!='Sin plan'); c['ADICIONALES_B']=rng.randint(0,2) if c['TARJETA_B'] else 0
        c['MONTO_ORIGINAL']=rng.randint(10,400)*10000 if c['CRED_PERSONALES'] else 0
        c['SALDO_ACTUAL']=int(c['MONTO_ORIGINAL']*rng.random())
        for k in ['A','B']: c[f'DEUDA_TARJETA_{k}']=rng.randint(0,100)*10000 if c[f'TARJETA_{k}'] else 0
        # Exactly nine distinct clients have intentional quality exceptions.
        if i<=3: c['CLASIFICACION']=''
        elif i<=7: c['HABER_UMES']=''
        elif i<=9: c['ANTIGUEDAD_MESES']=-2
        cartera.append(c); groups[e].append(c)
        if rng.random()<.08:
            n={k:c.get(k,'') for k in schema['nuevos']}; n['ESTADO']=rng.choice(['Pendiente','Interesado','No interesado']); nuevos.append(n)
        if rng.random()<.59: remod.append({k:c.get(k,'') for k in schema['remod']})
        h={'CLIENTE_ID':c['CLIENTE_ID']}; salary=c['HABER_UMES']; count=sum(c[k]>0 for k in products)
        for m in range(1,13):
            active=12-m<=max(0,c['ANTIGUEDAD_MESES']); h[f'HAB_2025-{m:02}']=('' if not active or salary=='' else salary if m==12 else round(salary*(.70+.025*m)*rng.uniform(.9,1.1)/1000)*1000)
            h[f'PROD_2025-{m:02}']=('' if not active else max(0,count-rng.randint(0,min(3,12-m))))
        historial.append(h)
    for e,clients in sorted(groups.items()):
        row=blank('empresas'); salaries=[c['HABER_UMES'] for c in clients if c['HABER_UMES']!='']; row.update(ORG_ID=f'FIC-O{e:03}',EMPRESA=f'Empresa ficticia {e:03}',EMPRESA_ID=f'FIC-E{e:03}',NIVEL=rng.randint(1,5),CUENTAS_ACTIVAS=len(clients),SECTOR=rng.choice(['Comercio','Industria','Tecnologia','Servicios']),CODIGO=rng.randint(1,5),CLASIFICACION=rng.choice(classes),INDICADOR_1=round(rng.random(),2),INDICADOR_2=round(rng.random(),2),DEUDA_ENTIDAD=rng.randint(0,100)*100000,DEUDA_SISTEMA=rng.randint(100,300)*100000,EMPLEADOS_MES=len(clients),EMPLEADOS_PROM_3M=len(clients),SUMA_HABERES=sum(salaries),PROMEDIO_3M=round(sum(salaries)/len(salaries),2) if salaries else 0,ASALARIADOS=len(clients),FUENTE='Simulacion independiente',FECHA_INFO='2026-01-01',EJECUTIVO_ID=f'FIC-X{rng.randint(1,12):02}'); empresas.append(row)
    for table,rows in dict(cartera=cartera,empresas=empresas,nuevos=nuevos,remod=remod,historial=historial).items():
        with (output/f'{table}.csv').open('w',encoding='utf-8-sig',newline='') as file:
            w=csv.DictWriter(file,fieldnames=list(schema[table])); w.writeheader(); w.writerows(rows)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__); parser.add_argument('--output',type=Path,default=ROOT/'outputs'/'synthetic'); parser.add_argument('--seed',type=int,default=202506); parser.add_argument('--customers',type=int,default=862); parser.add_argument('--companies',type=int,default=96); args=parser.parse_args()
    if args.output.resolve()==(ROOT/'datos').resolve(): raise SystemExit('Use a separate directory to preserve the published snapshot.')
    generate(args.output,args.seed,args.customers,args.companies)
