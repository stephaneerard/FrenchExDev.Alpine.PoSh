function Get-AlpineBoxIsoUrl {
    [CmdletBinding()]
    param(
        [ValidateNotNullOrWhiteSpace()] [string] $Version,
        [ValidateNotNullOrWhiteSpace()] [string] $Arch,
        [ValidateNotNullOrWhiteSpace()] [string] $Flavor,
        [ValidateNotNullOrWhiteSpace()] [string] $Url = "https://dl-cdn.alpinelinux.org"
    )

    $majorMinorVersion = "$($version.split(".")[0]).$($version.split(".")[1])"

    "$Url/alpine/v$($majorMinorVersion)/releases/$arch/alpine-${flavor}-${version}-${arch}.iso"
}
