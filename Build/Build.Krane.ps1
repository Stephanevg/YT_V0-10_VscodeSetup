#PsKrane.BuildScript.Version = 1.0.0
#PsKrane.BuildScript.IsCustom = false
<#
    .SYNOPSIS
        This script is used to invoke PsKrane and to build the module and create the nuspec file
    .DESCRIPTION
        This script is used to invoke PsKrane and to build the module and create the nuspec file
    .PARAMETER SkipDownload
        This parameter is used to skip the download of the latest version of PsKrane. If omited, it will download the latest version of PsKrane available on the gallery.
    .PARAMETER Action
        This parameter is used to specify the action to be performed. The default value is "All". The possible values are "Build", "Nuget" and "All".
    .NOTES
        Use Invoke-KraneBuild to trigger this script in your build process.
        You can modify this script as you want with the condition to change the first line of the build script from:
        #PsKrane.BuildScript.Version = X.Y.Z
        to
        #PsKrane.BuildScript.Version = CUSTOM
        This will present Krane from overwriting this file in the future.
#>
Param(

    [Switch]
    $SkipDownload,

    [ValidateSet('Build','Nuget','All')]
    [string] $Action = "All"
)       

# This script is used to invoke PsKrane and to build the module and create the nuspec file
if (-not $SkipDownload) {
    Install-Module PsKrane -Repository PSGallery -Force
}

import-Module PsKrane -Force

$psr = $PSScriptRoot
$Root = split-Path -Path $psr -Parent

$KraneModule = Get-KraneProject -Root $Root

switch ($Action) {
    "Build" { 
        $KraneModule.BuildModule()
     }
     "Nuget" {
        New-KraneNugetFile -KraneModule $KraneModule -Force
     }
     "All" {
        $KraneModule.BuildModule()
        New-KraneNugetFile -KraneModule $KraneModule -Force
     }
    Default {
        throw "action '$($Action)' is not supported!"
    }
}


