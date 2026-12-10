let
    Origen = Csv.Document(File.Contents(pRutaDatos & "\remod.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Encabezados = Table.PromoteHeaders(Origen, [PromoteAllScalars=true]),
    Esquema = if Table.ColumnNames(Encabezados) <> {"EMPRESA_ID", "EMPRESA", "CLIENTE_ID", "CLIENTE", "CLASIFICACION", "ANTIGUEDAD_MESES", "HABER_UMES", "TIPO_PLAN", "EJECUTIVO_ID", "PERSONA_ID"} then error "Esquema CSV incorrecto: Remod" else Encabezados,
    Limpieza = Table.TransformColumns(Esquema, List.Transform({"EMPRESA_ID", "EMPRESA", "CLIENTE_ID", "CLIENTE", "CLASIFICACION", "TIPO_PLAN", "EJECUTIVO_ID", "PERSONA_ID"}, (c) => {c, each if _ = null then null else let t = Text.Trim(Text.Clean(_)) in if t = "" then null else t, type nullable text})),
    Vacios = Table.ReplaceValue(Limpieza, "", null, Replacer.ReplaceValue, Table.ColumnNames(Limpieza)),
    Tipos = Table.TransformColumnTypes(Vacios, {{"EMPRESA_ID", type text}, {"EMPRESA", type text}, {"CLIENTE_ID", type text}, {"CLIENTE", type text}, {"CLASIFICACION", type text}, {"ANTIGUEDAD_MESES", type number}, {"HABER_UMES", type number}, {"TIPO_PLAN", type text}, {"EJECUTIVO_ID", type text}, {"PERSONA_ID", type text}}, "en-US"),
    Errores = Table.SelectRowsWithErrors(Tipos),
    Resultado = if Table.RowCount(Errores) > 0 then error "Valores incompatibles con el esquema: Remod" else Tipos
in
    Resultado
