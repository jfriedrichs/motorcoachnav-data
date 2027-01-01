# MotorcoachNav low clearance and weight limit data

Built 2026-12-27T19:37:15Z by the MotorcoachNav weekly data job. The MotorcoachNav app downloads
`clearances.json` (low clearances) and `weights.json` (closed and weight-limited bridges, weight-limited
roads) from here, or the same split by state in `states/` (`clearances-MN.json`, `weights-MN.json`, with
sizes in `states/index.json`), each holding everything in the state or within 2 km of it.

- 9601 inventory clearances, 21341 OpenStreetMap clearances
- Outlines: 3039 reused from last week, 0 looked up (0 found, 0 double-deck), 0 failed, 0 left for the app
- Map tiles: 79, 10 failed after splitting, 17 not asked for (servers down or out of time), 650 clearances carried over
- Weight limits: 30802 closed or load-posted inventory bridges (13162 with outlines; 12600 reused, 1440 looked up, 553 found, 180 failed, 14340 left for next week), 39929 OpenStreetMap limits
- Not looked for on the map yet: 0 closed or posted bridges, 0 of them over water and in the files by their point, 0 in no file
- Overpass: 524 requests, 235 retries
- Copies of the map used: made 2026-12-21 05:28 to 2026-12-27 20:25 UTC
- Map tags not read: heights 11 (2' ×3, 44'8" ×2, 0'3" ×1, 1'3" ×1, 10 st ×1, 13'12" ×1, 13'13" ×1, 7" ×1); weights 16 (14'2" ×2, * ×1, 0 ×1, 0/15 st ×1, 12'8" ×1, 13'10'' ×1, 14'11" ×1, 14'6" ×1)
- Took 303.7 min

Sources: the Federal Highway Administration's National Bridge Inventory, published by USDOT in the National
Transportation Atlas Database, and OpenStreetMap. OpenStreetMap data © OpenStreetMap contributors, available
under the Open Database License (https://opendatacommons.org/licenses/odbl/); this file is a derived
database under the same license. No data here is guaranteed: always follow posted clearances and weight limits.