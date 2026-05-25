# 贡献指南

感谢你对女娲 NÜWA Studio 的兴趣！

## 如何贡献

1. Fork 本仓库
2. 创建特性分支：`git checkout -b feature/你的功能`
3. 提交改动：`git commit -m "feat: 描述你的改动"`
4. 推送分支：`git push origin feature/你的功能`
5. 提交 Pull Request

## 本地开发

```bash
npm install
cp .env.example .env   # 填入测试用的 key
npm run dev            # 带 --watch 自动重启
```

## 代码约定

- 后端 CommonJS，前端原生 JS（无构建步骤），保持零额外运行时依赖的轻量风格
- 新增 AI 供应商：在 `server/providers.js` 的 `PROVIDER_META` 注册并实现对应协议分支
- 新增渠道：在 `server/channels/` 下新建模块，参考 `telegram.js`
- 提交信息建议用 [Conventional Commits](https://www.conventionalcommits.org)（feat / fix / docs / refactor 等）

## 提 Issue

- **Bug**：附上复现步骤、报错日志、Node 版本、操作系统
- **功能建议**：说明使用场景和你期望的效果

## 伦理底线

涉及蒸馏真人的功能，PR 需确保不削弱 README 中的隐私与伦理边界。不接受用于骚扰、欺诈、伪造身份的功能。

## 行为准则

请保持友善、尊重。对人对事就事论事。
