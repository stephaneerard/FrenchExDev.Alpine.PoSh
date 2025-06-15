function Get-AlpineBoxIsoChecksum {
    [CmdletBinding()]
    param(
        [ValidateNotNullOrWhiteSpace()] [string] $Version,
        [ValidateNotNullOrWhiteSpace()] [string] $Arch,
        [ValidateNotNullOrWhiteSpace()] [string] $Flavor,
        [ValidateNotNullOrWhiteSpace()] [string] $ShaFlavor = "sha256",
        [ValidateNotNullOrWhiteSpace()] [string] $Url = "https://dl-cdn.alpinelinux.org"
    )

    $boxIsoUrl = Get-AlpineBoxIsoUrl -Version $Version -Arch $Arch -Flavor $Flavor -Url $Url

    $($($([String]::new($(invoke-webrequest "${boxIsoUrl}.${ShaFlavor}").Content))
            | select-string -pattern "(.*) (.*)" 
            | Select-CaptureGroup).1).trim() 
}
