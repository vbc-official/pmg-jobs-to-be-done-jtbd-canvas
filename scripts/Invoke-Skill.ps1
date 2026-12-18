<#
.SYNOPSIS
PowerShell runner for standalone skill repository pmg-jobs-to-be-done-jtbd-canvas.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/pmg-jobs-to-be-done-jtbd-canvas'
)

$ErrorActionPreference = 'Stop'
$SkillId = '255'
$SkillSlug = 'pmg-jobs-to-be-done-jtbd-canvas'
$RepoUrl = 'https://github.com/vbc-official/pmg-jobs-to-be-done-jtbd-canvas.git'

$RequiredInputs = @(
    @{ Field = 'Customer Segment & Trigger Event'; Detail = 'Who is experiencing the struggle and what specific event triggers the search for a new solution.' },
    @{ Field = 'Qualitative Interview or Support Data'; Detail = 'Recent win/loss notes, onboarding interviews, or churn feedback describing switching moments.' },
    @{ Field = 'Current Alternatives Hired'; Detail = 'Tools, manual processes, or workarounds users rely on today.' },
    @{ Field = 'Product Scope'; Detail = 'Whether the canvas covers the whole product or a specific workflow module.' }
)
$Checklist = @(
    'Solution-agnostic JTBD Core Job Statement and sequential Job Map.',
    'Functional, Emotional, and Social job breakdown table.',
    'Four Forces of Progress diagram/table (Push, Pull, Anxiety, Habit) with mitigation actions.',
    'Prioritized list of underserved desired outcomes linked to roadmap or onboarding initiatives.'
)

$WorkflowSteps = @(
    @{ Step = 'Define the Core Job Statement'; Actions = @('Write the job in strict format: ''When [situation/trigger], I want to [motivation/progress], so I can [expected outcome].''', 'Verify the statement is solution-agnostic (mentions zero UI features or specific technologies).') },
    @{ Step = 'Map Functional, Emotional, and Social Dimensions'; Actions = @('Break the functional job into sequential job steps (Define, Locate, Prepare, Execute, Monitor, Conclude).', 'Document emotional jobs (e.g., feel confident before a board meeting) and social jobs (e.g., look data-driven to peers).') },
    @{ Step = 'Analyze the Four Forces of Progress'; Actions = @('Catalog Push of the current situation (pain, delays, errors) and Pull of the new solution (speed, clarity).', 'Catalog Anxiety of the new solution (migration risk, learning curve) and Habit of the present (sunk cost, muscle memory).') },
    @{ Step = 'Score Desired Outcomes for Opportunity'; Actions = @('List measurable desired outcome statements (e.g., ''Minimize the time it takes to reconcile X'').', 'Identify high-importance, low-satisfaction outcomes as primary product innovation targets.') },
    @{ Step = 'Translate Insights into Product & GTM Actions'; Actions = @('Map top anxieties to onboarding or migration features needed to lower switching friction.', 'Align landing page copy and sales narratives to the exact Push triggers and Pull outcomes.') }
)
$Rules = @(
    'Job Statement Syntax: `When [circumstance], I want to [action/progress], so I can [desired outcome]` - never embed the product name.',
    'Switching Threshold: `Switching occurs when (Push + Pull) > (Anxiety + Habit)`.',
    'Outcome Statement Format: `[Direction: Minimize/Increase] + [Metric: time/likelihood/number] + [Object of control] + [Contextual clarifier]`.',
    'Competitive Lens: Always include ''do nothing'' and ''spreadsheet/manual process'' in the alternatives comparison.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Mapping Functional, Social, and Emotional Jobs-to-Be-Done (JTBD)'
            Category = 'Product Management & Agile'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
