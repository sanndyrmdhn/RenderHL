#!/system/bin/sh

echo "-------------------------------------------------------------"
echo "         RenderHL Vulkan (NoRoot)"
echo "-------------------------------------------------------------"
echo ""
echo "Created By : sanndyrmdhn"
echo ""
sleep 1
echo "Applying Universal Rendering Tweaks..."

# Rendering & GPU (Vulkan)
setprop debug.hwui.renderer skiavk
setprop debug.renderengine.backend skiavkthreaded
setprop debug.hwui.shadow.renderer skiavk
setprop debug.egl.profiler 0
setprop debug.egl.force_msaa false
setprop debug.egl.force_fxaa false
setprop debug.egl.force_taa false
setprop debug.hwui.show_dirty_regions false
setprop debug.hwui.use_buffer_age true
setprop debug.hwui.skip_empty_damage true
setprop debug.hwui.skia_tracing_enabled false
setprop debug.hwui.trace_gpu_resources false
setprop debug.skia.threaded_mode true
setprop debug.graphics.game_default_frame_rate.disabled true
setprop debug.sf.enable_transaction_tracing false
setprop debug.sf.enable_adpf_cpu_hint true

echo "Applying Memory & Activity Tweaks..."
cmd settings put global background_process_limit -1
cmd settings put global cached_apps_freezer enabled
cmd device_config put activity_manager_native_boot use_freezer true
cmd device_config put activity_manager max_cached_processes 32
cmd device_config put activity_manager high_res_task_snapshots false
cmd device_config put activity_manager use_compaction true

echo "Disabling Unnecessary Logging & Tracing..."
cmd activity clear-debug-app 2>/dev/null
cmd activity clear-exit-info 2>/dev/null
cmd activity clear-watch-heap all 2>/dev/null
cmd blob_store clear-all-blobs 2>/dev/null
cmd blob_store clear-all-sessions 2>/dev/null
dumpsys media.metrics --clear 2>/dev/null
dumpsys procstats --clear 2>/dev/null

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

echo "Successfully applied RenderHL Vulkan tweaks."
echo "Note: setprop tweaks reset on reboot; settings/device_config tweaks persist."
