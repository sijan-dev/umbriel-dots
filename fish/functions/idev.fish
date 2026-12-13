# Webpack-based `next dev` for the 8GB Fedora box (i5-8250U).
# Turbopack runs natively (Rust, in-process), so NODE_OPTIONS heap caps can't
# bind its memory — this variant uses the classic webpack bundler where ALL
# dev memory lives inside the V8 heap and the 3GB cap holds. Slower startup
# and HMR than Turbopack, but RSS plateaus ~1-2GB instead of 4GB+.
# Extra args pass through, e.g. `idev -p 3101`.
# Lives in fish config (outside any git repo) — never touches the company repo.
function idev --description "Memory-bounded ieltsbuddy dev server (webpack, default)"
    set -gx NODE_OPTIONS "--max-old-space-size=3072"
    set -gx UV_THREADPOOL_SIZE 4
    set -gx NEXT_TELEMETRY_DISABLED 1
    set -gx SENTRY_SILENT true
    set -gx SENTRY_DRY_RUN true
    nice -n 10 taskset -c 0-3 npm run dev --prefix ~/Projects/ieltsbuddy -- --webpack --disable-source-maps $argv
end
