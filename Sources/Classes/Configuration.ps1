class Configuration {
<#
.SYNOPSIS
    Class Configuration helps to...
.DESCRIPTION
    A longer description of the class, its purpose, common use cases, etc.
.NOTES
    ChangeLog:
        v0.0.1: Generated with love using PsKrane    

.LINK
    https://github.com/Stephanevg/PsKrane
.EXAMPLE
    [Configuration]::New()
#>


<# Try adding constructors, properties, or methods. #>
    Configuration() {
        #ParameterLess Constructor
        {[Configuration]::New()} | Should -Not Throw
    }
}