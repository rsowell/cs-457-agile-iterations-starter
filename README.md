# ActionMap

ActionMap is the legacy Rails application for the CSCI 457 Agile Iterations final project. It maps U.S. states and counties, looks up congressional representatives through Geocodio, and lets users share events and news about representatives.

Start with the [project instructions](docs/README.md). Iteration 0 walks through local setup, team coordination, GitHub Actions, and Render deployment. The later iterations specify the features and deliverables.

| Environment | Toolchain |
| --- | --- |
| Local development and CI | Ruby 4.0.6, Rails 8.1.4.1, Node.js 24, SQLite |
| Render | Same Ruby, Rails, and Node.js versions, with PostgreSQL |

Quick start after installing Ruby and Node:

```bash
bin/setup
bin/dev
```

Open [ActionMap locally](http://localhost:3000). The map and Developer Login work locally without external credentials. Configure Geocodio to try live representative lookup.

By the end of Iteration 1, update this README with your team members, your deployed Render URL, and the test status badge for your team's repository.
