# first phase

## Goal Description
Set up and connect the three simulated components in `Building-management-system/simulation/`—**Eclipse Mosquitto** (MQTT broker), **Node-RED** (device/sensor simulation & automation flows), and **Home Assistant** (building dashboard & entity state)—so they run together via Docker Compose and can be verified communicating end-to-end over MQTT.

```mermaid
flowchart LR
    NR["Node-RED\n(Simulates sensors & listens for commands)\n:1880"]
    MQTT["Mosquitto\n(MQTT Broker)\n:1883"]
    HA["Home Assistant\n(Dashboard & MQTT Integration)\n:8123"]

    NR -- "Publish simulated temp\nbms/sim/room1/temperature" --> MQTT
    MQTT -- "Subscribe / MQTT Discovery\nhomeassistant/sensor/..." --> HA
    HA -- "Publish switch command\nbms/sim/room1/light/set" --> MQTT
    MQTT -- "Subscribe command\nbms/sim/room1/light/set" --> NR
```

## Prerequisites & Scaffolding Cleanup
1. **Docker runtime required**: Install Docker Desktop for Mac (or OrbStack / Colima + Docker CLI) before running `docker compose up`.
2. **Fix placeholder folders/files**:
   - Remove the accidental empty directory `docker-compose.yml/` and create `docker-compose.yml` as a file.
   - Rename `simulation/muquitto` → `simulation/mosquitto`.
   - Rename `simulation/homeassistant ` (trailing space) → `simulation/homeassistant`.

## Proposed Files
1. `docker-compose.yml` — Runs `mosquitto` (`1883`, `9001`), `nodered` (`1880`), and `homeassistant` (`8123`) on a shared `bms-net` bridge network.
2. `simulation/mosquitto/config/mosquitto.conf` — Enables MQTT listener on `1883`, WebSockets on `9001`, and `allow_anonymous true` for initial local testing.
3. `simulation/nodered/data/flows.json` — Starter flow that:
   - Publishes a simulated Room 1 temperature every 5s to `bms/sim/room1/temperature` and MQTT Discovery config to `homeassistant/sensor/bms_room1_temp/config`.
   - Subscribes to `bms/sim/room1/light/set` and echoes state to `bms/sim/room1/light/state` (with MQTT Discovery on `homeassistant/switch/bms_room1_light/config`).
4. `simulation/homeassistant/config/configuration.yaml` — Baseline `default_config:` so Home Assistant boots on `http://localhost:8123`.
5. `.gitignore` — Ignores runtime data/logs (`simulation/mosquitto/data/`, `simulation/mosquitto/log/`, `simulation/homeassistant/config/.storage/`, `*.db`, `*.log`).

## Verification Plan
1. Start the stack: `docker compose up -d` and check `docker compose ps`.
2. Verify Mosquitto receives Node-RED's simulated sensor & discovery messages:
   ```bash
   docker exec bms-mosquitto mosquitto_sub -h localhost -t 'bms/#' -t 'homeassistant/#' -v -C 3
   ```
3. Verify two-way command loop:
   ```bash
   docker exec bms-mosquitto mosquitto_pub -h localhost -t 'bms/sim/room1/light/set' -m 'ON'
   ```
4. In Home Assistant (`http://localhost:8123`), add the **MQTT** integration (`mosquitto`, port `1883`) and confirm the simulated temperature sensor and light switch appear and respond to toggles in Node-RED (`http://localhost:1880`).
