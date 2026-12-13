# Heap-capped `next start` (production server) for the 8GB Fedora box.
# `next start` has no build workers, so a 2GB heap cap is plenty and forces
# V8 to GC early instead of ballooning to 4GB+. Pinned + deprioritized like
# the other helpers. Extra args pass through, e.g. `istart -p 3000`.
# Lives in fish config (outside any git repo) — never touches the company repo.
function istart --description "Heap-capped ieltsbuddy production server"
    set -gx NODE_OPTIONS "--max-old-space-size=2048"
    set -gx UV_THREADPOOL_SIZE 4
    set -gx NEXT_TELEMETRY_DISABLED 1
    set -gx SENTRY_SILENT true
    set -gx SENTRY_DRY_RUN true
    nice -n 10 taskset -c 0-3 npm run start --prefix ~/Documents/Projects/ieltsbuddy -- $argv
end
