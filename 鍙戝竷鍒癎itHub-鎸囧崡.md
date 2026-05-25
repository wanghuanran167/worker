# 📤 如何把本项目发布到 GitHub

第一次发开源项目？跟着做，约 10 分钟。

## 准备：确认没有敏感信息

本项目已配好 `.gitignore`，会自动忽略 `.env`（你的真实 key）和 `personas/`（人格数据）。
**发布前再确认一次**：项目里不应有填了真实 key 的 `.env` 文件。`.env.example` 是空模板，可以放心提交。

## 方法一：网页上传（最简单，不用装工具）

1. 注册并登录 [github.com](https://github.com)
2. 右上角 `+` → `New repository`
3. 填写：
   - **Repository name**：`nuwa-studio`
   - **Description**：`蒸馏任何人的思维，组成你的 AI 团队`
   - 选 **Public**（公开）
   - 不要勾选 "Add a README"（我们已经有了）
4. 创建后，在空仓库页面点 `uploading an existing file`
5. 把项目文件夹里的**所有内容**拖进去
   - ⚠ **不要**拖 `node_modules/` 文件夹
   - ⚠ 如果你本地有填了真实 key 的 `.env`，**不要**拖它
6. 下方填一句提交说明（如 `init`），点 `Commit changes`

完成！你的项目地址就是 `https://github.com/你的用户名/nuwa-studio`

## 方法二：命令行（会用 git 的话）

```bash
cd nuwa-studio
git init
git add .
git commit -m "init: 女娲 NÜWA Studio"
git branch -M main
git remote add origin https://github.com/你的用户名/nuwa-studio.git
git push -u origin main
```

> 因为有 `.gitignore`，`node_modules` 和 `.env` 会被自动跳过，不会上传。

## 发布后建议做的事

1. **改 README 里的占位**：把 `README.md` 和 `README.en.md` 里的 `你的用户名 / yourname` 换成你真实的 GitHub 用户名。
2. **加 Topics**：在仓库主页右侧 `About` 齿轮里，加上 `ai`、`llm`、`agent`、`persona`、`chinese` 等标签，方便别人搜到。
3. **加项目描述和官网**：同样在 `About` 里，填简介和你部署好的网站地址。
4. **传几张截图**：在 README 的合适位置插入工作室/办公室的截图，第一印象很重要。GitHub 支持直接把图片拖进 README 编辑框。
5. **发布 Release**：仓库 `Releases` → `Create a new release`，打个 `v1.0.0` 标签。

## 让别人能一键部署（可选加分项）

项目已带 `render.yaml`，你可以在 README 顶部加一个一键部署按钮：

```markdown
[![Deploy to Render](https://render.com/images/deploy-to-render-button.svg)](https://render.com/deploy?repo=https://github.com/你的用户名/nuwa-studio)
```

---

发布后把仓库链接发我，我可以帮你看 README 还有没有要润色的地方。
