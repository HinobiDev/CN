@echo off
set com=%1
set com=%com:~6%
set com=%com:~0,-1%
set com=%com:_= %
set com=%com:+=&%
set testcmd=%1
set testcmd=%testcmd:~5%
if "%testcmd%"=="//" goto cmd
echo Execute the command "%com%" ?
choice
if %errorlevel%==2 exit
%com%
exit
:cmd
cmd
exit