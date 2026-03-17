@echo off

haxe -m dev.scripts.GenerateVersion --interp

lime test cpp -clean -dce full