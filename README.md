# strapi-prod

Repository with a Strapi development environment using Docker Compose, making installation and setup easy.

This project automates the creation of a Strapi project using Docker Compose with a custom entrypoint.

## 🌐 Domain Configuration

To change the domain for Strapi, edit the `DOMAIN` variable in the `entrypoint.sh` file:

```bash
# Open entrypoint.sh and change this line:
DOMAIN="strapi.example.pt"
```

The domain is used to configure Vite's `allowedHosts` for the Strapi admin panel.

## 🚀 Quick Start

### Prerequisites
- Docker
- Docker Compose

### How to use

1. **Clone the repository**
   ```bash
   git clone https://github.com/dspacheco132/strapi-prod.git
   cd strapi-prod
   ```

2. **Start the container**
   ```bash
   docker compose up -d
   ```

3. **Wait for installation**
   - Strapi will be created automatically
   - Wait until you see "Strapi inicializado com sucesso!" in the logs

4. **Add custom data** (optional)
   ```bash
   ./add-data.sh
   ```
   This script copies data from the `api/` folder to Strapi.

5. **Access Strapi**
   - Open your browser at: http://localhost:1337
   - Strapi will be created automatically with the following configurations:
     - Project name: `strapi-prj`
     - Database: SQLite (default)
     - TypeScript: Yes
     - Example structure: No
     - Package manager: npm
     - Git: Not initialized

## 📁 Project Structure

```
strapi-prod/
├── docker-compose.yml    # Docker configuration
├── entrypoint.sh         # Automation script
├── add-data.sh          # Script to add data
├── README.md            # This file
├── api/                 # Custom data (optional)
└── sagewell-strapi-data/ # Strapi data (created automatically)
```

## 🔧 Automated Configuration

The `entrypoint.sh` completely automates the Strapi creation process:

1. **Installs `expect`** in the Alpine container
2. **Runs `npx create-strapi-app@latest`**
3. **Automatically answers** all questions:
   - ✅ Ok to proceed? → `y`
   - ✅ Project name → `sagewell-strapi`
   - ✅ Login/Sign up → Arrow down to select "Skip"
   - ✅ Default database → `Y` (SQLite)
   - ✅ Example structure → `N`
   - ✅ TypeScript → `Y`
   - ✅ Install with npm → `Y`
   - ✅ Initialize git → `N`
4. **Moves files** to the correct directory
5. **Installs dependencies** and starts the server

## 📊 Add Custom Data

After Strapi installation, you can add custom data:

```bash
# Run the data script
./add-data.sh
```

The `add-data.sh` script:
- Copies files from the `api/` folder to `sagewell-strapi-data/src/api/`
- Adds custom APIs and content to Strapi
- Should be executed after installation is complete

## 🐳 Docker Compose

The `docker-compose.yml` configures:
- **Image**: `node:18-alpine`
- **Port**: `1337:1337`
- **Volume**: `./sagewell-strapi-data:/srv/app`
- **Entrypoint**: Automated script

## 📝 Logs

To see logs in real time:
```bash
docker compose logs -f strapi
```

## 🛠️ Useful Commands

```bash
# Start the container
docker compose up -d

# Stop the container
docker compose down

# View logs
docker compose logs strapi

# Access the container
docker exec -it strapi-app /bin/sh

# Restart the container
docker compose restart

# Add custom data for WebSite Draft
./add-data.sh
```

## 🔄 Recreate the Project

If you want to recreate the Strapi project from scratch:
```bash
# Stop and remove the container
docker compose down

# Remove existing data
rm -rf sagewell-strapi-data

# Start again
docker compose up -d

# Add data for WebSite Draft (after installation)
./add-data.sh
```

## 📋 Automated Responses

The script automatically answers the following questions:

| Question | Answer |
|----------|--------|
| Ok to proceed? | `y` |
| Project name | `sagewell-strapi` |
| Login/Sign up | Arrow down → "Skip" |
| Default database | `Y` (SQLite) |
| Example structure | `N` |
| TypeScript | `Y` |
| Install with npm | `Y` |
| Initialize git | `N` |

## ⚡ Technologies

- **Strapi**: v5.21.0
- **Node.js**: 18-alpine
- **Docker**: Containerization
- **Expect**: Interaction automation
- **SQLite**: Default database
