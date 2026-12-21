-- Multi-Site Inventory Reconciliation & Master Data Normalization Pipeline
WITH CleanedERP AS (
    SELECT 
        CASE 
            WHEN UPPER(TRIM(RawLocationLabel)) LIKE '%ORL%' THEN 'ORL-01'
            WHEN UPPER(TRIM(RawLocationLabel)) LIKE '%TPA%' OR UPPER(TRIM(RawLocationLabel)) LIKE '%TAMPA%' THEN 'TPA-02'
            WHEN UPPER(TRIM(RawLocationLabel)) LIKE '%ATL%' THEN 'ATL-03'
            WHEN UPPER(TRIM(RawLocationLabel)) LIKE '%DAL%' THEN 'DAL-04'
            ELSE 'UNKNOWN'
        END AS NormalizedDepotCode,
        AssetSKU,
        SystemQty
    FROM ERP_InventorySnapshot
),
DeduplicatedScans AS (
    SELECT 
        CASE 
            WHEN UPPER(TRIM(RawDepotName)) LIKE '%ORL%' THEN 'ORL-01'
            WHEN UPPER(TRIM(RawDepotName)) LIKE '%TPA%' OR UPPER(TRIM(RawDepotName)) LIKE '%TAMPA%' THEN 'TPA-02'
            WHEN UPPER(TRIM(RawDepotName)) LIKE '%ATL%' THEN 'ATL-03'
            WHEN UPPER(TRIM(RawDepotName)) LIKE '%DAL%' THEN 'DAL-04'
            ELSE 'UNKNOWN'
        END AS NormalizedDepotCode,
        AssetSKU,
        ScannedQty,
        ROW_NUMBER() OVER (
            PARTITION BY 
                CASE 
                    WHEN UPPER(TRIM(RawDepotName)) LIKE '%ORL%' THEN 'ORL-01'
                    WHEN UPPER(TRIM(RawDepotName)) LIKE '%TPA%' OR UPPER(TRIM(RawDepotName)) LIKE '%TAMPA%' THEN 'TPA-02'
                    WHEN UPPER(TRIM(RawDepotName)) LIKE '%ATL%' THEN 'ATL-03'
                    WHEN UPPER(TRIM(RawDepotName)) LIKE '%DAL%' THEN 'DAL-04'
                    ELSE 'UNKNOWN'
                END, AssetSKU 
            ORDER BY ScanTimestamp DESC
        ) AS RowNum
    FROM Depot_PhysicalScans
)
SELECT 
    m.DepotCode,
    m.DepotName,
    m.Region,
    e.AssetSKU,
    e.SystemQty AS ERP_BookQty,
    s.ScannedQty AS Physical_ScanQty,
    (s.ScannedQty - e.SystemQty) AS UnitVariance,
    CASE 
        WHEN (s.ScannedQty - e.SystemQty) = 0 THEN 'BALANCED'
        WHEN (s.ScannedQty - e.SystemQty) < 0 THEN 'SHORTAGE - AUDIT REQUIRED'
        ELSE 'OVERAGE - UNRECORDED RECEIPT'
    END AS ReconciliationStatus
FROM CleanedERP e
JOIN DepotMaster m ON e.NormalizedDepotCode = m.DepotCode
LEFT JOIN DeduplicatedScans s 
    ON e.NormalizedDepotCode = s.NormalizedDepotCode 
    AND e.AssetSKU = s.AssetSKU 
    AND s.RowNum = 1
ORDER BY ABS(s.ScannedQty - e.SystemQty) DESC, m.DepotCode;
