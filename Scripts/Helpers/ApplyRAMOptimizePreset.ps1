<#
    .SYNOPSIS
        Injects all RAM-optimization parameters when -OptimizeRAM is passed.

    .DESCRIPTION
        When the -OptimizeRAM convenience switch is used, this function automatically
        adds the following parameters to $script:Params if they are not already set:
          - DisableAISvcAutoStart   : Stop WSAIFabricSvc AI service auto-start
          - DisableRecall           : Disable Windows Recall background indexing
          - DisableCopilot          : Disable + uninstall Copilot
          - DisableWidgets          : Remove Widgets (WebView2/Chromium engine)
          - DisableTelemetry        : Disable telemetry scheduled tasks + registry
          - DisableDeliveryOptimization : Stop P2P Windows Update sharing service
          - DisableSysMain          : Disable SysMain (Superfetch) service
          - DisableSearchIndexing   : Set Windows Search service to manual
          - DisableActivityHistory  : Disable Windows Activity History (Timeline)

        Does NOT add DisableHibernation automatically as it requires per-device
        consideration (laptops may rely on hibernate).

    .EXAMPLE
        Apply-RAMOptimizePreset
#>
function Invoke-RAMOptimizePreset {
    $ramParams = @(
        'DisableAISvcAutoStart',
        'DisableRecall',
        'DisableCopilot',
        'DisableWidgets',
        'DisableTelemetry',
        'DisableDeliveryOptimization',
        'DisableSysMain',
        'DisableSearchIndexing',
        'DisableActivityHistory'
    )

    $injected = @()

    foreach ($param in $ramParams) {
        if (-not $script:Params.ContainsKey($param)) {
            $script:Params.Add($param, [System.Management.Automation.SwitchParameter]::Present)
            $injected += $param
        }
    }

    if ($injected.Count -gt 0) {
        Write-Host ""
        Write-Host "> OptimizeRAM preset applied. Adding the following optimizations:" -ForegroundColor Cyan
        foreach ($p in $injected) {
            Write-Host "  + $p" -ForegroundColor DarkCyan
        }
        Write-Host ""
    }
    else {
        Write-Host "> OptimizeRAM: All RAM optimization parameters already set." -ForegroundColor DarkGray
        Write-Host ""
    }
}
