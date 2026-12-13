@echo off
set "script_dir=%~dp0"
for %%I in ("%~dp0..") do set "working_dir=%%~fI"
sbx run --name sbx-oc-rust-sandbox --publish 0.0.0.0:4321:4321 "%script_dir%" "%working_dir%"
sbx rm --force sbx-oc-rust-sandbox

