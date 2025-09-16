#!/system/bin/sh
MODPATH=${0%/*}
PATH=$PATH:/data/adb/ap/bin:/data/adb/magisk:/data/adb/ksu/bin

# log
exec 2> $MODPATH/logs/action.log
set -x

. $MODPATH/utils.sh

[ -f $MODPATH/disable ] && {
    echo "[-] A64dbg server is disabled"
    string="description=Automatically deploys and manages A64dbg server for remote debugging and reverse engineering on Android devices: ❌ (disabled)"
    sed -i "s/^description=.*/$string/g" $MODPATH/module.prop
    sleep 1
    exit 0
}

result="$(busybox pgrep 'lldb-server')"
if [ $result -gt 0 ]; then
    echo "[-] Stopping A64dbg server..."
    busybox kill -9 $result
else
    echo "[-] Starting A64dbg server..."
    a64dbg_server &
fi

sleep 1

check_a64dbg_server_is_up 1

#EOF
