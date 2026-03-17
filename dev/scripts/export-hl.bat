@echo off

haxe -m dev.scripts.GenerateVersion --interp

lime test hl -clean -dce full