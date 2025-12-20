#!/bin/bash

# GitHub仓库设置脚本
# 使用方法: ./setup_github.sh <your-github-username> <repository-name>

if [ -z "$1" ] || [ -z "$2" ]; then
    echo "使用方法: ./setup_github.sh <your-github-username> <repository-name>"
    echo "示例: ./setup_github.sh yourusername 3d-monster-hand-tracking"
    exit 1
fi

GITHUB_USER=$1
REPO_NAME=$2

echo "正在设置GitHub仓库..."
echo "仓库名称: $REPO_NAME"
echo "GitHub用户名: $GITHUB_USER"

# 添加远程仓库
git remote add origin https://github.com/$GITHUB_USER/$REPO_NAME.git 2>/dev/null || \
git remote set-url origin https://github.com/$GITHUB_USER/$REPO_NAME.git

echo ""
echo "✅ 远程仓库已配置"
echo ""
echo "⚠️  请先在GitHub上创建仓库: https://github.com/new"
echo "   仓库名称: $REPO_NAME"
echo "   不要初始化README、.gitignore或license"
echo ""
read -p "按Enter键继续推送代码到GitHub..."

# 推送代码
git push -u origin main

echo ""
echo "✅ 代码已推送到GitHub!"
echo "   查看仓库: https://github.com/$GITHUB_USER/$REPO_NAME"



