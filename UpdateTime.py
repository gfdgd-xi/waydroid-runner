#!/usr/bin/env python3
# 更新构建时间
import os
import sys
import json
import platform
import datetime
programPath = os.path.split(os.path.realpath(__file__))[0]  # 返回 string
# 目标目录为打包后的 files 目录，默认为 dpkg-buildpackage 的打包目录
# 用法：UpdateTime.py [目标目录]
if len(sys.argv) >= 2:
    filesPath = sys.argv[1]
else:
    filesPath = f"{programPath}/debian/spark-waydroid-runner/opt/apps/spark-waydroid-runner/files"
with open(f"{filesPath}/information.json", "r") as file:
    info = json.loads(file.read())
info["Time"] = datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S") + " " + platform.platform()
with open(f"{filesPath}/information.json", "w") as file:
    file.write(json.dumps(info, ensure_ascii=False, indent=4))
