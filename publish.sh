#!/bin/bash
# Fa.Pro Skill 发布脚本
# 运行前请确保已安装 gh (GitHub CLI)

echo "🚀 Fa.Pro Skill 发布脚本"
echo "========================"

# 检查 gh 是否安装
if ! command -v gh &> /dev/null; then
    echo "❌ GitHub CLI (gh) 未安装"
    echo "请先运行: brew install gh"
    exit 1
fi

# 检查是否已登录
if ! gh auth status &> /dev/null; then
    echo "🔐 需要登录 GitHub"
    echo "请运行: gh auth login"
    echo "按提示完成登录后再运行此脚本"
    exit 1
fi

# 进入项目目录
cd /Users/ai-innopower/.openclaw-autoclaw/workspace/huanzhi-fa-skill-pro

echo "📦 检查文件..."
if [ ! -f "SKILL.md" ]; then
    echo "❌ SKILL.md 不存在"
    exit 1
fi

if [ ! -f "README.md" ]; then
    echo "❌ README.md 不存在"
    exit 1
fi

echo "✅ 文件检查通过"

# 创建远程仓库
echo ""
echo "📤 创建 GitHub 仓库..."
read -p "仓库名 (默认: fa-pro-skill): " repo_name
repo_name=${repo_name:-fa-pro-skill}

read -p "是否公开仓库? (y/n, 默认: y): " is_public
if [ "$is_public" = "n" ]; then
    visibility="--private"
else
    visibility="--public"
fi

gh repo create huanzhi-ai/$repo_name $visibility --source=. --remote=origin --push

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ 仓库创建成功!"
    echo "📎 仓库地址: https://github.com/huanzhi-ai/$repo_name"
    echo ""
    echo "📋 发布到 ClawHub:"
    echo "   1. 访问 https://clawhub.com"
    echo "   2. 点击 Submit Skill"
    echo "   3. 填写信息:"
    echo "      - Name: fa-pro-lite"
    echo "      - Repository: https://github.com/huanzhi-ai/$repo_name"
    echo "      - Description: 创始人融资顾问 Lite 版"
    echo "      - Category: Business"
    echo "   4. 提交审核"
    echo ""
    echo "🎉 完成!"
else
    echo "❌ 仓库创建失败，请检查错误信息"
fi
