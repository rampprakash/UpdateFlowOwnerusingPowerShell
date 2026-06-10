Add-PowerAppsAccount

# Guid of Environment
$EnvironmentName = "71ee4239-46d7-e502-a3eb-4ded16dc0ed4"
#Owner Guid of User
$NewOwnerObjectId = "71a8ed25-ecea-f011-875a-6045bdceb103"
#Flow Names
$FlowDisplayNames = @(
    "",""
)

$allFlows = Get-AdminFlow -EnvironmentName $EnvironmentName

foreach ($flowName in $FlowDisplayNames)
{
    $flows = $allFlows | Where-Object { $_.DisplayName -eq $flowName }

    if (-not $flows)
    {
        Write-Host "Flow not found: $flowName" -ForegroundColor
        continue
    }

    foreach ($flow in $flows)
    {
        try
        {
            Write-Host "Updating flow: $($flow.DisplayName)"
            Write-Host "Flow Id: $($flow.FlowName)"

            Set-AdminFlowOwnerRole `
                -EnvironmentName $EnvironmentName `
                -FlowName $flow.FlowName `
                -PrincipalType User `
                -PrincipalObjectId $NewOwnerObjectId `
                -RoleName CanEdit

            Write-Host "Successfully updated owner for: $($flow.DisplayName)" -ForegroundColor
        }
        catch
        {
            Write-Host "Failed to update owner for: $($flow.DisplayName)" -ForegroundColor
            Write-Host $_.Exception.Message
        }
    }
}
