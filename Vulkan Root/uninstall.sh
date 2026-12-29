#!/system/bin/sh
rm -rf /data/system/package_cache/*

# Revert persistent settings applied by service.sh
cmd power set-fixed-performance-mode-enabled false 2>/dev/null
cmd power set-adaptive-power-saver-enabled true 2>/dev/null
cmd settings delete global background_process_limit 2>/dev/null
cmd settings delete global cached_apps_freezer 2>/dev/null
cmd device_config delete activity_manager_native_boot use_freezer 2>/dev/null
cmd device_config delete activity_manager max_cached_processes 2>/dev/null
cmd device_config delete activity_manager high_res_task_snapshots 2>/dev/null
cmd device_config delete activity_manager use_compaction 2>/dev/null
cmd settings delete global activity_starts_logging_enabled 2>/dev/null
cmd settings delete global wifi_verbose_logging_enabled 2>/dev/null
cmd settings delete global bluetooth_verbose_logging_enabled 2>/dev/null
cmd settings delete global wifi_scan_throttle_enabled 2>/dev/null
