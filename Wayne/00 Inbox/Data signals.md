---
type: requirements-note
project: fuel app
status: draft
---
# Data signals - Fuel app

Put this note in: `02 Projects/Software/FUEL APP/Requirements/`
Feeds the predictive model: "as of now, what is the chance of finding fuel at this station?"

## Core idea
Phones near a station become the live queue sensor (like Waze for fuel queues). Everything else adds context to the prediction.

## 1. Queue detection from phone location

A phone counts as "in the queue" only when all of these are true:

| Signal | Rule |
|---|---|
| Queue corridor | Phone is on the mapped approach road to the station (a line drawn per station, not just a radius) |
| Speed | Crawling or stopped (under about 5 km/h) |
| Dwell time | Stays there for many minutes |
| Movement pattern | Stop-start crawl seen in accelerometer |
| Heading | Moving toward the pump |

Outputs:
- **Queue length** = distance of furthest queued phone from pump / about 6-7 m per car
- **Wait time** = cars ahead / cars finishing per hour
- **Confidence** = how many phones the estimate is based on (show this to the user)

Known limit: only app users are seen. Early on the count is a fraction of the real queue. Start in one area (Blantyre) to get density.

## 2. Supply side
- [ ] Tanker movements (Dar es Salaam to Malawi routes, border crossings, truck GPS if shared)
- [ ] MERA announcements (prices, rationing limits, import licences)
- [ ] Time since last delivery to each station, and delivery size
- [ ] Government and news statements

## 3. Station side
- [ ] Manager posts (stock, fuel type, pump open or closed)
- [ ] Sales volume or mobile-money volume as a proxy for fuel dispensed
- [ ] Delivery truck arrival (driver report or GPS detection)

## 4. Demand side
- [ ] Time of day, day of week
- [ ] Month-end and payday spikes, holidays, school terms
- [ ] Rain
- [ ] Spikes in app opens in an area (panic signal)
- [ ] Rumour spikes in WhatsApp and Facebook groups

## 5. Scarcity signals
- [ ] Black-market price
- [ ] Parallel exchange rate

## 6. Crowd reports (ground truth for training)
- [ ] "Did you get fuel?" button after each trip (most important)
- [ ] Rationing limit per car
- [ ] Queue photos (count cars with a model later)

## 7. Station congestion tools
- Live view of the queue outside, for the station
- Alerts when the road is getting blocked
- Later: suggested arrival windows for drivers (information only at first; slot systems can be gamed)

## Risks
- **Privacy:** location data needs consent, collect only what is needed, check Malawi data protection law
- **Fake data:** GPS spoofing, people parking in a queue to inflate counts. Use a trust score per user
- **Battery and data cost:** collect location only near stations, upload in batches
- **Cold start:** begin with simple rules, collect outcomes, move to a learned model once there is data
- **Hostile actors:** hoarders and illegal sellers benefit from invisibility
- **Panic:** showing "fuel here" can cause a rush to one station

## Decisions to log in the hub
| Date | Decision | Reason | Consequence |
|---|---|---|---|
| | Use phone location instead of satellite imagery | Free satellite cannot resolve cars and is not live | No satellite dependency |
