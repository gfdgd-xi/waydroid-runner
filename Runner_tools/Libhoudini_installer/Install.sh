#!/bin/bash
CUR_SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
cp ${CUR_SCRIPT_DIR}/houdini-install.tar.xz -d /tmp
cd /tmp
tar -xvf houdini-install.tar.xz
cd houdini-install
python3 houdini-install.py
sudo python3 houdini-prop.py
sudo rm -f /var/lib/waydroid/overlay/system/bin/resetprop # 删掉多放的resetprop防止magisk不识别
rm -rf ../houdini-install
rm ../houdini-install.tar.xz
