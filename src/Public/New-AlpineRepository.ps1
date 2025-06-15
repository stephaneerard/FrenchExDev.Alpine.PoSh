function New-AlpineRepository {
    param(
        [string] $CdnRepository, 
        [string] $MajorMinorVersion,
        [switch] $Main,
        [switch] $Community,
        [switch] $EdgeMain,
        [switch] $EdgeCommunity,
        [switch] $EdgeTesting
    )

    $repos = @()

    if ($Main) {
        $repos += $("http://$CdnRepository/alpine/v$MajorMinorVersion/main/")
    }

    if ($Community) {
        $repos += $("http://$CdnRepository/alpine/v$MajorMinorVersion/community/")
    }

    if ($EdgeMain) {
        $repos += $("https://dl-cdn.alpinelinux.org/alpine/edge/main")
    }

    if ($EdgeCommunity) {
        $repos += $("https://dl-cdn.alpinelinux.org/alpine/edge/community")
    }

    if ($EdgeTesting) {
        $repos += $("https://dl-cdn.alpinelinux.org/alpine/edge/testing")
    }

    $repos -join [system.environment]::NewLine
}
