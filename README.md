<div align="center">

# 🦞 女娲 · NÜWA Studio

**蒸馏任何人的思维方式，组成一支替你干活的 AI 团队。一个人，一家公司。**

*Distill how anyone thinks — mental models, decision heuristics, expression DNA — and put them to work as your personal AI team.*

[![License: MIT](https://img.shields.io/badge/License-MIT-3ad8ff.svg)](./LICENSE)
[![Node](https://img.shields.io/badge/Node-%3E%3D18-4a7dff.svg)](https://nodejs.org)
![Status](https://img.shields.io/badge/status-beta-9b7bff.svg)

中文 · [English](./README.en.md)

[功能](#-功能) · [快速开始](#-快速开始) · [部署](#-部署成网站) · [架构](#-架构) · [致谢](#-致谢)

</div>

---

## 这是什么

女娲是一个本地优先的 AI 工作台。它做两件事，并把它们连起来：

1. **蒸馏**任何人的思维方式——基于公开信息，或你上传的聊天记录、文章、笔记，提炼出此人的心智模型、决策启发式、表达 DNA 和工作流，生成一份「思维档案」。
2. **干活**——把这份档案装载到任意 AI 上（OpenAI / Claude / DeepSeek / Gemini / 本地 Ollama），让它用这个人的思维和语气替你写作、回消息、做判断；多个蒸馏人格还能在一间「虚拟办公室」里协同工作。

一句话：**你的 AI 公司，员工是你蒸馏出来的任何人。**

> 这里造出的不是人，是一面镜子。镜子，非其人。

## ✨ 功能

- 🧠 **双模式蒸馏** — 联网蒸馏公开人物，或上传资料蒸馏身边的人 / 你自己
- 🔌 **绑定任意 AI** — OpenAI、Claude、DeepSeek、Gemini、本地 Ollama，统一接口，Node 端调用无 CORS 问题
- ⚡ **装载人格派活** — 人格与模型解耦，任意组合，让 AI 用某人的思维干具体的活
- 🏢 **虚拟办公室** — 实时看到每个人格此刻在做什么：发呆 / 思考 / 干活 / 回消息，支持上传虚拟形象
- 🤝 **多人格协同** — 出点子 → 执行 → 批评 → 修订，多个人格围绕一个任务接力
- 💬 **渠道接入** — Telegram、微信（企业微信/公众号 webhook + 个人号 wechaty）
- 🦞 **导出到 openclaw** — 一键生成 SOUL.md 等，接入 openclaw 生态
- 🔑 **自带 Key 模式** — 访问者填自己的 API key，存在本地浏览器，适合公开分享

## 🚀 快速开始

需要 [Node.js](https://nodejs.org) 18+。

```bash
git clone https://github.com/你的用户名/nuwa-studio.git
cd nuwa-studio
npm install
cp .env.example .env   # 填入你的 API key（只填用得到的）
npm start
```

打开 `http://localhost:8788`：

- `/` — 落地页门面
- `/app` — 工作室本体（蒸馏、派活、协同、监控等全部功能）

> 零成本试用：装 [Ollama](https://ollama.com) 跑本地模型，无需任何 key。

## 🌐 部署成网站

想发链接给别人用？见详细教程：

- [国内云服务器部署](./部署到国内云-教程.md)（支付宝/微信支付，无需国际信用卡，含一键脚本 `deploy-cn.sh`）
- [海外平台部署](./部署成网站-教程.md)（Railway / Render，含 `render.yaml`）

本项目默认采用「访问者自带 key」模式——分享给别人时，对方填自己的 key，你不承担 AI 调用费，只付服务器托管。

## 🏗 架构

```
nuwa-studio/
├── server/
│   ├── index.js          # Express 主服务 + SSE 实时进度
│   ├── providers.js      # 五家 AI 的统一调用层
│   ├── personas.js       # 蒸馏逻辑 + 人格库 + 人格编译 + openclaw 导出
│   ├── orchestrator.js   # 多人格协同编排
│   ├── activity.js       # 全局活动总线（虚拟办公室数据源）
│   └── channels/
│       ├── telegram.js   # Telegram 渠道
│       └── wechat.js     # 微信渠道
├── public/
│   ├── index.html        # 落地页门面
│   └── app.html          # 工作室本体
├── personas/             # 蒸馏出的人格（JSON 落盘）
└── *.md                  # 部署 / 接入文档
```

**为什么要后端**：浏览器直连第三方 AI 的 API 会被 CORS 拦截。所有 AI 调用从 Node 端发出，绕过限制——这是它能「绑任意 API」的关键。

技术栈：Node.js + Express（后端），原生 HTML/CSS/JS（前端，无构建步骤）。除 express 外零运行时依赖。

## 🤝 贡献

欢迎 issue 和 PR。详见 [CONTRIBUTING.md](./CONTRIBUTING.md)。

## ⚖️ 边界与伦理

- 蒸馏在世真人涉及隐私与人格权，请确保你有正当理由使用对方的公开信息或材料；蒸馏自己最无负担。
- 不要用蒸馏出的人格冒充真人行事或误导他人。
- 人格是「镜子」，帮你换个视角，不替代真人的判断与创造，也不代表被蒸馏者的真实立场。
- 严禁用于骚扰、欺诈、伪造身份等用途。

## 🙏 致谢

- 蒸馏方法论致敬 [alchaincyf/nuwa-skill](https://github.com/alchaincyf/nuwa-skill)（MIT）。
- 渠道与人格接入参考了 [openclaw](https://github.com/openclaw/openclaw) 的设计思路。

## 📄 协议

[MIT](./LICENSE)

<div align="center">
<sub>造出的不是人，是一面镜子。</sub>
</div>
