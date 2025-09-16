# MagiskA64Dbg

> [X64Dbg](https://gitee.com/geekneo/X64Dbg) is a GUI frontend project of A64Dbg, providing cross-platform debugging capabilities for Android, and iOS.

> [MagiskA64Dbg](https://github.com/phudev95/magisk-a64dbg) lets you run A64dbg's lidadbg-server on boot with [Magisk](https://github.com/topjohnwu/Magisk)

## Supported architectures

- `arm64`, `arm`, `x86`, `x86_64`

## Features

- Automatically starts A64dbg's lidadbg-server on boot
- Supports all Android architectures
- Easy control through Magisk/KernelSU/APatch
- Proper process management and monitoring

## Usage

1. Install the module through Magisk/KernelSU/APatch
2. The lidadbg-server will start automatically on boot
3. Connect from A64dbg using the device's IP address
4. Default port is typically used by A64dbg

## Uninstall

1. Open Magisk/KernelSU/APatch app
2. Find "MagiskA64Dbg" module in the modules list
3. Tap the remove/trash button
4. Reboot your device
5. The lidadbg-server process will be automatically stopped and cleaned up

## For issues and more information

Check the project repository for troubleshooting and updates
