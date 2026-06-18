#!/bin/bash

# SmartCar VR Dataset Generator - Git 初始化脚本

echo "=== 初始化 Git 仓库 ==="

# 1. 初始化仓库
git init
echo "✓ Git 仓库已初始化"

# 2. 添加所有文件
git add .
echo "✓ 文件已暂存"

# 3. 首次提交
git commit -m "feat: 初始提交 - SmartCar VR Dataset Generator v5.2

- 基于逐飞 SmartCar VR V1.6 上位机改进
- 新增随机场景生成功能
- 新增真实图片显示
- 新增小车位置/角度随机偏移
- 支持 1500+ 张图片按需加载
- 完整的文档和使用说明"

echo "✓ 首次提交完成"

# 4. 创建主分支
git branch -M main
echo "✓ 主分支已创建"

echo ""
echo "=== 下一步操作 ==="
echo "1. 在 GitHub 创建仓库：https://github.com/new"
echo "2. 仓库名建议：SmartCar-VR-DatasetGenerator"
echo "3. 运行以下命令关联远程仓库："
echo ""
echo "   git remote add origin https://github.com/你的用户名/SmartCar-VR-DatasetGenerator.git"
echo "   git push -u origin main"
echo ""
echo "4. 如果 exe 文件太大（> 100MB），考虑使用 Git LFS："
echo ""
echo "   git lfs install"
echo "   git lfs track \"*.exe\""
echo "   git lfs track \"*.dll\""
echo "   git add .gitattributes"
echo "   git commit -m \"chore: 配置 Git LFS\""
echo "   git push"
echo ""
echo "完成！"
