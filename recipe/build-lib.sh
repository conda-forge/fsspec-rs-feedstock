#!/usr/bin/env bash
set -eu

cargo-bundle-licenses --format yaml --output THIRDPARTY.yml
case "$target_platform" in
    osx-*) lib=libfsspec.dylib; identity="-Wl,-install_name,@rpath/$lib" ;;
    linux-*) lib=libfsspec.so; identity="-Wl,-soname,$lib" ;;
esac
cargo rustc --locked --release --manifest-path rust/capi/Cargo.toml --target-dir target --lib -- -C "link-arg=$identity"
install -d "$PREFIX/lib" "$PREFIX/include/fsspec"
install -m 755 "target/$CARGO_BUILD_TARGET/release/$lib" "$PREFIX/lib/$lib"
install -m 644 rust/capi/include/fsspec.h "$PREFIX/include/fsspec/fsspec.h"
