# Fa.Pro Skill 发布指南

## 步骤1：登录 GitHub

在终端运行：
```bash
gh auth login
```

按提示选择：
- 选择 `GitHub.com`
- 选择 `HTTPS` 或 `SSH`
- 按提示在浏览器中授权

## 步骤2：创建 GitHub 仓库并推送

运行以下命令：

```bash
cd /Users/ai-innopower/.openclaw-autoclaw/workspace/huanzhi-fa-skill-pro

# 创建仓库（公开）
gh repo create huanzhi-ai/fa-pro-skill --public --source=. --remote=origin --push

# 或者创建私有仓库
# gh repo create huanzhi-ai/fa-pro-skill --private --source=. --remote=origin --push
```

## 步骤3：发布到 Skill Store

目前 OpenClaw Skill Store 的发布方式：

### 方式A：通过 Skills CLI 提交（推荐）

```bash
# 确保 skill 在本地可用
npx skills add ./huanzhi-fa-skill-pro --local

# 测试是否正常工作
# 然后在 OpenClaw 中尝试触发："我要融资"
```

### 方式B：提交到 ClawHub（官方商店）

访问 https://clawhub.com 并提交你的 skill：

1. 注册/登录 ClawHub 账号
2. 点击 "Submit Skill"
3. 填写信息：
   - Name: fa-pro-skill
   - Repository: https://github.com/huanzhi-ai/fa-pro-skill
   - Description: 创始人融资顾问专业版
   - Category: Business
   - Tags: startup, funding, venture-capital, founder

### 方式C：社区技能列表（开源方式）

提交 PR 到社区维护的 awesome-claude-skills 列表：
https://github.com/ComposioHQ/awesome-claude-skills

## 步骤4：营销你的 Skill

发布后，在以下渠道推广：

1. **即刻** - 发布动态介绍 skill
2. **创业者群** - 分享免费诊断功能
3. **小红书** - 发布融资避坑指南
4. **公众号** - 写一篇详细介绍文章

## 安装命令（给用户）

发布后，用户可以通过以下方式安装：

```bash
# 通过 Skills CLI
npx skills add huanzhi-ai/fa-pro-skill

# 或者手动
npx skills add https://github.com/huanzhi-ai/fa-pro-skill
```

## 文件结构

```
huanzhi-fa-skill-pro/
├── SKILL.md          # 主技能文件 ✅
├── README.md         # 项目说明 ✅
├── package.json      # 元数据 ✅
├── LICENSE           # MIT 许可证 ✅
├── INSTALL.md        # 安装说明 ✅
└── .git/             # Git 仓库 ✅
```

---

## 下一步行动清单

- [ ] 运行 `gh auth login` 登录 GitHub
- [ ] 运行 `gh repo create` 创建远程仓库
- [ ] 访问 https://clawhub.com 提交 skill
- [ ] 在即刻/小红书/公众号推广
- [ ] 收集用户反馈并迭代

---

**需要我帮你执行这些步骤吗？** 🦞