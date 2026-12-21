INSERT INTO DepotMaster VALUES
('ORL-01', 'Orlando Central Hub', 'Southeast', 'FL'),
('TPA-02', 'Tampa Bay Depot', 'Southeast', 'FL'),
('ATL-03', 'Atlanta Metro Terminal', 'Southeast', 'GA'),
('DAL-04', 'Dallas Distribution Center', 'Southwest', 'TX');

-- ERP Snapshot with inconsistent naming, trailing spaces, and legacy names
INSERT INTO ERP_InventorySnapshot VALUES
(101, 'ORL-01', 'RACK-STD-48', 1250, '2026-12-18'),
(102, 'Orlando Hub ', 'RACK-COLL-40', 840, '2026-12-18'),
(103, 'tpa-02', 'RACK-STD-48', 960, '2026-12-18'),
(104, 'Tampa Depot', 'RACK-COLL-40', 510, '2026-12-18'),
(105, 'ATL-03', 'RACK-STD-48', 1500, '2026-12-18'),
(106, 'Atlanta Terminal', 'RACK-COLL-40', 720, '2026-12-18'),
(107, 'DAL-04', 'RACK-STD-48', 1100, '2026-12-18'),
(108, 'Dallas DC', 'RACK-COLL-40', 600, '2026-12-18');

-- Physical Scans with duplicate entries and varied naming conventions
INSERT INTO Depot_PhysicalScans VALUES
('SCN-5001', 'Orlando Central Hub', 'RACK-STD-48', 1250, '2026-12-18 16:30:00'),
('SCN-5002', 'ORL-01', 'RACK-COLL-40', 795, '2026-12-18 16:45:00'), -- Shrinkage variance (-45)
('SCN-5003', 'ORL-01', 'RACK-COLL-40', 795, '2026-12-18 16:46:00'), -- Duplicate scan 1 min later
('SCN-5004', 'TPA-02', 'RACK-STD-48', 960, '2026-12-18 17:00:00'),
('SCN-5005', 'Tampa Bay Depot', 'RACK-COLL-40', 510, '2026-12-18 17:10:00'),
('SCN-5006', 'atl-03', 'RACK-STD-48', 1420, '2026-12-18 17:20:00'), -- Shrinkage variance (-80)
('SCN-5007', 'Atlanta Metro Terminal', 'RACK-COLL-40', 720, '2026-12-18 17:25:00'),
('SCN-5008', 'Dallas Distribution Center', 'RACK-STD-48', 1135, '2026-12-18 18:00:00'), -- Overage (+35)
('SCN-5009', 'DAL-04', 'RACK-COLL-40', 600, '2026-12-18 18:05:00');
