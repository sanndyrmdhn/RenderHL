#!/system/bin/sh
while [ "$(getprop sys.boot_completed)" != "1" ]; do
    sleep 3
done

# Power Mode (Performance)
cmd power set-adaptive-power-saver-enabled false 2>/dev/null
cmd power set-fixed-performance-mode-enabled true 2>/dev/null
cmd power set-mode 0 2>/dev/null

# Universal Android Activity & Memory Tweaks
cmd settings put global background_process_limit -1
cmd settings put global cached_apps_freezer enabled
cmd device_config put activity_manager_native_boot use_freezer true
cmd device_config put activity_manager max_cached_processes 32
cmd device_config put activity_manager high_res_task_snapshots false
cmd device_config put activity_manager use_compaction true

# Reduce Background Logging & Tracing Overhead
cmd settings put global activity_starts_logging_enabled 0
cmd settings put global wifi_verbose_logging_enabled 0
cmd settings put global bluetooth_verbose_logging_enabled 0
cmd settings put global wifi_scan_throttle_enabled 0
cmd accessibility stop-trace 2>/dev/null
cmd autofill set log_level off 2>/dev/null
cmd display ab-logging-disable 2>/dev/null
cmd display dmd-logging-disable 2>/dev/null
cmd display dwb-logging-disable 2>/dev/null
cmd input_method tracing stop 2>/dev/null
cmd statusbar tracing stop 2>/dev/null
cmd voiceinteraction set-debug-hotword-logging false 2>/dev/null
cmd wifi set-verbose-logging disabled -l 0 2>/dev/null
cmd window logging disable 2>/dev/null
cmd window logging disable-text 2>/dev/null
cmd window logging stop 2>/dev/null
cmd window tracing size 0 2>/dev/null

# MIUI-specific Logging (ignored on non-MIUI)
cmd migard dump-trace false 2>/dev/null
cmd migard start-trace false 2>/dev/null
cmd migard stop-trace true 2>/dev/null
cmd migard trace-buffer-size 0 2>/dev/null
cmd miui_step_counter_service logging-disable 2>/dev/null
[ -d /data/system/theme ] && chmod 731 /data/system/theme
[ -d /data/system/fonts ] && chmod 731 /data/system/fonts

# Kernel-level Safe Tweaks (uclamp for Android 12+ GKI, stune for older kernels)
if [ -f /dev/cpuctl/top-app/cpu.uclamp.min ]; then
    echo 15 > /dev/cpuctl/top-app/cpu.uclamp.min
fi
if [ -f /dev/cpuctl/top-app/cpu.uclamp.latency_sensitive ]; then
    echo 1 > /dev/cpuctl/top-app/cpu.uclamp.latency_sensitive
fi
if [ -f /dev/cpuctl/foreground/cpu.uclamp.min ]; then
    echo 5 > /dev/cpuctl/foreground/cpu.uclamp.min
fi
if [ -f /dev/stune/top-app/schedtune.prefer_idle ]; then
    echo 1 > /dev/stune/top-app/schedtune.prefer_idle
    echo 15 > /dev/stune/top-app/schedtune.boost
fi
if [ -f /dev/stune/foreground/schedtune.prefer_idle ]; then
    echo 1 > /dev/stune/foreground/schedtune.prefer_idle
    echo 5 > /dev/stune/foreground/schedtune.boost
fi
