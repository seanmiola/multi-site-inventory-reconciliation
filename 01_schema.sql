-- Master Location Lookup Table (Standardized Depot Codes)
CREATE TABLE DepotMaster (
    DepotCode VARCHAR(15) PRIMARY KEY,
    DepotName VARCHAR(50),
    Region VARCHAR(20),
    StateCode VARCHAR(2)
);

-- Raw ERP System Inventory Snapshot (Contains messy/unstandardized location labels)
CREATE TABLE ERP_InventorySnapshot (
    SnapshotID INT PRIMARY KEY,
    RawLocationLabel VARCHAR(50),
    AssetSKU VARCHAR(20),
    SystemQty INT,
    SnapshotDate DATE
);

-- Raw Depot Physical Scan Log (Contains duplicate scans and formatting inconsistencies)
CREATE TABLE Depot_PhysicalScans (
    ScanID VARCHAR(20) PRIMARY KEY,
    RawDepotName VARCHAR(50),
    AssetSKU VARCHAR(20),
    ScannedQty INT,
    ScanTimestamp DATETIME
);
