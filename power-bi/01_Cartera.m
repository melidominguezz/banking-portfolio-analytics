let
    pRutaDatos = "C:\RUTA\banking-portfolio-analytics\datos",
    PQ_Cartera = let
    Origen = Csv.Document(File.Contents(pRutaDatos & "\cartera.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Encabezados = Table.PromoteHeaders(Origen, [PromoteAllScalars=true]),
    Esquema = if Table.ColumnNames(Encabezados) <> {"EMPRESA_ID", "EMPRESA", "CLIENTE_ID", "CLIENTE", "NIVEL_RIESGO", "SECTOR_RESTRINGIDO", "CLASIFICACION", "ANTIGUEDAD_MESES", "HABER_UMES", "HABER_PROM_U3M", "CUENTA_USD", "TARJETA_B", "ADICIONALES_B", "TARJETA_A", "SEG_HOGAR", "SEG_RC", "SEG_AUTO", "SEG_VIDA", "SEG_PROTECCION", "SEG_AHORRO", "SEG_ACCIDENTES", "CRED_PERSONALES", "MONTO_ORIGINAL", "SALDO_ACTUAL", "PLAZO_FIJO_PESOS", "PLAZO_FIJO_USD", "TIENE_PLAN", "TIPO_PLAN", "SUCURSAL_FICTICIA", "DEUDA_TARJETA_A", "DEUDA_TARJETA_B", "USUARIO_ID", "EJECUTIVO_ID", "PERSONA_ID"} then error "Esquema CSV incorrecto: Cartera" else Encabezados,
    Limpieza = Table.TransformColumns(Esquema, List.Transform({"EMPRESA_ID", "EMPRESA", "CLIENTE_ID", "CLIENTE", "CLASIFICACION", "TIPO_PLAN", "USUARIO_ID", "EJECUTIVO_ID", "PERSONA_ID"}, (c) => {c, each if _ = null then null else let t = Text.Trim(Text.Clean(_)) in if t = "" then null else t, type nullable text})),
    Vacios = Table.ReplaceValue(Limpieza, "", null, Replacer.ReplaceValue, Table.ColumnNames(Limpieza)),
    Tipos = Table.TransformColumnTypes(Vacios, {{"EMPRESA_ID", type text}, {"EMPRESA", type text}, {"CLIENTE_ID", type text}, {"CLIENTE", type text}, {"NIVEL_RIESGO", type number}, {"SECTOR_RESTRINGIDO", type number}, {"CLASIFICACION", type text}, {"ANTIGUEDAD_MESES", type number}, {"HABER_UMES", type number}, {"HABER_PROM_U3M", type number}, {"CUENTA_USD", type number}, {"TARJETA_B", type number}, {"ADICIONALES_B", type number}, {"TARJETA_A", type number}, {"SEG_HOGAR", type number}, {"SEG_RC", type number}, {"SEG_AUTO", type number}, {"SEG_VIDA", type number}, {"SEG_PROTECCION", type number}, {"SEG_AHORRO", type number}, {"SEG_ACCIDENTES", type number}, {"CRED_PERSONALES", type number}, {"MONTO_ORIGINAL", type number}, {"SALDO_ACTUAL", type number}, {"PLAZO_FIJO_PESOS", type number}, {"PLAZO_FIJO_USD", type number}, {"TIENE_PLAN", type number}, {"TIPO_PLAN", type text}, {"SUCURSAL_FICTICIA", type number}, {"DEUDA_TARJETA_A", type number}, {"DEUDA_TARJETA_B", type number}, {"USUARIO_ID", type text}, {"EJECUTIVO_ID", type text}, {"PERSONA_ID", type text}}, "en-US"),
    Errores = Table.SelectRowsWithErrors(Tipos),
    Resultado = if Table.RowCount(Errores) > 0 then error "Valores incompatibles con el esquema: Cartera" else Tipos
in
    Resultado,
    PQ_Empresas = let
    Origen = Csv.Document(File.Contents(pRutaDatos & "\empresas.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Encabezados = Table.PromoteHeaders(Origen, [PromoteAllScalars=true]),
    Esquema = if Table.ColumnNames(Encabezados) <> {"ORG_ID", "EMPRESA", "EMPRESA_ID", "NIVEL", "CUENTAS_ACTIVAS", "CUENTAS_INACTIVAS", "CUENTAS_BLOQUEADAS", "SECTOR", "SECTOR_RESTRINGIDO", "CODIGO", "CLASIFICACION", "INDICADOR_1", "INDICADOR_2", "DEUDA_ENTIDAD", "DEUDA_SISTEMA", "EMPLEADOS_MES", "EMPLEADOS_PROM_3M", "SUMA_HABERES", "PROMEDIO_3M", "ASALARIADOS", "FUENTE", "FECHA_INFO", "EJECUTIVO_ID"} then error "Esquema CSV incorrecto: Empresas" else Encabezados,
    Limpieza = Table.TransformColumns(Esquema, List.Transform({"ORG_ID", "EMPRESA", "EMPRESA_ID", "SECTOR", "CLASIFICACION", "FUENTE", "FECHA_INFO", "EJECUTIVO_ID"}, (c) => {c, each if _ = null then null else let t = Text.Trim(Text.Clean(_)) in if t = "" then null else t, type nullable text})),
    Vacios = Table.ReplaceValue(Limpieza, "", null, Replacer.ReplaceValue, Table.ColumnNames(Limpieza)),
    Tipos = Table.TransformColumnTypes(Vacios, {{"ORG_ID", type text}, {"EMPRESA", type text}, {"EMPRESA_ID", type text}, {"NIVEL", type number}, {"CUENTAS_ACTIVAS", type number}, {"CUENTAS_INACTIVAS", type number}, {"CUENTAS_BLOQUEADAS", type number}, {"SECTOR", type text}, {"SECTOR_RESTRINGIDO", type number}, {"CODIGO", type number}, {"CLASIFICACION", type text}, {"INDICADOR_1", type number}, {"INDICADOR_2", type number}, {"DEUDA_ENTIDAD", type number}, {"DEUDA_SISTEMA", type number}, {"EMPLEADOS_MES", type number}, {"EMPLEADOS_PROM_3M", type number}, {"SUMA_HABERES", type number}, {"PROMEDIO_3M", type number}, {"ASALARIADOS", type number}, {"FUENTE", type text}, {"FECHA_INFO", type text}, {"EJECUTIVO_ID", type text}}, "en-US"),
    Errores = Table.SelectRowsWithErrors(Tipos),
    Resultado = if Table.RowCount(Errores) > 0 then error "Valores incompatibles con el esquema: Empresas" else Tipos
in
    Resultado,
    PQ_Nuevos = let
    Origen = Csv.Document(File.Contents(pRutaDatos & "\nuevos.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Encabezados = Table.PromoteHeaders(Origen, [PromoteAllScalars=true]),
    Esquema = if Table.ColumnNames(Encabezados) <> {"EMPRESA_ID", "EMPRESA", "CLIENTE_ID", "CLIENTE", "CLASIFICACION", "ANTIGUEDAD_MESES", "HABER_UMES", "TIENE_PLAN", "ESTADO"} then error "Esquema CSV incorrecto: Nuevos" else Encabezados,
    Limpieza = Table.TransformColumns(Esquema, List.Transform({"EMPRESA_ID", "EMPRESA", "CLIENTE_ID", "CLIENTE", "CLASIFICACION", "ESTADO"}, (c) => {c, each if _ = null then null else let t = Text.Trim(Text.Clean(_)) in if t = "" then null else t, type nullable text})),
    Vacios = Table.ReplaceValue(Limpieza, "", null, Replacer.ReplaceValue, Table.ColumnNames(Limpieza)),
    Tipos = Table.TransformColumnTypes(Vacios, {{"EMPRESA_ID", type text}, {"EMPRESA", type text}, {"CLIENTE_ID", type text}, {"CLIENTE", type text}, {"CLASIFICACION", type text}, {"ANTIGUEDAD_MESES", type number}, {"HABER_UMES", type number}, {"TIENE_PLAN", type number}, {"ESTADO", type text}}, "en-US"),
    Errores = Table.SelectRowsWithErrors(Tipos),
    Resultado = if Table.RowCount(Errores) > 0 then error "Valores incompatibles con el esquema: Nuevos" else Tipos
in
    Resultado,
    PQ_Remod = let
    Origen = Csv.Document(File.Contents(pRutaDatos & "\remod.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Encabezados = Table.PromoteHeaders(Origen, [PromoteAllScalars=true]),
    Esquema = if Table.ColumnNames(Encabezados) <> {"EMPRESA_ID", "EMPRESA", "CLIENTE_ID", "CLIENTE", "CLASIFICACION", "ANTIGUEDAD_MESES", "HABER_UMES", "TIPO_PLAN", "EJECUTIVO_ID", "PERSONA_ID"} then error "Esquema CSV incorrecto: Remod" else Encabezados,
    Limpieza = Table.TransformColumns(Esquema, List.Transform({"EMPRESA_ID", "EMPRESA", "CLIENTE_ID", "CLIENTE", "CLASIFICACION", "TIPO_PLAN", "EJECUTIVO_ID", "PERSONA_ID"}, (c) => {c, each if _ = null then null else let t = Text.Trim(Text.Clean(_)) in if t = "" then null else t, type nullable text})),
    Vacios = Table.ReplaceValue(Limpieza, "", null, Replacer.ReplaceValue, Table.ColumnNames(Limpieza)),
    Tipos = Table.TransformColumnTypes(Vacios, {{"EMPRESA_ID", type text}, {"EMPRESA", type text}, {"CLIENTE_ID", type text}, {"CLIENTE", type text}, {"CLASIFICACION", type text}, {"ANTIGUEDAD_MESES", type number}, {"HABER_UMES", type number}, {"TIPO_PLAN", type text}, {"EJECUTIVO_ID", type text}, {"PERSONA_ID", type text}}, "en-US"),
    Errores = Table.SelectRowsWithErrors(Tipos),
    Resultado = if Table.RowCount(Errores) > 0 then error "Valores incompatibles con el esquema: Remod" else Tipos
in
    Resultado,
    Salida = let
    Base = PQ_Cartera,
    Empresas = Table.SelectColumns(PQ_Empresas, {"EMPRESA_ID", "SECTOR"}),
    Nuevos = List.Buffer(PQ_Nuevos[CLIENTE_ID]),
    Remod = List.Buffer(PQ_Remod[CLIENTE_ID]),
    Conteos = Table.Group(Base, {"CLIENTE_ID"}, {{"Coincidencias", each Table.RowCount(_), Int64.Type}}),
    Cruce = Table.NestedJoin(Base, {"EMPRESA_ID"}, Empresas, {"EMPRESA_ID"}, "EmpresaRef", JoinKind.LeftOuter),
    Integridad = Table.AddColumn(Cruce, "INTEGRIDAD_PQ", each Table.RowCount([EmpresaRef]) = 1, type logical),
    Sector = Table.AddColumn(Integridad, "SECTOR_PQ", each if [INTEGRIDAD_PQ] then [EmpresaRef]{0}[SECTOR] else null, type nullable text),
    CruceConteos = Table.NestedJoin(Sector, {"CLIENTE_ID"}, Conteos, {"CLIENTE_ID"}, "Conteos", JoinKind.LeftOuter),
    Duplicados = Table.AddColumn(CruceConteos, "DUPLICADO_PQ", each [Conteos]{0}[Coincidencias] > 1, type logical),
    Origen = Table.AddColumn(Duplicados, "ORIGEN_PQ", each if List.Contains(Nuevos,[CLIENTE_ID]) and List.Contains(Remod,[CLIENTE_ID]) then "NUEVO + REMODULACION" else if List.Contains(Nuevos,[CLIENTE_ID]) then "NUEVO" else if List.Contains(Remod,[CLIENTE_ID]) then "REMODULACION" else "CARTERA", type text),
    Completitud = Table.AddColumn(Origen, "COMPLETITUD_PQ", each List.NonNullCount({[EMPRESA_ID],[CLIENTE_ID],[CLASIFICACION],[HABER_UMES]}) = 4, type logical),
    Consistencia = Table.AddColumn(Completitud, "CONSISTENCIA_PQ", each List.NonNullCount({[ANTIGUEDAD_MESES],[HABER_UMES],[MONTO_ORIGINAL],[SALDO_ACTUAL]}) = 4 and [ANTIGUEDAD_MESES] >= 0 and [HABER_UMES] >= 0 and [MONTO_ORIGINAL] >= 0 and [SALDO_ACTUAL] >= 0 and [SALDO_ACTUAL] <= [MONTO_ORIGINAL], type logical),
    Resultado = Table.RemoveColumns(Consistencia,{"EmpresaRef","Conteos"}),
    Calidad = Table.AddColumn(Resultado, "CALIDAD_OK", each if [COMPLETITUD_PQ] and [CONSISTENCIA_PQ] and [INTEGRIDAD_PQ] and not [DUPLICADO_PQ] then 1 else 0, Int64.Type),
    Productos = Table.AddColumn(Calidad, "CANT_PRODUCTOS", each List.Count(List.Select(Record.ToList(Record.SelectFields(_, {"CUENTA_USD", "TARJETA_A", "TARJETA_B", "SEG_HOGAR", "SEG_RC", "SEG_AUTO", "SEG_VIDA", "SEG_PROTECCION", "SEG_AHORRO", "SEG_ACCIDENTES", "CRED_PERSONALES", "PLAZO_FIJO_PESOS", "PLAZO_FIJO_USD"})), each _ <> null and _ > 0)), Int64.Type),
    Seguros = Table.AddColumn(Productos, "TIENE_SEGUROS", each if List.Sum(List.RemoveNulls(Record.ToList(Record.SelectFields(_, {"SEG_HOGAR", "SEG_RC", "SEG_AUTO", "SEG_VIDA", "SEG_PROTECCION", "SEG_AHORRO", "SEG_ACCIDENTES"})))) > 0 then 1 else 0, Int64.Type),
    Restriccion = Table.AddColumn(Seguros, "RESTRICTIVO", each if [NIVEL_RIESGO] = null or [SECTOR_RESTRINGIDO] = null or [NIVEL_RIESGO] >= 2 or [SECTOR_RESTRINGIDO] = 1 or ([CLASIFICACION] <> null and Text.Contains([CLASIFICACION], "Restric")) then 1 else 0, Int64.Type),
    Score = Table.AddColumn(Restriccion, "SCORE_OPORTUNIDAD", each (if [HABER_UMES] <> null and [HABER_UMES] >= 1500000 then 25 else 0) + (if [ANTIGUEDAD_MESES] <> null and [ANTIGUEDAD_MESES] >= 12 then 10 else 0) + (if [TARJETA_A] = 0 then 15 else 0) + (if [TARJETA_B] = 0 then 5 else 0) + (if [TIENE_SEGUROS] = 0 then 10 else 0) + (if [PLAZO_FIJO_PESOS] = 0 and [PLAZO_FIJO_USD] = 0 then 15 else 0) + (if [CANT_PRODUCTOS] <= 1 then 20 else 0) - 50 * [RESTRICTIVO], Int64.Type),
    Segmento = Table.AddColumn(Score, "SEGMENTO_SCORE", each if [SCORE_OPORTUNIDAD] >= 50 then "Alta" else if [SCORE_OPORTUNIDAD] >= 25 then "Media" else "Baja", type text),
    Tarjeta = Table.AddColumn(Segmento, "OP_TARJETA", each if [CALIDAD_OK] = 1 and [RESTRICTIVO] = 0 and [HABER_UMES] >= 1500000 and ([TARJETA_A] = 0 or [TARJETA_B] = 0) then 1 else 0, Int64.Type),
    Seguro = Table.AddColumn(Tarjeta, "OP_SEGURO", each if [CALIDAD_OK] = 1 and [RESTRICTIVO] = 0 and [TIENE_SEGUROS] = 0 and [ANTIGUEDAD_MESES] >= 12 then 1 else 0, Int64.Type),
    Ahorro = Table.AddColumn(Seguro, "OP_AHORRO", each if [CALIDAD_OK] = 1 and [RESTRICTIVO] = 0 and [HABER_UMES] >= 1500000 and [PLAZO_FIJO_PESOS] = 0 and [PLAZO_FIJO_USD] = 0 then 1 else 0, Int64.Type),
    Motivo = Table.AddColumn(Ahorro, "MOTIVO", each if [CALIDAD_OK] = 0 then "Revisar datos" else if [RESTRICTIVO] = 1 then "Excluido por restriccion" else if [OP_TARJETA]+[OP_SEGURO]+[OP_AHORRO]=0 then "Sin oportunidad" else Text.Combine(List.RemoveNulls({if [OP_TARJETA]=1 then "Tarjeta" else null, if [OP_SEGURO]=1 then "Seguro" else null, if [OP_AHORRO]=1 then "Ahorro" else null}), "; "), type text)
in
    Motivo
in
    Salida
