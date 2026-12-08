@echo off
setlocal
set "REMOTE=%APPDATA%\Propellerhead Software\Remote"
set "CODEC_DEST=%REMOTE%\Codecs\Lua Codecs\Loop Community"
set "MAP_DEST=%REMOTE%\Maps\Loop Community"
echo Close Reason before installing this experimental codec.
pause
if not exist "%CODEC_DEST%" mkdir "%CODEC_DEST%"
if not exist "%MAP_DEST%" mkdir "%MAP_DEST%"
copy /Y "%~dp0Remote\Codecs\Lua Codecs\Loop Community\LooptimusDualExperimental.lua" "%CODEC_DEST%\LooptimusDualExperimental.lua" >nul || goto :error
copy /Y "%~dp0Remote\Codecs\Lua Codecs\Loop Community\LooptimusDualExperimental.luacodec" "%CODEC_DEST%\LooptimusDualExperimental.luacodec" >nul || goto :error
copy /Y "%~dp0Remote\Maps\Loop Community\Looptimus Dual Experimental.remotemap" "%MAP_DEST%\Looptimus Dual Experimental.remotemap" >nul || goto :error
echo Installed Looptimus Dual Experimental. The original codec is unchanged.
echo Restart Reason and use only one Looptimus surface on the MIDI port.
pause
exit /b 0
:error
echo Installation failed. Check permissions and source files.
pause
exit /b 1
