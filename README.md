# MotorcoachNav low clearance and weight limit data

Built 2026-12-14T01:28:39Z by the MotorcoachNav weekly data job. The MotorcoachNav app downloads
`clearances.json` (low clearances) and `weights.json` (closed and weight-limited bridges, weight-limited
roads) from here, or the same split by state in `states/` (`clearances-MN.json`, `weights-MN.json`, with
sizes in `states/index.json`), each holding everything in the state or within 2 km of it.

- 9610 inventory clearances, 22078 OpenStreetMap clearances
- Outlines: 3039 reused from last week, 0 looked up (0 found, 0 double-deck), 0 failed, 0 left for the app
- Map tiles: 79, 0 failed after splitting, 0 not asked for (servers down or out of time), 0 clearances carried over
- Weight limits: 30842 closed or load-posted inventory bridges (11119 with outlines; 7660 reused, 3840 looked up, 2236 found, 220 failed, 19122 left for next week), 39876 OpenStreetMap limits
- Overpass: 491 requests, 175 retries
- Map tags not read: heights 22 (2' ×3, 13"1' ×2, 44'8" ×2, 8"6' ×2, 0'3" ×1, 1'3" ×1, 10 st ×1, 12'1' ×1); weights 30 (13700 kgs ×8, 19’1” ×3, 4tones ×3, 14'2" ×2, * ×1, 0 ×1, 0/15 st ×1, 12'8" ×1)
- Took 303.8 min

Sources: the Federal Highway Administration's National Bridge Inventory, published by USDOT in the National
Transportation Atlas Database, and OpenStreetMap. OpenStreetMap data © OpenStreetMap contributors, available
under the Open Database License (https://opendatacommons.org/licenses/odbl/); this file is a derived
database under the same license. No data here is guaranteed: always follow posted clearances and weight limits.