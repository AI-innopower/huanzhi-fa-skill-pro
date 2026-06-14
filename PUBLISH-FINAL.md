# Fa.Pro Skill 发布指南 v1.0

> Lite 版免费发布 → Pro 版私域付费

---

## 📦 仓库结构

```
huanzhi-fa-skill-pro/
├── SKILL.md              # ⭐ Lite 版（发布到 Skill Store）
├── SKILL-PRO.md          # Pro 版完整功能（备份）
├── README.md             # 产品介绍 + 版本对比
├── package.json          # 元数据
├── LICENSE               # MIT 许可证
├── INSTALL.md            # 安装说明
├── PUBLISH.md            # 发布步骤
├── UPGRADE.md            # 转化路径设计
└── .git/                 # Git 仓库
```

---

## 🚀 发布步骤

### 步骤1：登录 GitHub

```bash
gh auth login
```

按提示：
- 选择 `GitHub.com`
- 选择 `HTTPS` 或 `SSH`
- 浏览器授权

### 步骤2：创建远程仓库

```bash
cd /Users/ai-innopower/.openclaw-autoclaw/workspace/huanzhi-fa-skill-pro
gh repo create huanzhi-ai/fa-pro-skill --public --source=. --remote=origin --push
```

或者创建私有仓库：
```bash
gh repo create huanzhi-ai/fa-pro-skill --private --source=. --remote=origin --push
```

### 步骤3：提交到 Skill Store

**方式A：ClawHub（推荐）**

1. 访问 https://clawhub.com
2. 注册/登录账号
3. 点击 "Submit Skill"
4. 填写信息：
   - **Name**: fa-pro-lite
   - **Repository**: https://github.com/huanzhi-ai/fa-pro-skill
   - **Description**: 创始人融资顾问 Lite 版 - 免费体验，可升级 Pro
   - **Category**: Business
   - **Tags**: startup, funding, founder, free
   - **Pricing**: Free

**方式B：Skills CLI（测试用）**

```bash
# 本地测试
npx skills add ./huanzhi-fa-skill-pro --local

# 测试触发词是否正常工作
# 在 OpenClaw 中输入："我要融资"
```

### 步骤4：设置私域转化

1. **创建微信/企业微信账号**
   - 建议用企业微信（更专业）
   - 设置自动回复

2. **配置自动回复话术**
   ```
   欢迎语：
   "你好！我是 Fa.Pro 融资顾问。
   
   你是想了解：
   1️⃣ 升级 Pro 版
   2️⃣ 免费融资诊断
   3️⃣ 其他问题
   
   请回复数字"
   ```

3. **准备支付二维码**
   - 微信收款码
   - 支付宝收款码
   - 建议用个人收款码（前期）

---

## 💰 定价策略

### Lite 版（Skill Store 免费）
- **价格**: 免费
- **功能**: 融资诊断（基础）+ 黑话解读 + 情绪支持（基础）
- **目的**: 获客、建立信任

### Pro 版（私域付费）
- **轻量版**: ¥99/月
- **专业版**: ¥299/月 ⭐主推
- **尊享版**: ¥999/季度
- **首月体验价**: ¥149（限时5折）

### 企业版（B端）
- **团队版**: ¥1999/月（5账号）
- **企业版**: ¥4999/月（无限账号 + API）

---

## 📈 转化路径

```
Skill Store (Lite 免费)
    ↓
用户安装并使用
    ↓
体验基础功能
    ↓
触发"升级Pro" 或 遇到功能限制
    ↓
引导添加微信
    ↓
深度沟通 + 支付 ¥149
    ↓
开通 Pro 版（私域交付）
    ↓
续费/转介绍
```

**转化率目标**:
- Lite → 添加微信: >30%
- 微信 → 付费: >20%
- 月复购率: >60%

---

## 📝 推广话术

### Skill Store 描述

```
Fa.Pro Lite - 创始人融资顾问免费版

为你的融资之路提供智能支持：
✅ 融资诊断 - 3分钟快检准备度
✅ 黑话解读 - 看懂投资人潜台词
✅ 情绪支持 - 焦虑时有人陪聊

免费体验，可升级 Pro 版获取：
🏥 深度融资诊断 + 行动计划
📝 BP打磨器 + 财务模型
🎯 投资人精准匹配
🛡️ TS条款逐条分析
💚 24小时创始人急救室

Pro 版价格：¥99-299/月
首月体验价：¥149

输入"升级Pro" 了解更多
```

### 即刻/小红书推广

```
做了个免费的融资工具 Fa.Pro Lite

可以帮你：
✓ 快速诊断融资准备度
✓ 解读投资人说的黑话
✓ 焦虑时陪你聊聊

完全免费，在 OpenClaw Skill Store 搜"Fa.Pro"就能用

想要深度支持（BP优化、TS分析、投资人匹配）可以升级 Pro 版
首月体验价 ¥149

创始人融资路上，至少有个懂行的陪着
```

---

## ✅ 发布前检查清单

- [ ] GitHub 仓库已创建并推送
- [ ] README.md 完整（含版本对比）
- [ ] SKILL.md 是 Lite 版（不是完整版）
- [ ] package.json 元数据正确
- [ ] 微信/企业微信账号已创建
- [ ] 自动回复话术已配置
- [ ] 支付二维码已准备
- [ ] UPGRADE.md 转化路径已测试
- [ ] ClawHub 提交信息已准备

---

## 📊 发布后监控

### 每日检查
- [ ] Skill Store 下载量
- [ ] 微信添加人数
- [ ] 付费转化数
- [ ] 用户反馈

### 每周复盘
- [ ] 转化率分析
- [ ] 用户痛点收集
- [ ] 内容优化
- [ ] 推广渠道效果

---

## 🆘 常见问题

**Q: Lite 版和 Pro 版怎么区分？**
A: Lite 版在 Skill Store 免费下载，功能有限制。Pro 版通过私域付费开通，功能完整。

**Q: 用户怎么知道可以升级？**
A: SKILL.md 中植入了多处转化提示，用户输入"升级Pro"即可获取详情。

**Q: 怎么防止用户直接用 Lite 版就够了？**
A: Lite 版只提供基础功能，深度需求（BP/TS/投资人匹配）必须升级 Pro。

**Q: 企业版怎么卖？**
B: 主动接触 FA 机构和孵化器，提供团队授权。

---

## 🎯 成功指标

### 第一个月
- Lite 下载量: >100
- 微信添加: >30
- 付费用户: >10
- 收入: >¥1500

### 第三个月
- Lite 下载量: >500
- 付费用户: >50
- 月收入: >¥10000
- 复购率: >60%

---

**准备好发布了吗？开始吧！** 🚀
