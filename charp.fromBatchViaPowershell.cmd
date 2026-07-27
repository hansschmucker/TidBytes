/* Loading 2>NUL
@ECHO OFF
CLS
ECHO ^
	$opt = New-Object System.CodeDom.Compiler.CompilerParameters; ^
	$opt.GenerateInMemory = $true; ^
	$cr = [System.CodeDom.Compiler.CodeDomProvider]::CreateProvider("CSharp"). ^
		CompileAssemblyFromSource($opt,[System.IO.File]::ReadAllText("%~dpnx0")); ^
	if( $cr.CompiledAssembly) { ^
		$obj = $cr.CompiledAssembly.CreateInstance("App"); ^
		$obj.GetType().GetMethod("Main").Invoke($obj, $null); ^
	}else{ ^
		$cr.errors; ^
	} ^
	exit ^
	|PowerShell -NonInteractive -NoLogo

GOTO :END
*/

public class App{
	public void Main(){
		System.Console.Clear();
		System.Console.WriteLine("Hello World");
	}
}

/*
:END
REM */
