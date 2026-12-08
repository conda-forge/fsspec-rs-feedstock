@echo on
cargo-bundle-licenses --format yaml --output THIRDPARTY.yml
if errorlevel 1 exit /b 1
cargo build --locked --release --manifest-path rust/capi/Cargo.toml --target-dir target --lib
if errorlevel 1 exit /b 1
if not exist "%LIBRARY_BIN%" mkdir "%LIBRARY_BIN%"
if not exist "%LIBRARY_LIB%" mkdir "%LIBRARY_LIB%"
if not exist "%LIBRARY_INC%\fsspec" mkdir "%LIBRARY_INC%\fsspec"
copy /Y "target\%CARGO_BUILD_TARGET%\release\fsspec.dll" "%LIBRARY_BIN%\fsspec.dll" || exit /b 1
copy /Y "target\%CARGO_BUILD_TARGET%\release\fsspec.dll.lib" "%LIBRARY_LIB%\fsspec.lib" || exit /b 1
copy /Y "rust\capi\include\fsspec.h" "%LIBRARY_INC%\fsspec\fsspec.h" || exit /b 1
