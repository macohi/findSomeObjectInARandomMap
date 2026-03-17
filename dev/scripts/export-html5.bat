@echo off

haxe -m dev.scripts.GenerateVersion --interp

lime test html5 -clean -dce full