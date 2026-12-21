// Excel Power Query (M Script) for Standardizing & Deduplicating Depot Scan Exports
let
    Source = Excel.CurrentWorkbook(){[Name="RawDepotScans"]}[Content],
    TrimmedAndUpper = Table.TransformColumns(Source, {
        {"RawDepotName", each Text.Upper(Text.Trim(_)), type text},
        {"AssetSKU", each Text.Upper(Text.Trim(_)), type text}
    }),
    StandardizedDepotCode = Table.AddColumn(TrimmedAndUpper, "DepotCode", each 
        if Text.Contains([RawDepotName], "ORL") then "ORL-01"
        else if Text.Contains([RawDepotName], "TPA") or Text.Contains([RawDepotName], "TAMPA") then "TPA-02"
        else if Text.Contains([RawDepotName], "ATL") then "ATL-03"
        else if Text.Contains([RawDepotName], "DAL") then "DAL-04"
        else "UNMAPPED", type text),
    SortedByLatestScan = Table.Sort(StandardizedDepotCode, {{"ScanTimestamp", Order.Descending}}),
    DeduplicatedRows = Table.Distinct(SortedByLatestScan, {"DepotCode", "AssetSKU"})
in
    DeduplicatedRows
