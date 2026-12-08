# ParkSpace UMBC

ParkSpace is an IS 202 team project that helps UMBC drivers check campus
parking availability, filter lots by permit and status, and view lot details.
Administrators can update available-space counts and manage lot information.

## Use Cases

| ID | Use case |
| --- | --- |
| UC-01 | View parking availability |
| UC-02 | Filter parking lots by permit and status |
| UC-03 | View lot details, including hours, capacity, and closure notes |
| UC-04 | Update a lot's available-space count as an administrator |
| UC-05 | Manage lot information as an administrator |

## System Design

ParkSpace is designed as a browser-based application with a web server
and a PostgreSQL database. The web server handles parking searches and
administrator updates. PostgreSQL stores lot details, permit categories,
availability updates, and lot change history.

## Repository Contents

- [`docker-database-project/`](./docker-database-project/) contains the
  Deliverable 3 PostgreSQL setup, Docker Compose configuration, and SQL scripts.

## Run the Database Locally

With Docker running, open a terminal in the repository and run:

    cd docker-database-project
    docker compose up -d
    docker compose ps

## Project Board and Team

- [ParkSpace GitHub Project Board](https://github.com/users/glorye1/projects/3)
- Project manager and contact: Glory Erhabor
- Team members: Glory Erhabor, Chris, Jared, and Channah
- Course: IS 202 Systems Analysis Methods, Professor Shiva Sharma

## Deliverable 5 - Deployment

ParkSpace UMBC is deployed as a containerized web application on Render.

- Live application: https://parkspace-umbc.onrender.com/
- Docker Hub: https://hub.docker.com/r/glorye1/parkspace
- Deployment pipeline: GitHub Actions, Docker Hub and Render

### Pull the Docker Image

    docker pull glorye1/parkspace:latest

### Testing

The application was successfully tested for parking availability,
permit filtering, lot details, administrator authentication,
input validation, availability updates, reporting and lot management.