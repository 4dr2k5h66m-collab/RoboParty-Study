$ErrorActionPreference = "Continue"
$Dest = "F:\muse\RoboParty-2026-12-31-新版全部文件"
New-Item -ItemType Directory -Force -Path $Dest | Out-Null
$Repos = @(
  ".github",
  "adbd4linux",
  "create_ap",
  "dm_pd_optimizer",
  "EtherCANFD",
  "firmware",
  "GMR",
  "human-humanoid-tools",
  "I-BFM-Code",
  "igh-deb",
  "INTACT-JEPA",
  "INTACT-Zero",
  "LabWeft",
  "legged_lab",
  "libsoem",
  "Livox-SDK2",
  "livox_ros_driver2",
  "MimicLite",
  "nlink_parser_ros2",
  "OrbbecSDK_ROS2",
  "OrbbecSDK_v2",
  "P-BFM",
  "Party_OS",
  "PartyMimic",
  "PredActor",
  "Robo-OS-imager",
  "Robo_OS",
  "robodata",
  "RoboHome",
  "robolab",
  "roboparty_all",
  "roboparty_analyze",
  "roboparty_base",
  "roboparty_bms",
  "roboparty_build",
  "roboparty_camera",
  "roboparty_charger",
  "roboparty_deb_template",
  "roboparty_deploy",
  "roboparty_description",
  "roboparty_dexhand",
  "roboparty_dexhand_ros",
  "roboparty_dexhand_teleop",
  "roboparty_ego",
  "roboparty_example",
  "roboparty_firmware",
  "roboparty_image",
  "roboparty_imu",
  "roboparty_inference",
  "roboparty_lidar",
  "roboparty_mcp",
  "roboparty_motors",
  "roboparty_navigation",
  "roboparty_onnxruntime",
  "roboparty_pmic",
  "roboparty_pnlink",
  "roboparty_rdk",
  "roboparty_rp1_3_pmic",
  "roboparty_rp_head",
  "roboparty_rp_server",
  "roboparty_skills",
  "roboparty_start",
  "roboparty_stm32_usbcan",
  "roboparty_teleop",
  "roboparty_teleop_wam",
  "roboparty_train",
  "roboparty_xr_teleop",
  "robopi_addon",
  "robopi_firmware",
  "robopi_TUI",
  "RoboRAS",
  "roboto_origin",
  "ROMOMO",
  "ROMOMO-edu",
  "ROMOMO-GUI",
  "ROMOMO-pip",
  "RP1",
  "rp1_description",
  "RP1_firmware",
  "RP1_hardware",
  "RP1_test",
  "rp_dexhand",
  "rphand_gesture_control",
  "rpo_appearance",
  "rpo_description",
  "rpo_hardware",
  "rsl_rl",
  "SADL",
  "Scene2Sim",
  "serial",
  "skydive-RUA",
  "SOEM",
  "UFO"
)
$i = 0
foreach ($r in $Repos) {
  $i++
  $target = Join-Path $Dest $r
  if (Test-Path $target) { Write-Host "[$i/$($Repos.Count)] skip $r"; continue }
  $zip = Join-Path $env:TEMP "$r.zip"
  Write-Host "[$i/$($Repos.Count)] download $r"
  try {
    Invoke-WebRequest -Uri "https://api.github.com/repos/Roboparty/$r/zipball" -OutFile $zip -Headers @{ "User-Agent" = "RoboParty-Downloader" }
    $tmp = Join-Path $env:TEMP "extract-$r"
    if (Test-Path $tmp) { Remove-Item $tmp -Recurse -Force }
    Expand-Archive -Path $zip -DestinationPath $tmp -Force
    $inner = Get-ChildItem $tmp | Select-Object -First 1
    Move-Item $inner.FullName $target
    Remove-Item $zip -Force; Remove-Item $tmp -Recurse -Force
  } catch { Write-Host "FAILED $r : $_" }
}
Write-Host "Done: $Dest"
