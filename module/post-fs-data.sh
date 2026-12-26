#!/system/bin/sh
MODDIR=${0%/*}
BUSYBOX=
MAGISK_PATH=$(magisk --path 2>/dev/null)
for cand in \
  /data/adb/ksu/bin/busybox \
  "${MAGISK_PATH:+$MAGISK_PATH/.magisk/busybox/busybox}" \
  /data/adb/magisk/busybox; do
  if [ -n "$cand" ] && [ -x "$cand" ] && "$cand" true >/dev/null 2>&1; then
    BUSYBOX="$cand"
    break
  fi
done
# post-fs-data is blocking: detach the watchdog and all inherited stdio.
if [ -n "$BUSYBOX" ]; then
  export ASH_STANDALONE=1
  "$BUSYBOX" nohup "$BUSYBOX" sh "$MODDIR/watchdog.sh" </dev/null >/dev/null 2>&1 &
else
  nohup /system/bin/sh "$MODDIR/watchdog.sh" </dev/null >/dev/null 2>&1 &
fi
