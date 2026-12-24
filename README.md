# GridPulse VPP — Autonomous Community Micro-Grid & Virtual Power Plant

**Independent full-stack engineering project** · A live, simulation-driven control room for a cleaner, more resilient community energy network.

GridPulse VPP brings distributed solar producers, batteries, essential services, and energy consumers into one virtual power plant. Its control room streams grid conditions live, models local energy trades, and enables interactive exploration of changing supply-and-demand scenarios.

> **This is a software simulation.** No physical grid connection, smart meter, or energy hardware is required to explore the project.

## Live Deployment

| Service | Link |
| --- | --- |
| Live Control Room Web App | [gridpulse-vpp.serverpod.space](https://gridpulse-vpp.serverpod.space) |
| Live Serverpod API Endpoint | [gridpulse-vpp.api.serverpod.space](https://gridpulse-vpp.api.serverpod.space) |

The control room is open-access. Visitors can explore the scenario simulator without creating an account or entering login credentials.

![GridPulse VPP Control Room](docs/dashboard-hero.png)
![Micro-Grid Nodes & Live P2P Trade Ledger](docs/dashboard-nodes.png)


## Project Overview

GridPulse models a neighborhood-scale virtual power plant. Solar prosumers supply energy to local consumers, batteries help balance changing conditions, and priority consumers such as clinics are considered during simulated peer-to-peer energy matching. The dashboard brings the resulting generation, load, battery reserve, grid frequency, tariff, avoided emissions, and recent trades together in one view.

The backend advances the simulated grid and stores its state in PostgreSQL. Flutter displays the current snapshot and receives ongoing updates through a Serverpod stream.

### UN Sustainable Development Goals

- **SDG 7 — Affordable & Clean Energy:** Demonstrates how shared solar, storage, and local energy coordination can make clean energy more visible and usable at the community level.
- **SDG 13 — Climate Action:** Shows simulated renewable-energy trades and their estimated avoided CO₂ impact, helping make climate benefits tangible.

## Interactive Grid Sandbox

1. Open the [Live Control Room](https://gridpulse-vpp.serverpod.space).
2. Select one of the four scenarios from the dashboard's sandbox controls.
3. Review the updated power balance, battery reserve, grid stability, tariff, and energy-trade activity as telemetry continues to stream.

Try all four:

| Scenario | What it simulates |
| --- | --- |
| **Normal Sunny Day** | Baseline solar generation, community demand, and tariff. |
| **Afternoon Solar Surge** | Higher solar output and a lower tariff; the battery hub can absorb surplus energy. |
| **Monsoon Cloud Cover** | Reduced solar output and slightly higher demand, putting more emphasis on stored energy. |
| **7 PM Peak Grid Stress** | Minimal solar availability, higher demand, and a peak tariff; critical consumers receive priority in simulated energy matching. |

Each selection is sent to the live Serverpod backend. The simulation requires **no physical hardware, installation, or login credentials**.

## System Architecture

```text
+----------------------+       HTTPS        +-----------------------------+
| User's browser       | -----------------> | Flutter Web Control Room    |
| Open-access URL      |                    | KPIs, power balance,        |
+----------------------+                    | scenarios, nodes, trade log |
                                            +--------------+--------------+
                                                           |
                                  RPC: getSnapshot /       | RPC: triggerScenario
                                  watchGrid stream         v
                                            +--------------+--------------+
                                            | Serverpod VPP Endpoint      |
                                            | Scenario simulator and      |
                                            | Serverpod Streams           |
                                            | Snapshot telemetry: 3 sec   |
                                            +--------------+--------------+
                                                           |
                                                Serverpod ORM
                                                           v
                                            +--------------+--------------+
                                            | PostgreSQL                  |
                                            | GridState, GridNode,        |
                                            | EnergyTrade                 |
                                            +-----------------------------+

       watchGrid() sends updated VppSnapshot data back to the Flutter
       Control Room on a three-second telemetry cadence.
```

Serverpod model definitions live in `.spy.yaml` files and describe the database-backed records:

- `gridpulse_vpp_server/lib/src/models/grid_state.spy.yaml`
- `gridpulse_vpp_server/lib/src/models/grid_node.spy.yaml`
- `gridpulse_vpp_server/lib/src/models/energy_trade.spy.yaml`
- `gridpulse_vpp_server/lib/src/models/vpp_snapshot.spy.yaml` (snapshot DTO)

## Tech Stack

- **Frontend:** Flutter Web
- **Backend:** Dart and Serverpod
- **Live updates:** Serverpod Streams (`watchGrid`, three-second cadence)
- **Persistence:** PostgreSQL through the Serverpod ORM
- **Simulation:** Solar generation, consumer demand, battery response, grid frequency, tariffs, energy trades, and estimated CO₂ savings

## Local Setup

### Prerequisites

- Dart SDK compatible with `^3.12.2`
- Flutter SDK compatible with `^3.44.4`
- Serverpod CLI `4.2.0`

### Run the project

From the repository root:

```powershell
dart pub get
```

Then start the Serverpod development stack from the server package. The runner manages the local development services:

```powershell
Set-Location gridpulse_vpp_server
serverpod start
```

The Serverpod runner starts the backend and its local development services. The Flutter companion app is configured in `gridpulse_vpp_server/pubspec.yaml`; Serverpod App Studio can open the project and show the app preview alongside the server logs.

## Deploy to Serverpod Cloud

Run these commands from the repository root. Install and authenticate the Cloud CLI once:

```powershell
dart install serverpod_cloud_cli
scloud auth login
```

For the **first deployment**, create or select the Cloud project and deploy:

```powershell
scloud launch
```

For **subsequent deployments** of a project already linked to this workspace:

```powershell
scloud deploy
```

The server package defines a `flutter_build` pre-deploy script that builds and stages the Flutter web app in `gridpulse_vpp_server/web/app`, which the Serverpod web server serves at `/`.

## Repository Layout

```text
gridpulse_vpp_client/       Generated Serverpod client
gridpulse_vpp_flutter/      Flutter Web control room
gridpulse_vpp_server/       Serverpod endpoints, simulation, and models
  lib/src/models/           .spy.yaml model definitions
  web/app/                  Staged Flutter web release bundle
```
