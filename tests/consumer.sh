#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
compiler=${1:-clang}
work=$(mktemp -d)
cleanup() {
    (cd "$work" && ./buck2 kill) >/dev/null 2>&1 || true
    rm -rf "$work"
}
trap cleanup EXIT

mkdir -p "$work/vendor/port/tests"
cp -r .buckconfig .buckconfig.d MODULE.bzl BUCK "$work/vendor/port/"
cp tests/upstream.bzl "$work/vendor/port/tests/"
cp -r .buckconfig buck2 toolchains tests/consumer.cc "$work/"
cp tests/consumer.BUCK "$work/BUCK"
cd "$work"
cat > MODULE.bzl <<'MODULE'
module("consumer", deps = {"dep": local("vendor/port", package = "buckmod/yaml-cpp")})
MODULE
./buck2 mod resolve
./buck2 mod check
./buck2 mod graph > graph
if grep -q 'buckmod/googletest@' graph; then
    echo "Development dependency leaked into the consumer graph" >&2
    exit 1
fi
./buck2 uquery 'kind("^cxx_test$", dep//:)' > targets
test ! -s targets

args=(-c "cxx.compiler=$compiler" -j "${JOBS:-8}")
./buck2 test //: "${args[@]}" --keep-going
for style in static shared; do
    exe=$(./buck2 build "//:$style" "${args[@]}" --show-full-simple-output)
    readelf -d "$exe" > dynamic
    if grep -Fq '[libyaml-cpp.so.0.9]' dynamic; then
        test "$style" = shared
    else
        test "$style" = static
    fi
done
