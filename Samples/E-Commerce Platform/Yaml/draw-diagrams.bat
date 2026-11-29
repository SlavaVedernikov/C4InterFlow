@echo off
if not defined cli-built call "%~dp0..\..\build.bat" || exit /b 1

:: execute-commands reads c4interflow.config.yaml from the current directory
:: Options passed to this file are forwarded, e.g.: draw-diagrams.bat --formats svg
:: Samples\draw-diagrams.bat sets "formats-option" (e.g. --formats svg) from its prompt
pushd "%~dp0"
"%cli-exe%" execute-commands %* %formats-option%
set "exit-code=%ERRORLEVEL%"
popd

if NOT "%BATCH_TEST_MODE%"=="1" pause
exit /b %exit-code%
