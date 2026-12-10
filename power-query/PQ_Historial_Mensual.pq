let
    Base = PQ_Historial,
    Meses = List.Transform({1..12}, each "2025-" & Text.PadStart(Text.From(_),2,"0")),
    Periodos = Table.AddColumn(Base,"Periodo", each let r = _ in List.Transform(Meses, (m) => [MES = Date.FromText(m & "-01", [Format="yyyy-MM-dd", Culture="en-US"]), HABER = Record.Field(r,"HAB_" & m), PRODUCTOS = Record.Field(r,"PROD_" & m)])),
    Seleccion = Table.SelectColumns(Periodos,{"CLIENTE_ID","Periodo"}),
    Filas = Table.ExpandListColumn(Seleccion,"Periodo"),
    Expandido = Table.ExpandRecordColumn(Filas,"Periodo",{"MES","HABER","PRODUCTOS"}),
    Tipos = Table.TransformColumnTypes(Expandido,{{"MES",type date},{"HABER",type number},{"PRODUCTOS",Int64.Type}})
in
    Tipos
