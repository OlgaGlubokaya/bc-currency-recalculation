# Currency Recalculation

## Overview
Currency Recalculation is a Business Central extension that automates updating exchange rates and recalculating amounts in documents such as invoices and orders. It is implemented in AL and includes objects like codeunits, reports, and table extensions to handle the business logic of currency conversion.

## Prerequisites
- Docker Desktop installed and running
- Visual Studio Code with AL Language extension
- Access to a Business Central OnPrem or Sandbox environment
- Developer credentials with permission to publish extensions

## For Reviewers

To review this project:

1. Clone this repository from GitHub.
2. Create your own Business Central container using Docker (Sandbox or OnPrem).
3. Open the project in Visual Studio Code with the AL Language extension.
4. Configure `launch.json` to connect to your container.
5. Publish the extension (F5) to your container.
6. Open Business Central in your browser and navigate to the **Currency Recalculation** page or report.
7. Run the recalculation process to verify functionality.

Note: You do not need my container. Each reviewer should create their own container locally and then deploy this extension into it.

## Getting Started with Docker

1. **Install Docker**  
   Download and install Docker Desktop from [Docker official site](https://docs.docker.com/get-docker/).

2. **Pull Business Central Image**  
   For Sandbox:  
   ```bash
   docker pull mcr.microsoft.com/businesscentral/sandbox:latest

   For OnPrem:
   ```bash 
   docker pull mcr.microsoft.com/businesscentral/onprem:latest

3. **Run Container**  
   Create and start a container with a custom name (replace `bc-currency` with your preferred container name):  
   ```bash
   docker run -e accept_eula=Y -e accept_outdated=Y -m 4G \
     --name BCSandbox \
     -p 7049:7049 -p 8080:8080 \
     mcr.microsoft.com/businesscentral/sandbox:latest

## Access Business Central

1. **Check container status**  
   ```bash
   docker ps
2. **Open in browser**
    ```bash
    http://localhost:8080
3. **Credentials**    
    - User: `admin`
    - Password: view with 
    ```bash 
    docker logs <your-container-name>
    
## Connecting AL Project

1. Open Visual Studio Code and run AL: Go! to initialize the project.
2. Configure launch.json to connect to your container:
{
  "type": "al",
  "request": "launch",
  "name": "BC Container",
  "server": "http://localhost",
  "port": 7049,
  "serverInstance": "BC",
  "authentication": "UserPassword",
  "schemaUpdateMode": "Synchronize"
}
3. Publish the extension with F5.
4. The Currency Recalculation objects will be deployed to the container.

## Project Structure

```text
📦 Currency-Recalculation
├─ 📂 src
|  ├─ 📄 app.json                      # Extension metadata and configuration
│  ├─ 📄 RecalculateCurrency.al        # Core codeunit for currency recalculation logic
│  ├─ 📄 SalesLineExt.al               # Sales Line table extension (currency fields)
│  ├─ 📄 SalesOrderExt.al              # Sales Order page extension
|  ├─ 📄 SalesOrderSubformExt.al       # Sales Order Subform UI extension
│  └─ 📄 README.md                     # Project documentation

## Features
- Automatic retrieval of exchange rates;
- Recalculation of amounts in invoices and orders;
- Temporary tables for safe calculations;
- Reports with DataItems and triggers (OnAction)

## Usage
- Start the Business Central container.
- Publish the AL extension.
- Open the Currency Recalculation page or report in Business Central.
- Run recalculation to update amounts based on the latest exchange rates.

## Maintenance
- Stop container:
   ```bash 
   docker stop bc-currency
- Start container again:
    ```bash 
   docker start bc-currency

- Remove container:
    ```bash
   docker rm bc-currency

## Notes
- Container name can be customized; check Docker Desktop under Name column or run docker ps.
- Use ID range 50000+ for custom AL objects.
- Make sure your Docker Desktop has enough memory allocated (recommended 4 GB or more).