#!/usr/bin/env bash
set -euo pipefail

export RAILS_ENV=production
export BUNDLE_WITHOUT=development:test
export BUNDLE_FROZEN=true
bundle install
npm ci --include=dev
SKIP_YARN_INSTALL=1 bin/rails assets:precompile
bin/rails db:prepare
