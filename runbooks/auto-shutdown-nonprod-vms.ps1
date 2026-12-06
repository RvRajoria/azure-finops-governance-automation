param(
    [Parameter(Mandatory=$true)]
    [string]$ResourceGroupName
)

$vms = Get-AzVM -ResourceGroupName $ResourceGroupName -Status
foreach ($vm in $vms) {
    if ($vm.PowerState -eq 'VM running' -and $vm.Tags['Environment'] -ne 'Prod') {
        Write-Output "Deallocating non-prod VM: $($vm.Name)"
        Stop-AzVM -ResourceGroupName $ResourceGroupName -Name $vm.Name -Force -NoWait | Out-Null
    }
}
