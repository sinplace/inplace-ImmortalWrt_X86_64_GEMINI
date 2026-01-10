#!/bin/bash
# Description: OpenWrt DIY script part 1 (Before Update feeds)

# 1. 添加 OpenClash 源 (ImmortalWrt 唯独缺这个)
echo 'src-git openclash https://github.com/vernesong/OpenClash.git' >>feeds.conf.default

# 2. 确保使用 ImmortalWrt 的 packages (默认配置可能会指向原版 OpenWrt)
# 这一步通常在 workflow 环境变量里控制，但这里可以做个保险
# (此处保持简洁，主要依赖 workflow 设置)
