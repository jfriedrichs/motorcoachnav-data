# MotorcoachNav low clearance and weight limit data

Built 2026-11-23T10:49:21Z by the MotorcoachNav weekly data job. The MotorcoachNav app downloads
`clearances.json` (low clearances) and `weights.json` (closed and weight-limited bridges, weight-limited
roads) from here, or the same split by state in `states/` (`clearances-MN.json`, `weights-MN.json`, with
sizes in `states/index.json`), each holding everything in the state or within 2 km of it.

- 9610 inventory clearances, 22007 OpenStreetMap clearances
- Outlines: 3039 reused from last week, 0 looked up (0 found, 0 double-deck), 0 failed, 0 left for the app
- Map tiles: 105, 1 failed after splitting, 89 not asked for (servers down or out of time), 21616 clearances carried over
- Weight limits: 30842 closed or load-posted inventory bridges (5833 with outlines; 16280 reused, 320 looked up, 101 found, 40 failed, 14202 left for next week), 39671 OpenStreetMap limits
- Overpass: 148 requests, 72 retries
- Took 253.7 min

Sources: the Federal Highway Administration's National Bridge Inventory, published by USDOT in the National
Transportation Atlas Database, and OpenStreetMap. OpenStreetMap data © OpenStreetMap contributors, available
under the Open Database License (https://opendatacommons.org/licenses/odbl/); this file is a derived
database under the same license. No data here is guaranteed: always follow posted clearances and weight limits.