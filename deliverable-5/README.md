# ParkSpace UMBC — Deliverable 5

ParkSpace demonstrates campus parking availability with fictional lots and counts. The administrator form records a count in `availability_updates`, the report reads that row, and the public page shows the latest valid count.

## Run the demo

From this folder, run `python3 app.py` and open http://localhost:8080. Set `DEMO_ADMIN_PASSWORD` using your shell's secret entry mechanism before launching to enable administration. The sign-in username is `demo`. Do not commit the password. The local SQLite database is initialized automatically. The public pages also work when administration is disabled.

To run the container:

```sh
docker build -t parkspace:local .
docker volume create parkspace-data
docker run --rm -p 8080:8080 -e DEMO_ADMIN_PASSWORD -v parkspace-data:/data parkspace:local
```

Database writes persist locally in the named volume. For Render, use a **new, empty PostgreSQL demo database** and set `DATABASE_URL`. The app initializes its own schema using the six-table D3 logical model. Compare the exact schema and migrations before pointing it at an existing D3 database.

## GitHub → Docker Hub → Render

1. From the distribution ZIP, copy `deliverable-5/` and `.github/workflows/parkspace-image.yml` into the root of the team's Deliverable 4 repository. Keep the existing files.
2. In repository settings set Actions variable `DOCKERHUB_USERNAME` and Actions secret `DOCKERHUB_TOKEN`. Use a Docker Hub token with write permission for the account that owns the target image repository. Create the `parkspace` Docker Hub repository and select the image visibility your demo requires.
3. Run **Build and publish ParkSpace**. Confirm a successful push and copy the immutable `sha-<commit>` tag from the run. If the registry returns 401, check username, token scope, and image ownership.
4. Deploy a new Render Web Service from the published image. Use `docker.io/<dockerhub-user>/parkspace:sha-<commit>`, set `DATABASE_URL` and `DEMO_ADMIN_PASSWORD`, then set health check path to `/health`. Render supplies `PORT`. For a private image, configure Render's registry credentials.
5. Verify the Render URL and run the demo below. Replace placeholders in the written report and slides with the actual Docker Hub tags URL, pull command, and Render URL before submitting.

Image tags template: https://hub.docker.com/r/<dockerhub-user>/parkspace/tags  
Pull template: `docker pull <dockerhub-user>/parkspace:sha-<commit>`

## Stakeholder demo

Open Availability and filter to Commuter and Available. Open Lot A details. Sign in as the demo administrator and try 101 spaces on Lot A, which has a capacity of 100. Save 24 spaces, verify the report, then refresh Availability and confirm the new count. On Manage lots, choose Lot A, enter hours, set a closure, and check both the public details and the report's change history. Use Render's HTTPS URL for the class demo.

## Verification

Local HTTP smoke checks passed using SQLite. The checks covered filtering, details, admin authentication, form-token rejection, range validation, report, audit logging, and persistence across an application restart. Docker, PostgreSQL, and Render deployment checks require their corresponding environments.
