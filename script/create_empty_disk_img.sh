#!/bin/bash

# 用法: ./create_disk_img.sh /path/to/output_dir
OUT_DIR="${1:-.}"          # 不传参数时默认当前目录
IMG_PATH="${OUT_DIR}/master.img"

# 确保目标目录存在
mkdir -p "$OUT_DIR"

# 先删旧文件，避免覆盖确认
rm -f "$IMG_PATH"

# 喂入 "1" 选择创建，其余提示用默认值
printf '1\n\n\n\n\n\n' | bximage -q -hd=16 -sectsize=512 -imgmode=flat "$IMG_PATH"