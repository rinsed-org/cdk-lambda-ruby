export HOME=$(mktemp -d)

export MAKEFLAGS=-j$(nproc)

export BUNDLE_USER_CACHE=$BUNDLING_CACHE_DIR/bundler
export BUNDLE_CLEAN=true
export BUNDLE_DEPLOYMENT=true
export BUNDLE_GLOBAL_GEM_CACHE=true
export BUNDLE_PATH=vendor/bundle
export BUNDLE_RETRY=3

if test -f Gemfile; then
  echo "Gemfile detected. Running bundle install."
  exec bundle install
else
  echo "No Gemfile deteteced. Removing and vendor/bundle directory."
  exec rm -rf vendor/bundle
fi
