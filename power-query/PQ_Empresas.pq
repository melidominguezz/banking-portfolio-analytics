let
    Origen = Csv.Document(File.Contents(pRutaDatos & "\empresas.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Encabezados = Table.PromoteHeaders(Origen, [PromoteAllScalars=true]),
    Esquema = if Table.ColumnNames(Encabezados) <> {"ORG_ID", "EMPRESA", "EMPRESA_ID", "NIVEL", "CUENTAS_ACTIVAS", "CUENTAS_INACTIVAS", "CUENTAS_BLOQUEADAS", "SECTOR", "SECTOR_RESTRINGIDO", "CODIGO", "CLASIFICACION", "INDICADOR_1", "INDICADOR_2", "DEUDA_ENTIDAD", "DEUDA_SISTEMA", "EMPLEADOS_MES", "EMPLEADOS_PROM_3M", "SUMA_HABERES", "PROMEDIO_3M", "ASALARIADOS", "FUENTE", "FECHA_INFO", "EJECUTIVO_ID"} then error "Esquema CSV incorrecto: Empresas" else Encabezados,
    Limpieza = Table.TransformColumns(Esquema, List.Transform({"ORG_ID", "EMPRESA", "EMPRESA_ID", "SECTOR", "CLASIFICACION", "FUENTE", "FECHA_INFO", "EJECUTIVO_ID"}, (c) => {c, each if _ = null then null else let t = Text.Trim(Text.Clean(_)) in if t = "" then null else t, type nullable text})),
    Vacios = Table.ReplaceValue(Limpieza, "", null, Replacer.ReplaceValue, Table.ColumnNames(Limpieza)),
    Tipos = Table.TransformColumnTypes(Vacios, {{"ORG_ID", type text}, {"EMPRESA", type text}, {"EMPRESA_ID", type text}, {"NIVEL", type number}, {"CUENTAS_ACTIVAS", type number}, {"CUENTAS_INACTIVAS", type number}, {"CUENTAS_BLOQUEADAS", type number}, {"SECTOR", type text}, {"SECTOR_RESTRINGIDO", type number}, {"CODIGO", type number}, {"CLASIFICACION", type text}, {"INDICADOR_1", type number}, {"INDICADOR_2", type number}, {"DEUDA_ENTIDAD", type number}, {"DEUDA_SISTEMA", type number}, {"EMPLEADOS_MES", type number}, {"EMPLEADOS_PROM_3M", type number}, {"SUMA_HABERES", type number}, {"PROMEDIO_3M", type number}, {"ASALARIADOS", type number}, {"FUENTE", type text}, {"FECHA_INFO", type text}, {"EJECUTIVO_ID", type text}}, "en-US"),
    Errores = Table.SelectRowsWithErrors(Tipos),
    Resultado = if Table.RowCount(Errores) > 0 then error "Valores incompatibles con el esquema: Empresas" else Tipos
in
    Resultado
