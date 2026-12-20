#!/bin/bash
set -e

# 确保 locales 存在；如果是桌面版可加上 fonts-noto-cjk，纯 CLI 用 fonts-wqy-microhei 或省略均可
apt-get update
apt-get install -y --no-install-recommends locales fonts-wqy-microhei

# 开启 en_US.UTF-8 与 zh_CN.UTF-8 / zh_CN.GBK
sed -i -E 's/^# *(en_US\.UTF-8|zh_CN\.UTF-8|zh_CN\.GBK)/\1/' /etc/locale.gen
locale-gen

# 默认区域语言保持英文 UTF-8，同时完整支持 zh_CN 字符解析
update-locale LANG=en_US.UTF-8 LANGUAGE=en_US:en

apt-get clean
rm -rf /var/lib/apt/lists/*
