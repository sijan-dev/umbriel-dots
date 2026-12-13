# Low-resource `next build` for the 8GB Fedora box (i5-8250U).
# Caps Node heap at 3GB, limits libuv threads, pins to 4 CPUs, deprioritizes
# vs the desktop. Extra args are passed through to `next build`.
# Lives in fish config (outside any git repo) — never touches the company repo.
function ibuild --description "Low-resource ieltsbuddy production build"
    set -gx NODE_OPTIONS "--max-old-space-size=3072"
    set -gx UV_THREADPOOL_SIZE 4
    set -gx NEXT_TELEMETRY_DISABLED 1
    set -gx SENTRY_SILENT true
    set -gx SENTRY_DRY_RUN true
    nice -n 10 taskset -c 0-3 npm run build --prefix ~/Projects/ieltsbuddy $argv
end
