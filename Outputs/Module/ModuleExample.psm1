
#region Enums
Enum ProjectType {
    Module
    Script
}

Enum ItemFileType {
    Class
    PublicFunction
    PrivateFunction
}

#endregion

#Region Classes

Class Configuration {
    #region Properties
    [System.IO.FileInfo] $Path
    [string]$Name
    #endregion

    #region constructors
    Configuration() {}
    Configuration([System.Io.FileInfo]$FilePath) {
        $this.Path = $FilePath
    }
    #endregion
    
    #region Methods
    
    [string] GetValue() {
        return "value"
    }
    
    [void] SetValue() {
    }

    #endregion

}

Class Logfile {
    #region Properties
    [System.IO.FileInfo] $Path
    [string]$Name
    #endregion

    #region constructors
    Logfile() {}
    Logfile([System.Io.FileInfo]$FilePath) {
        $this.Path = $FilePath
    }
    #endregion

    #region Methods

    [System.IO.FileInfo] GetPath() {
        return $this.Path
    }

    [object] GetContent() {
        if (-not $this.Path.Exists) {
            throw "File $($this.Path.fullName) does not exists."
        }
        return (Get-Content -Path $this.Path.FullName)
    }

    #endregion

}
class Plop {
    Plop() {
        $this.path = "woop"
    }
    [string]GetMessage() {
        return "plop"
    }
}
#endregion

#region Functions

Function New-ConfigurationFile {
    [Cmdletbinding()]
    Param(
        [System.IO.FileInfo]$Path
    )
    
    $Config = [Configuration]::New($Path)
    return $Config
}
#endregion