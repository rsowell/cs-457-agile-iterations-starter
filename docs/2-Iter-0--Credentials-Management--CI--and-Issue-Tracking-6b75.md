# Iteration 0 — Team setup

Decide who will coordinate deployment and who will manage your issue board. Make sure every teammate can clone the repository, run the app, and open a pull request.

## Credentials

Copy `.env.example` to `.env.local` and fill in only the values you need locally. Restart the app after changing the file. Git ignores `.env.local`; share secrets privately with teammates who need them.

| Variable | Purpose |
| --- | --- |
| `GEOCODIO_API_KEY` | Live U.S. representative lookup. Get a key from [Geocodio](https://www.geocod.io/). |
| `GITHUB_CLIENT_ID`, `GITHUB_CLIENT_SECRET` | GitHub OAuth login. |
| `GOOGLE_CLIENT_ID`, `GOOGLE_CLIENT_SECRET` | Optional Google OAuth login. |
| `NEWS_API_KEY` or `CONGRESS_GOV_API_KEY` | Add the relevant key when implementing your Iteration 2 feature. |

The national and state maps use data in the starter. Developer Login is available locally. Register one real OAuth provider for your deployed app so the team and instructor can exercise signed-in features. Use a team-controlled key and a public location such as `37383` for manual testing. Use stubbed API responses in automated tests so CI can run without keys or network calls to the providers.

## Deploy to Render

Because your instructor owns the private repository, coordinate with them to authorize Render's GitHub integration for that repository. A GitHub collaborator invitation grants access to the code. Any access to a team's Render dashboard is managed separately.

1. In Render, create a **PostgreSQL** database and a **Web Service** linked to your team's GitHub repository. Put both in the same region. Connect the `main` branch.
2. Configure the web service.

   | Setting | Value |
   | --- | --- |
   | Language | Ruby |
   | Root Directory | Leave blank |
   | Build Command | `bin/render-build.sh` |
   | Start Command | `bin/rails server -b 0.0.0.0` |
   | Health Check Path | `/up` |
   | Auto-Deploy | After CI Checks Pass |

3. Add the following under the web service's **Environment** settings.

   | Variable | Value |
   | --- | --- |
   | `RAILS_ENV` | `production` |
   | `BUNDLE_WITHOUT` | `development:test` |
   | `NODE_VERSION` | `24.22.3` |
   | `DATABASE_URL` | The Postgres database's **Internal Database URL** |
   | `SECRET_KEY_BASE` | Use Render's generated value or generate one locally with `bin/rails secret`. Keep it stable across deploys. |
   | `RAILS_LOG_TO_STDOUT` | `1` |
   | `WEB_CONCURRENCY` | `0` to run Puma in single-process mode |
   | Integration keys | Add Geocodio and your chosen OAuth provider's values here. |

4. Deploy and check the build logs. The build installs locked dependencies, compiles assets, and runs `db:prepare` to initialize or migrate PostgreSQL. Push changes via GitHub pull requests. Keep migrations compatible with the app version that is serving requests during deployment.
5. Visit the `https://YOUR-SERVICE.onrender.com` URL. Check the homepage, state map, and representative search. Free web services can take a minute to wake up. 

### Configure production login

For GitHub, create an **OAuth App** under your account's **Settings → Developer settings → OAuth Apps**. Use the Render URL for the homepage and `https://YOUR-SERVICE.onrender.com/auth/github/callback` for the authorization callback. Add the client ID and secret to the Web Service environment settings and redeploy. For local GitHub OAuth testing, register a separate OAuth App with callback `http://localhost:3000/auth/github/callback`.

If you choose Google instead, create a Web application OAuth client and register `https://YOUR-SERVICE.onrender.com/auth/google_oauth2/callback` as the authorized redirect URI. Add your testers to the consent screen if the app is in testing mode. Add the Google client ID and secret to Render and redeploy. Test login on the deployed site.

- [Render's Rails deployment guide](https://render.com/docs/deploy-rails-8)
- [Render free-tier limits](https://render.com/docs/free)
- [Create a GitHub OAuth App](https://docs.github.com/en/apps/oauth-apps/building-oauth-apps/creating-an-oauth-app)

## Continuous integration

The **Tests** workflow in `.github/workflows/specs.yml` runs on pull requests to `main`, pushes to `main`, and manual runs from the **Actions** tab. It prepares SQLite and the assets, then runs RSpec, Cucumber, and the axe accessibility profile. Open a run to view failures and download the coverage report or browser artifacts. Keep real credentials out of the workflow.

Open a small PR to verify that checks run for your team. Add the workflow badge to your README when you update it for Iteration 1:

```markdown
[![Tests](https://github.com/OWNER/REPO/actions/workflows/specs.yml/badge.svg)](https://github.com/OWNER/REPO/actions/workflows/specs.yml)
```

## Track work with GitHub Issues and Projects

Create an issue for each story, assign it, and link its pull request. Use a private GitHub Project board for **Backlog**, **Ready**, **In Progress**, **In Review**, and **Done**. Link the team repository to that project and give your teammates and instructor access to the project separately. Ask the repository owner to link the board if you lack permission.

## Deliverables

Iteration 0 has no standalone submission. Before starting Iteration 1, confirm your entire team can run the app and use the repository, the workflow runs, and the team has a working Render URL.
