# Iteration 0 — Individual setup

## Get your team's code

Your instructor will create one private GitHub repository per team and invite you as a collaborator. Accept the invitation in GitHub or by email. Copy the HTTPS clone URL from the repository's **Code** menu.

```bash
git clone https://github.com/OWNER/agile-iterations-TEAM.git
cd agile-iterations-TEAM
```

Replace `OWNER` and `TEAM` with the values in your clone URL. If Git prompts for authentication, use the GitHub credential manager or authenticate with `gh auth login` and `gh auth setup-git` if you have the GitHub CLI. GitHub account passwords do not authenticate Git pushes over HTTPS.

## Install the toolchain

Use Ruby 4.0.6, as pinned in `.ruby-version`, and Node.js 24, as pinned in `.node-version`. With rbenv and nvm installed:

```bash
nvm install "$(cat .node-version)"
ruby -v
node -v
npm -v
bundle -v
```

If a native gem needs system dependencies, install the build tools and SQLite, PostgreSQL client, and libyaml headers. On Debian/Ubuntu, use `sudo apt install build-essential pkg-config libsqlite3-dev libpq-dev libyaml-dev`. On macOS, install Xcode Command Line Tools and use Homebrew for any missing libraries. Install a current Google Chrome for the Cucumber browser tests. Selenium Manager discovers Chrome and obtains a compatible driver.

```bash
bin/setup
bin/dev
```

`bin/setup` installs the locked Ruby and npm dependencies and runs `bin/rails db:prepare` to create and seed the local SQLite database. `bin/dev` runs Rails, the webpack JavaScript watcher, and the Sass/CSS watcher through Foreman. Open [http://localhost:3000](http://localhost:3000), confirm the national map loads, click a state, and try **Developer Login**. Press Ctrl+C to stop the processes.

Run these from the repository root to check your setup:

```bash
RAILS_ENV=test bin/rails db:prepare
RAILS_ENV=test SKIP_YARN_INSTALL=1 bin/rails assets:precompile
bundle exec rspec
bundle exec cucumber
bundle exec cucumber --profile a11y
```

Recompile the assets after changing JavaScript or CSS for a browser test. If you have Chromium in a nonstandard location, set `CHROME_BIN` to its executable path. Coverage is written to `coverage/index.html`. For targeted style checks use `bundle exec rubocop path/to/file.rb`, `bundle exec haml-lint path/to/view.html.haml`, and `npm run lint`.

## Work on a branch

Start from the latest `main` before each new task.

```bash
git switch main
git pull --ff-only
git switch -c short-description
# Make changes and run the relevant tests.
git status
git add path/to/changed-file
git commit -m "[fix] Describe the change"
git push -u origin short-description
```

Open a pull request against `main` in the team repository. Include `Closes #12` if the PR completes issue 12. Ask a teammate to review it and check the Actions results before merging. Pull the updated `main` before starting your next branch.

Continue to [Iteration 0 team setup](2-Iter-0--Credentials-Management--CI--and-Issue-Tracking-6b75.md).
