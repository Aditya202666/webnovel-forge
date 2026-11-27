# forge-spec — place (settlement → scene location → map — v1 trio)

## Purpose
Places at every scale: the settlement, the scene location, and the
map row that holds them. Chains after world-setting (node 1 of the
place DAG is the world frame).

## Derivation chain (one wave per message; options + marked rec)

1. **World-setting** (node 1 — load world-setting.md; the place
   must sit inside the frame's pressure/geography/economy).
2. **Settlement** (v1 city-planner's chain):
   - scope + detail level (always first)
   - identity (name, one-line character)
   - map position + neighbors (all 8 directions)
   - friends & enemies
   - defenses & military
   - population & districts
   - forces inside (who's actually running things)
   - economy & business (ITERATIVE — keep going until the author
     says enough)
   - owners & management
   - story seat (optional but recommended — where the story lives
     here)
   - catch-all (always last)
3. **Scene location** (v1 location-forge, depth gates FIRST):
   - depth tier (low/medium/full) before any wave
   - where/what · the ANCHOR (the one-thing-remembered pin) ·
     layout & exits · contents (props with states) · rhythm (empty
     vs packed; who works it) · sensory render block (the drawable
     spec) · rules of the space
4. **Map row** (v1 map-forge): the world/city map cell for the
   place — grid cell, routes, unexplored edges; city maps get
   district grid + key locations + getting-around.

## Required fields (lock shape)
Settlement: identity · map position/neighbors · population ·
districts · economy · management · defenses. Location: where/what ·
anchor · layout & exits · contents · rhythm · sensory block · rules.
Map: grid cell + routes row. `index/` rows for settlement and
location.

## Gates
- Depth tier decided before wave 1 (never silent).
- index rows · canon-pending → audit LOCKED.
- A sub-entity needing depth (org, creature, item, powered
  structure in the place) delegates before the place locks.

## Delegation map
- factions/orgs in the settlement → org spec · notable residents →
  character spec · powered structures → system spec · monsters/
  flora → creature spec + library.

## Depth tiers (per scale)
- location: low = where/what + anchor (a room that exists) · medium
  = + layout/exits/contents · full = + rhythm/sensory/rules.
- settlement: low = identity + position + population · medium =
  + districts/economy/defenses · full = A-to-Z (v1's wave 1–11).

## Lock output
`bible/locations/<settlement|place>.md` + `maps/` rows; the
snapshot's location/position rows cite them.