@ECHO OFF
:: Sysinternals Suite (x64): lists the console tools that gesu/Sysinternals puts on the PATH.
:: Written by scripts/sysinternals/make_lists.py; post_install copies it into the app folder
:: as Sysinternals.cmd, which the 'Sysinternals console tools' shortcut opens.
ECHO Sysinternals Suite (x64): console tools on the PATH
ECHO.
ECHO   accesschk      Reports effective permissions for securable objects
ECHO   adrestore      Lists and restores deleted Active Directory objects
ECHO   autorunsc      Autostart program viewer
ECHO   clockres       Clock resolution display utility
ECHO   contig         Defragments single files
ECHO   coreinfo       Dump information on system CPU and memory topology
ECHO   ctrl2cap       Ctrl2Cap - Caps Lock to Ctrl remapper
ECHO   dbgviewcli     DebugView CLI
ECHO   diskext        Disk extent dumper
ECHO   du64           Directory disk usage reporter
ECHO   efsdump        EFS information dumper
ECHO   findlinks      Locate file hard links
ECHO   handle         Handle viewer
ECHO   hex2dec        Converts hex to decimal and vice versa
ECHO   junction       Creates and lists directory links
ECHO   ldmdump        Dumps the Logical Disk Manager database
ECHO   listdlls       Lists the DLLs loaded into processes
ECHO   livekd         Runs a kernel debugger on the live system
ECHO   loadordc       Startup order viewer
ECHO   logonsessions  Lists logon session information
ECHO   movefile       Creates pending movefile operations
ECHO   notmyfaultc    Driver Bug Test Command-Line Program
ECHO   ntfsinfo       NTFS Information Dump
ECHO   pendmoves      Lists pending delayed movefile operations
ECHO   pipelist       Lists open named pipes
ECHO   procdump       Sysinternals process dump utility
ECHO   psexec         Execute processes remotely
ECHO   psfile         Lists files and directories opened remotely
ECHO   psgetsid       Translates SIDs to names and vice versa
ECHO   psinfo         Local and remote system information viewer
ECHO   pskill         Terminates processes on local or remote systems
ECHO   pslist         Process information lister
ECHO   psloggedon     See who's logged on
ECHO   psloglist      Local and remote event log viewer
ECHO   pspasswd       Local and remote password changer
ECHO   psping         PsPing - ping, latency, bandwidth measurement utility
ECHO   psservice      Service information and configuration utility
ECHO   psshutdown     Shutdown, logoff and power manage local and remote systems
ECHO   pssuspend      Process Suspender
ECHO   regdelnull     Delete Registry keys with embedded Nulls
ECHO   regjump        Jumps in Regedit
ECHO   ru             Registry size usage reporter
ECHO   sdelete        Secure file delete
ECHO   sigcheck       File version and signature viewer
ECHO   streams        Reveal NTFS alternate streams
ECHO   strings64      Search for ANSI and Unicode strings in binary images
ECHO   sync64         Flush cached data to disk
ECHO   sysmon         System activity monitor
ECHO   tcpvcon        TCPView on the console: lists TCP and UDP endpoints
ECHO   testlimit      Test Windows Limits
ECHO   volumeid       Set disk volume id
ECHO   whois64        Domain information lookup
ECHO.
ECHO Run them in any console; most show their options with -? or without arguments.
ECHO On its first run each tool asks to accept its license: add -accepteula to accept it up front.
ECHO du, strings, sync and whois carry their file names, so that they leave other programs alone.
ECHO GUI tools are in Scoop Apps\Sysinternals and on the PATH too (procexp, procmon, autoruns...).
ECHO Help: https://learn.microsoft.com/sysinternals/
ECHO.
PAUSE
