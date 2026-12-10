let
    pRutaDatos = "C:\RUTA\banking-portfolio-analytics\datos",
    PQ_Historial = let
    Origen = Csv.Document(File.Contents(pRutaDatos & "\historial.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Encabezados = Table.PromoteHeaders(Origen, [PromoteAllScalars=true]),
    Esquema = if Table.ColumnNames(Encabezados) <> {"CLIENTE_ID", "HAB_2025-01", "HAB_2025-02", "HAB_2025-03", "HAB_2025-04", "HAB_2025-05", "HAB_2025-06", "HAB_2025-07", "HAB_2025-08", "HAB_2025-09", "HAB_2025-10", "HAB_2025-11", "HAB_2025-12", "PROD_2025-01", "PROD_2025-02", "PROD_2025-03", "PROD_2025-04", "PROD_2025-05", "PROD_2025-06", "PROD_2025-07", "PROD_2025-08", "PROD_2025-09", "PROD_2025-10", "PROD_2025-11", "PROD_2025-12"} then error "Esquema CSV incorrecto: Historial" else Encabezados,
    Limpieza = Table.TransformColumns(Esquema, List.Transform({"CLIENTE_ID"}, (c) => {c, each if _ = null then null else let t = Text.Trim(Text.Clean(_)) in if t = "" then null else t, type nullable text})),
    Vacios = Table.ReplaceValue(Limpieza, "", null, Replacer.ReplaceValue, Table.ColumnNames(Limpieza)),
    Tipos = Table.TransformColumnTypes(Vacios, {{"CLIENTE_ID", type text}, {"HAB_2025-01", type number}, {"HAB_2025-02", type number}, {"HAB_2025-03", type number}, {"HAB_2025-04", type number}, {"HAB_2025-05", type number}, {"HAB_2025-06", type number}, {"HAB_2025-07", type number}, {"HAB_2025-08", type number}, {"HAB_2025-09", type number}, {"HAB_2025-10", type number}, {"HAB_2025-11", type number}, {"HAB_2025-12", type number}, {"PROD_2025-01", type number}, {"PROD_2025-02", type number}, {"PROD_2025-03", type number}, {"PROD_2025-04", type number}, {"PROD_2025-05", type number}, {"PROD_2025-06", type number}, {"PROD_2025-07", type number}, {"PROD_2025-08", type number}, {"PROD_2025-09", type number}, {"PROD_2025-10", type number}, {"PROD_2025-11", type number}, {"PROD_2025-12", type number}}, "en-US"),
    Errores = Table.SelectRowsWithErrors(Tipos),
    Resultado = if Table.RowCount(Errores) > 0 then error "Valores incompatibles con el esquema: Historial" else Tipos
in
    Resultado,
    Salida = let
    Base = PQ_Historial,
    Meses = List.Transform({1..12}, each "2025-" & Text.PadStart(Text.From(_),2,"0")),
    Periodos = Table.AddColumn(Base,"Periodo", each let r = _ in List.Transform(Meses, (m) => [MES = Date.FromText(m & "-01", [Format="yyyy-MM-dd", Culture="en-US"]), HABER = Record.Field(r,"HAB_" & m), PRODUCTOS = Record.Field(r,"PROD_" & m)])),
    Seleccion = Table.SelectColumns(Periodos,{"CLIENTE_ID","Periodo"}),
    Filas = Table.ExpandListColumn(Seleccion,"Periodo"),
    Expandido = Table.ExpandRecordColumn(Filas,"Periodo",{"MES","HABER","PRODUCTOS"}),
    Tipos = Table.TransformColumnTypes(Expandido,{{"MES",type date},{"HABER",type number},{"PRODUCTOS",Int64.Type}})
in
    Tipos
in
    Salida
