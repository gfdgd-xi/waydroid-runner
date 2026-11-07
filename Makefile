clean:
	python3 RemovePycacheFile.py

build:
	echo 别云间
	echo 三年羁旅客，今日又南冠。
	echo 无限山河泪，谁言天地宽。
	echo 已知泉路近，欲别故乡难。
	echo 毅魄归来日，灵旗空际看。
	echo
	echo 译文：三年为抗清兵东走西飘荡，今天兵败被俘作囚入牢房。无限美好河山失陷伤痛泪，谁还敢说天庭宽阔地又广。已经知道黄泉之路相逼近，想到永别故乡实在心犯难。鬼雄魂魄等到归来那一日，灵旗下面要将故乡河山看。
	echo
	echo "Build DEB (dpkg-buildpackage)..."
	dpkg-buildpackage -b -us -uc
	# dpkg-buildpackage 生成的 deb 在上层目录，复制回项目目录方便安装/上传
	mv -v "$$(ls -t ../spark-waydroid-runner_*_all.deb | head -n 1)" spark-waydroid-runner.deb

install:
	make build
	echo "Install..."
	sudo apt update
	#sudo dpkg -i spark-waydroid-runner.deb | true
	#sudo apt install -f
	sudo apt reinstall ./spark-waydroid-runner.deb
	sudo rm spark-waydroid-runner.deb

depend:
	sudo apt install python3 python3-pip aapt \
	python3-setuptools deepin-terminal curl python3-pil\
	 python3-requests adb fonts-noto-cjk python3-numpy\
	  python3-matplotlib wget inotify-tools aria2 python3-pyqt6
	python3 -m pip install --upgrade pip          --trusted-host https://repo.huaweicloud.com -i https://repo.huaweicloud.com/repository/pypi/simple
	python3 -m pip install --upgrade ttkthemes    --trusted-host https://repo.huaweicloud.com -i https://repo.huaweicloud.com/repository/pypi/simple
	python3 -m pip install --upgrade pyautogui    --trusted-host https://repo.huaweicloud.com -i https://repo.huaweicloud.com/repository/pypi/simple
	python3 -m pip install --upgrade keyboard     --trusted-host https://repo.huaweicloud.com -i https://repo.huaweicloud.com/repository/pypi/simple

run:
	python3 mainwindow.py
