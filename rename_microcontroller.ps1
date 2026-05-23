# Rename Bosnian/abbreviated filenames to English
# Copy this script to your repo root folder and run:
# Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
# .\rename_microcontroller.ps1

$translations = @{
    "Autopraonica"                              = "car_wash"
    "dc_kontrola_brzine_smjera"                 = "dc_motor_speed_direction_control"
    "Knight_rider"                              = "knight_rider"
    "minidc"                                    = "mini_dc_motor"
    "Semafor"                                   = "traffic_light"
    "stepper"                                   = "stepper_motor"
    "stepper_l293_faze"                         = "stepper_motor_l293_phases"
    "stepper_l293_drive"                        = "stepper_motor_l293_drive"
    "Stoperica"                                 = "stopwatch"
    "Stubisni_aparat"                           = "staircase_lighting"
    "Stubisni_automat"                          = "staircase_lighting_auto"
    "zmigavac"                                  = "turn_signal"
    "ADC_Timer_On"                              = "adc_timer_on"
    "ADC_timerOn"                               = "adc_timer_on"
    "keypad4x4"                                 = "keypad_4x4"
    "MINIKEYPAD"                                = "mini_keypad"
}

$rootPath = $PSScriptRoot

$files = Get-ChildItem -Path $rootPath -Recurse -File | Where-Object {
    $_.Extension -in @(".fcf", ".fcfx", ".hex", ".pdsprj", ".c", ".asm", ".pdf") -and
    $_.Name -notlike "Backup*" -and
    $_.Name -notlike "Last Loaded*" -and
    $_.Extension -notlike "*.workspace" -and
    $_.Extension -notlike "*.pdsbak" -and
    $_.Extension -notlike "*.bak"
}

$renamed = 0
$skipped = 0

foreach ($file in $files) {
    $baseName = $file.BaseName
    $extension = $file.Extension

    # Handle numbered duplicates like (1), (2)
    $suffix = ""
    $cleanName = $baseName
    if ($baseName -match "^(.+)\((\d+)\)$") {
        $cleanName = $matches[1].TrimEnd()
        $suffix = "_$($matches[2])"
    }

    if ($translations.ContainsKey($cleanName)) {
        $newName = $translations[$cleanName] + $suffix + $extension
        $newPath = Join-Path $file.DirectoryName $newName

        if ($file.FullName -ne $newPath) {
            Write-Host "Renaming: $($file.Name) -> $newName"
            Rename-Item -Path $file.FullName -NewName $newName
            $renamed++
        }
    } else {
        Write-Host "SKIPPED (no translation): $($file.Name)"
        $skipped++
    }
}

Write-Host ""
Write-Host "Done! Renamed: $renamed | Skipped: $skipped"
