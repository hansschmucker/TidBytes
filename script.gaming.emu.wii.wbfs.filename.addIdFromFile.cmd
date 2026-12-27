/* 2>NUL
@ECHO OFF
CLS
FOR /F %%i IN ('DIR /B "%WINDIR%\Microsoft.NET\Framework64\v4.0.*"') DO SET FrameworkVersion=%%i
SET CSC="%WINDIR%\Microsoft.NET\Framework64\%FrameworkVersion%\CSC.EXE" /target:exe /platform:x64 /nologo
%CSC% "/out:%TEMP%\%~n0.exe" "%~dpnx0"
"%TEMP%\%~n0.exe" %*
GOTO :END
REM */
using System;
using System.IO;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;

internal class Program {
    static void Main(string[] args) {
        Console.WriteLine("Renames wbfs files to include the game id in square brackets. Strips normal brackets.");
        var files = Directory.GetFiles(args.Length > 0 ? args[0] : ".", "*.wbfs").Where(a => !a.Contains("[")).ToList();
        if (files.Count < 1) {
            Console.WriteLine(@"
script.gaming.emu.wii.wbfs.filename.addIdFromFile [directoryPath]
directoryPath defaults to current directory
");
        }
        foreach (var file in files) {
            string id = "";
            using (var reader = new StreamReader(file, Encoding.ASCII)) {
                var b = new char[0x206];
                reader.ReadBlock(b, 0, 0x206);
                id = new string(b.Skip(0x200).ToArray());
                reader.Close();
            }
            if (id != "") {
                var newName = Path.GetDirectoryName(file) + "\\" + Regex.Replace(Path.GetFileNameWithoutExtension(file), "\\(.*\\)", "").Trim() + " [" + id + "].wbfs";
                Console.WriteLine("Renaming '" + Path.GetFileName(file) + "' to '" + Path.GetFileName(newName)+"'");
                File.Move(file, newName);
            }
        }
    }
}
/*
:END
DEL "%TEMP%\%~n0.exe"
REM */