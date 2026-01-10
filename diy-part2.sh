#!/bin/bash
# Description: OpenWrt DIY script part 2 (After Update feeds)

# 1. 修改默认 IP 为 192.168.10.1
sed -i 's/192.168.1.1/192.168.10.1/g' package/base-files/files/bin/config_generate

# 2. 修改默认密码为 root (避免刷机后因为无密码无法 SSH)
sed -i 's/root:::0:99999:7:::/root:$1$wX3\/kYQ0$2t6.k.8n.\/.:0:0:99999:7:::/g' package/base-files/files/etc/shadow

# 3. 【核心修复】固定网口映射 (解决 x86 网口乱序问题)
# 许多工控机 eth0 是 WAN，这里我们强制把所有网口都桥接到 LAN，保证你插任何口都能进后台
# 等进了后台你再手动分配 WAN 口。
sed -i 's/device eth0/device eth0 eth1 eth2 eth3 eth4 eth5/g' package/base-files/files/etc/board.d/99-default_network
# 如果上面这行不生效，使用暴力法将 LAN 口设置为 eth0, eth1, eth2...
sed -i "s/set network.lan.ifname='eth0'/set network.lan.ifname='eth0 eth1 eth2 eth3'/g" package/base-files/files/bin/config_generate

# 4. 调整 x86 分区大小 (配合 .config 使用)
sed -i 's/CONFIG_TARGET_ROOTFS_PARTSIZE=104/CONFIG_TARGET_ROOTFS_PARTSIZE=1024/g' .config
