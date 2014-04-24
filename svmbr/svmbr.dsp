# Microsoft Developer Studio Project File - Name="svmbr" - Package Owner=<4>
# Microsoft Developer Studio Generated Build File, Format Version 5.00
# ** DO NOT EDIT **

# TARGTYPE "Win32 (x86) Console Application" 0x0103

CFG=svmbr - Win32 Release
!MESSAGE This is not a valid makefile. To build this project using NMAKE,
!MESSAGE use the Export Makefile command and run
!MESSAGE 
!MESSAGE NMAKE /f "svmbr.mak".
!MESSAGE 
!MESSAGE You can specify a configuration when running NMAKE
!MESSAGE by defining the macro CFG on the command line. For example:
!MESSAGE 
!MESSAGE NMAKE /f "svmbr.mak" CFG="svmbr - Win32 Release"
!MESSAGE 
!MESSAGE Possible choices for configuration are:
!MESSAGE 
!MESSAGE "svmbr - Win32 Release" (based on "Win32 (x86) Console Application")
!MESSAGE "svmbr - Win32 Debug" (based on "Win32 (x86) Console Application")
!MESSAGE 

# Begin Project
# PROP Scc_ProjName ""
# PROP Scc_LocalPath ""
CPP=cl.exe
RSC=rc.exe

!IF  "$(CFG)" == "svmbr - Win32 Release"

# PROP BASE Use_MFC 0
# PROP BASE Use_Debug_Libraries 0
# PROP BASE Output_Dir "Release"
# PROP BASE Intermediate_Dir "Release"
# PROP BASE Target_Dir ""
# PROP Use_MFC 0
# PROP Use_Debug_Libraries 0
# PROP Output_Dir "Release"
# PROP Intermediate_Dir "Release"
# PROP Ignore_Export_Lib 0
# PROP Target_Dir ""
# ADD BASE CPP /nologo /W3 /GX /O2 /D "WIN32" /D "NDEBUG" /D "_CONSOLE" /D "_MBCS" /YX /FD /c
# ADD CPP /nologo /W3 /GX /O2 /D "WIN32" /D "NDEBUG" /D "_CONSOLE" /D "_MBCS" /FD /c
# SUBTRACT CPP /YX /Yc /Yu
# ADD BASE RSC /l 0x416 /d "NDEBUG"
# ADD RSC /l 0x416 /d "NDEBUG"
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LINK32=link.exe
# ADD BASE LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:console /machine:I386
# ADD LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:console /machine:I386

!ELSEIF  "$(CFG)" == "svmbr - Win32 Debug"

# PROP BASE Use_MFC 0
# PROP BASE Use_Debug_Libraries 1
# PROP BASE Output_Dir "Debug"
# PROP BASE Intermediate_Dir "Debug"
# PROP BASE Target_Dir ""
# PROP Use_MFC 0
# PROP Use_Debug_Libraries 1
# PROP Output_Dir "Debug"
# PROP Intermediate_Dir "Debug"
# PROP Ignore_Export_Lib 0
# PROP Target_Dir ""
# ADD BASE CPP /nologo /W3 /Gm /GX /Zi /Od /D "WIN32" /D "_DEBUG" /D "_CONSOLE" /D "_MBCS" /YX /FD /c
# ADD CPP /nologo /W3 /Gm /GX /Zi /Od /D "WIN32" /D "_DEBUG" /D "_CONSOLE" /D "_MBCS" /FR /YX /FD /c
# ADD BASE RSC /l 0x416 /d "_DEBUG"
# ADD RSC /l 0x416 /d "_DEBUG"
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LINK32=link.exe
# ADD BASE LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:console /debug /machine:I386 /pdbtype:sept
# ADD LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:console /debug /machine:I386 /pdbtype:sept

!ENDIF 

# Begin Target

# Name "svmbr - Win32 Release"
# Name "svmbr - Win32 Debug"
# Begin Group "sources"

# PROP Default_Filter ""
# Begin Source File

SOURCE=.\src\boostsolver.cpp
# End Source File
# Begin Source File

SOURCE=.\src\cache.cpp
# End Source File
# Begin Source File

SOURCE=.\src\cronometer.cpp
# End Source File
# Begin Source File

SOURCE=.\src\data.cpp
# End Source File
# Begin Source File

SOURCE=.\src\edrsolver.cpp
# End Source File
# Begin Source File

SOURCE=.\src\kernel.cpp
# End Source File
# Begin Source File

SOURCE=.\src\lineargs.cpp
# End Source File
# Begin Source File

SOURCE=.\src\pqueue.cpp
# End Source File
# Begin Source File

SOURCE=.\src\smosolver.cpp
# End Source File
# Begin Source File

SOURCE=.\src\solver.cpp
# End Source File
# Begin Source File

SOURCE=.\src\subset.cpp
# End Source File
# Begin Source File

SOURCE=.\src\svm.cpp
# End Source File
# Begin Source File

SOURCE=.\src\svmbr.cpp
# End Source File
# End Group
# Begin Group "headers"

# PROP Default_Filter ""
# Begin Source File

SOURCE=.\src\boostsolver.h
# End Source File
# Begin Source File

SOURCE=.\src\cache.h
# End Source File
# Begin Source File

SOURCE=.\src\cronometer.h
# End Source File
# Begin Source File

SOURCE=.\src\data.h
# End Source File
# Begin Source File

SOURCE=.\src\edrsolver.h
# End Source File
# Begin Source File

SOURCE=.\src\global.h
# End Source File
# Begin Source File

SOURCE=.\src\kernel.h
# End Source File
# Begin Source File

SOURCE=.\src\lineargs.h
# End Source File
# Begin Source File

SOURCE=.\src\pqueue.h
# End Source File
# Begin Source File

SOURCE=.\src\smosolver.h
# End Source File
# Begin Source File

SOURCE=.\src\solver.h
# End Source File
# Begin Source File

SOURCE=.\src\subset.h
# End Source File
# Begin Source File

SOURCE=.\src\svm.h
# End Source File
# End Group
# Begin Group "docs"

# PROP Default_Filter ""
# Begin Source File

SOURCE=.\docs\license.txt
# End Source File
# Begin Source File

SOURCE=.\docs\readme.txt
# End Source File
# Begin Source File

SOURCE=.\docs\todo.txt
# End Source File
# Begin Source File

SOURCE=.\docs\userguide.pdf
# End Source File
# Begin Source File

SOURCE=.\docs\userguide.ps
# End Source File
# Begin Source File

SOURCE=.\docs\version.txt
# End Source File
# End Group
# End Target
# End Project
