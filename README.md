# Matomo

Zelfgehoste webtraffic-analytics (Matomo) met MariaDB, draait als Docker-stack op een Raspberry Pi, piserver.

## Architectuur

```
Pi (LAN)
├── matomo     (officiële matomo-image, :3012)
└── matomo-db  (MariaDB 10.11, alleen intern bereikbaar)
```

Poort 3012 wordt lokaal gepubliceerd; ontsluiting naar buiten (bijv. `matomo.gewoonzin.nl`) gaat via nginx-proxy-manager op dezelfde Pi.

## Vereisten

- Docker + Docker Compose

## Installatie

### 1. Repository klonen

```bash
git clone git@github.com:TurboMcK/matomo.git
cd matomo
```

### 2. Database-credentials instellen

Kopieer het voorbeeldbestand en vul je eigen waarden in:

```bash
cp .env.example .env
```

Bewerk `.env`:

```env
MYSQL_ROOT_PASSWORD=kies-een-sterk-wachtwoord
MYSQL_DATABASE=matomo
MYSQL_USER=matomo
MYSQL_PASSWORD=kies-een-sterk-wachtwoord
```

Het `.env` bestand wordt nooit meegenomen in git.

### 3. Starten

```bash
bash build.sh
```

Dit doet: `git pull` → `docker compose pull` → `docker compose up -d`.

De service draait daarna op poort 3012. Open `http://<pi-ip>:3012` (of via de reverse proxy) om de Matomo-installatiewizard te doorlopen.

### 4. Reverse proxy (optioneel)

Voeg in nginx-proxy-manager een proxy host toe die naar `http://<pi-ip>:3012` wijst.

## Bijwerken

```bash
bash build.sh
```

## Data-persistentie

Database- en Matomo-bestanden staan op de Pi in:
- `$HOME/docker/matomo/db` (MariaDB-data)
- `$HOME/docker/matomo/html` (Matomo-installatie, config, plugins)

## Projectstructuur

```
matomo/
├── docker-compose.yml
├── .env.example
├── build.sh             # Deploy-script: pull + docker compose up
└── README.md
```
