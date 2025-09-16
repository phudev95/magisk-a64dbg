#!/bin/sh
MODPATH=${0%/*}
PATH=$PATH:/data/adb/ap/bin:/data/adb/magisk:/data/adb/ksu/bin

# log
exec 2> $MODPATH/logs/utils.log
set -x

function check_a64dbg_server_is_up() {
    [ ! -z "$1" ] && timeout="$1" || timeout=4
    counter=0

    while [ $counter -lt $timeout ]; do
        local result="$(busybox pgrep 'lldb-server')"
        if [ $result -gt 0 ]; then
            echo "[-] A64dbg server (lldb-server) is running... ✅"
            string="description=Automatically deploys and manages A64dbg server for remote debugging and reverse engineering on Android devices: ✅ (active)"
            break
        else
            echo "[-] Checking A64dbg server status: $counter"
            counter=$((counter + 1))
        fi
        sleep 1.5
    done

    if [ $counter -ge $timeout ]; then
        string="description=Automatically deploys and manages a64dbg server for remote debugging and reverse engineering on Android devices: ❌ (failed)"
    fi

    sed -i "s/^description=.*/$string/g" $MODPATH/module.prop
}

a64dbg_server() {
    # Detect architecture and set the appropriate server path
    ARCH=$(getprop ro.product.cpu.abi)
    case $ARCH in
        arm64*)
            SERVER_DIR="a64dbg-server-arm64"
            ;;
        armeabi*)
            SERVER_DIR="a64dbg-server-arm"
            ;;
        x86_64)
            SERVER_DIR="a64dbg-server-x86_64"
            ;;
        x86)
            SERVER_DIR="a64dbg-server-x86"
            ;;
        *) echo "[-] Unsupported architecture: $ARCH"; return 1 ;;
    esac

    LLDB_PATH="$MODPATH/system/bin/$SERVER_DIR/lldb-server"

    if [ ! -f "$LLDB_PATH" ]; then
        echo "[-] lldb-server not found at: $LLDB_PATH"
        return 1
    fi

    echo "[-] Starting A64dbg server for architecture: $ARCH"
    echo "[-] LLDB path: $LLDB_PATH"

    # Make sure lldb-server is executable
    chmod 755 "$LLDB_PATH"

    # Start lldb-server directly on port 30333
    cd "$MODPATH/system/bin/$SERVER_DIR"
    ./lldb-server platform --server --listen *:30333 &

    echo "[-] A64dbg lldb-server started with PID: $!"
    echo "[-] Server listening on port 30333"
}

wait_for_boot() {
  while true; do
    local result="$(getprop sys.boot_completed)"
    if [ $? -ne 0 ]; then
      exit 1
    elif [ "$result" = "1" ]; then
      break
    fi
    sleep 3
  done
}

#EOF
