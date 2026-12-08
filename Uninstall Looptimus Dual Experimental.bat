@echo off
setlocal
set "REMOTE=%APPDATA%\Propellerhead Software\Remote"
echo Close Reason before uninstalling.
pause
if exist "%REMOTE%\Codecs\Lua Codecs\Loop Community\LooptimusDualExperimental.lua" del /q "%REMOTE%\Codecs\Lua Codecs\Loop Community\LooptimusDualExperimental.lua" || goto :error
if exist "%REMOTE%\Codecs\Lua Codecs\Loop Community\LooptimusDualExperimental.luacodec" del /q "%REMOTE%\Codecs\Lua Codecs\Loop Community\LooptimusDualExperimental.luacodec" || goto :error
if exist "%REMOTE%\Maps\Loop Community\Looptimus Dual Experimental.remotemap" del /q "%REMOTE%\Maps\Loop Community\Looptimus Dual Experimental.remotemap" || goto :error
echo Experimental files removed. Original codec unchanged.
pause
exit /b 0
:error
echo Uninstall failed. Check permissions.
pause
exit /b 1
