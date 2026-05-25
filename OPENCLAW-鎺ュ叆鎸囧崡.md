# 🦞 把女娲蒸馏的人格接入 openclaw 本体

这份指南教你把女娲工作室蒸馏出的人格，喂进 [openclaw](https://github.com/openclaw/openclaw) 本体，从而吃到它全部的渠道能力（微信、Telegram、Slack、iMessage、语音唤醒等二十多个渠道）和工具能力（浏览器控制、定时任务、Canvas 等）。

**分工**：女娲工作室负责「造人格」，openclaw 负责「多渠道干活」。

---

## 一、理解 openclaw 的人格机制

openclaw 不用单一 system prompt，而是一套 **bootstrap 文件**架构。每个 agent 有自己的 workspace 目录，里面的 `.md` 文件按顺序加载、拼成该 agent 的 system prompt。

核心文件（女娲已帮你生成前三个）：

| 文件 | 作用 | 谁生成 |
|------|------|--------|
| `SOUL.md` | **人格核心**——性格、思考方式、表达风格、边界。最重要，优先注入。 | 女娲导出 ✅ |
| `IDENTITY.md` | 身份元数据——名字、来源、性质。被问"你是谁"时引用。 | 女娲导出 ✅ |
| `BOUNDARIES.md` | 诚实边界——这面镜子的局限。 | 女娲导出 ✅ |
| `USER.md` | 关于你（使用者）的信息——偏好、背景、沟通风格。 | 你自己写（可选） |
| `MEMORY.md` | 跨会话的长期记忆，openclaw 自动累积。 | openclaw 维护 |

> openclaw 官方建议 SOUL.md 聚焦简洁（约 200-500 字），过长会吃掉 token 预算、产生互相矛盾的指令。女娲导出的 SOUL.md 已按此规范裁剪到核心心智模型和表达 DNA。

---

## 二、操作步骤

### 第 1 步：安装 openclaw
按官方文档安装（推荐 macOS/Linux，Windows 用 WSL2）：
```bash
# 参考 https://github.com/openclaw/openclaw 的 Getting Started
npx openclaw onboard
```
onboarding 向导会带你配置 gateway、workspace、渠道。

### 第 2 步：在女娲工作室导出人格
1. 蒸馏出一个人格后，在档案页点 **🦞 导出到 openclaw**
2. 浏览器会下载 4 个文件：`SOUL.md`、`IDENTITY.md`、`BOUNDARIES.md`、`openclaw-persona-snippet.json`

### 第 3 步：放进 agent 的 workspace
找到（或新建）目标 agent 的 workspace 目录，把三个 `.md` 放进去：
```
~/.openclaw/agents/<你的agentId>/workspace/
  ├── SOUL.md
  ├── IDENTITY.md
  └── BOUNDARIES.md
```
> agentId 是你在 openclaw 里给这个 agent 起的标识。新建 agent 见 openclaw 的多 agent 路由文档。

### 第 4 步：在 openclaw.json 引用人格
打开 openclaw 的配置（通常 `~/.openclaw/openclaw.json`），在对应 agent 配置下加上 persona 块（参考下载的 snippet）：
```json
{
  "agents": {
    "<你的agentId>": {
      "workspace": "~/.openclaw/agents/<你的agentId>/workspace",
      "persona": {
        "soul": "SOUL.md",
        "identity": "IDENTITY.md"
      }
    }
  }
}
```
> persona 块把文件映射到角色，路径相对 workspace。文件不存在会被静默跳过，所以路径要对。
> BOUNDARIES.md 可作为额外 bootstrap，或把内容并入 SOUL.md 末尾。

### 第 5 步：预览并启动
```bash
# 预览拼好的完整 system prompt，确认人格已生效
openclaw agent prompt

# 启动
openclaw start
```

### 第 6 步：接渠道
人格生效后，把这个 agent 路由到你要的渠道。比如 Telegram，按 openclaw 的渠道文档配置 bot token，把入站消息路由到这个 agent——它就会用蒸馏的人格在 Telegram 上回复。微信、Slack、iMessage 等同理，这些是 openclaw 原生支持的。

---

## 三、多人格 = 多 agent

女娲的「协同」是在单进程里串多个人格。在 openclaw 里，更自然的做法是**每个人格一个 agent**，用它的多 agent 路由把不同渠道/联系人路由到不同人格。例如：
- 工作群 → 「你的高效工作人格」agent
- 私聊 → 「你自己」agent

每个 agent 各有 workspace 和 SOUL.md，互相隔离。

---

## 四、常见问题

**Q：人格没生效 / 还是默认语气？**
跑 `openclaw agent prompt` 看 SOUL.md 有没有被注入。多半是路径不对或 persona 块没引用。

**Q：SOUL.md 会不会太长？**
女娲已裁剪。若你手动加了很多内容导致超限，openclaw 会按 `bootstrapMaxChars`（默认 12000）截断。保持精简。

**Q：能动态换人格吗？**
能。openclaw 有 `agent:bootstrap` 钩子可在运行时替换 SOUL.md。进阶用法见其文档。

**Q：女娲工作室和 openclaw 必须二选一吗？**
不必。推荐组合：女娲造人格 + 导出 → openclaw 多渠道运行。女娲也保留了自己的轻量 Telegram 渠道，简单场景直接用女娲即可，不必上 openclaw。

---

## 五、安全提醒

- openclaw 跑 `openclaw doctor` 可检查有风险的 DM 策略配置，接入渠道前先查。
- 暴露 gateway 到公网前务必读 openclaw 的安全文档。
- 用真人人格在真实渠道自动回复，确保对方知情或你有正当理由——别拿别人的人格冒充本人。

---

*方法论：alchaincyf/nuwa-skill · openclaw 配置依据其官方文档。openclaw 持续迭代，若配置字段有出入，以其最新文档为准。*
