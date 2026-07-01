# SysMonitor

A containerized observability stack for monitoring system hardware metrics (CPU, memory, disk, and network) using **Prometheus**, **Grafana**, and **Node Exporter**.

## What This Project Does

SysMonitor collects host-level metrics via Node Exporter, stores time-series data in Prometheus, and visualizes them in Grafana. Prometheus scrapes metrics every 15 seconds and evaluates a sample alerting rule that fires when CPU usage exceeds 80%.

## Architecture

```
┌─────────────┐     scrape      ┌──────────────┐
│ Node        │ ◄────────────── │              │
│ Exporter    │                 │  Prometheus  │
│  :9100      │                 │    :9090     │
└─────────────┘                 │              │
                                │  (self-scrape)│
┌─────────────┐     query       └──────┬───────┘
│   Grafana   │ ◄──────────────────────┘
│   :3000     │
└─────────────┘
```

## Prerequisites

- [Docker](https://docs.docker.com/get-docker/)
- [Docker Compose](https://docs.docker.com/compose/install/) (included with Docker Desktop)

## Quick Start

1. Clone or download this repository and open a terminal in the project directory.

2. Start the stack using one of these options:

   **Windows (PowerShell):**
   ```powershell
   .\scripts\start.ps1
   ```

   **Linux / macOS:**
   ```bash
   chmod +x scripts/start.sh
   ./scripts/start.sh
   ```

   **Or directly with Docker Compose:**
   ```bash
   docker compose up -d
   ```

3. Verify all three containers are running:

   ```bash
   docker compose ps
   ```

4. Confirm Prometheus targets are healthy:

   - Open [http://localhost:9090/targets](http://localhost:9090/targets)
   - Both `prometheus` and `node-exporter` jobs should show **UP**.

## Accessing the UIs

| Service    | URL                          | Credentials   |
|------------|------------------------------|---------------|
| Grafana    | http://localhost:3000        | `admin` / `admin` |
| Prometheus | http://localhost:9090        | None          |
| Node Exporter metrics | http://localhost:9100/metrics | None |

On first Grafana login you may be prompted to change the password — you can skip or set a new one.

## Configure Grafana

### Step 1: Add Prometheus as a Data Source

Prometheus is **pre-provisioned** via `grafana/provisioning/datasources/prometheus.json` — it should already appear under **Connections → Data sources** after startup.

If you need to add it manually:

1. Log in to Grafana at [http://localhost:3000](http://localhost:3000).
2. Open the menu (☰) → **Connections** → **Data sources** → **Add data source**.
3. Select **Prometheus**.
4. Set the URL to `http://prometheus:9090` (Docker service name, not `localhost`).
5. Click **Save & test**.

### Step 2: Import the Node Exporter Dashboard

1. Open the menu (☰) → **Dashboards** → **New** → **Import**.
2. Enter dashboard ID **1860** (Node Exporter Full).
3. Click **Load**.
4. Select your Prometheus data source from the dropdown.
5. Click **Import**.

You should now see CPU, memory, disk, and network panels for your host.

## Alerting

Prometheus loads rules from `alerts.yml`. The included **HighCPUUsage** rule fires when average CPU utilization stays above 80% for 2 minutes.

View active alerts at [http://localhost:9090/alerts](http://localhost:9090/alerts).

> **Note:** This stack does not include Alertmanager, so alerts are visible in the Prometheus UI only. In production you would route them to Slack, PagerDuty, or email via Alertmanager.

## Stopping the Stack

**Windows:**
```powershell
.\scripts\stop.ps1
```

**Linux / macOS:**
```bash
./scripts/stop.sh
```

**Or:**
```bash
docker compose down
```

## Project Structure

```
.
├── docker-compose.yml              # Service definitions
├── prometheus.yml                  # Scrape and evaluation config
├── alerts.yml                      # CPU usage alerting rule
├── grafana/
│   └── provisioning/
│       └── datasources/
│           └── prometheus.json     # Auto-configures Grafana data source
├── scripts/
│   ├── start.ps1 / start.sh        # Start helper scripts
│   └── stop.ps1  / stop.sh         # Stop helper scripts
├── .gitignore
├── LICENSE
└── README.md
```

## Interview Talking Point

> I built SysMonitor, a containerized observability stack using Docker Compose to orchestrate Prometheus, Grafana, and Node Exporter. Node Exporter exposes host-level metrics (CPU, memory, disk, network), Prometheus scrapes and stores them as time-series data on a 15-second interval, and Grafana queries Prometheus to render live dashboards. I also configured PromQL-based alerting rules—for example, firing when CPU usage exceeds 80%—which demonstrates the full metrics pipeline from collection to visualization to threshold-based alerting. This project reflects practical DevOps skills in infrastructure-as-code, container networking, and the Prometheus ecosystem that underpin modern SRE and platform engineering practices.
