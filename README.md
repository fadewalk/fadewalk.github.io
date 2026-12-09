# 工程札记

个人站点门户：工程 / AI / 数据方向的学习笔记与开源项目入口。

站点用 **Hugo + [Oink](https://oink.pgsty.com/)** 构建，首页是 Oink 的 Landing 布局，默认 **paper（暖纸）** 配色，右上角外观菜单可切暗色或其它预设。

## 结构

```
hugo/                      # 源站（改这里）
  hugo.yaml                # 标题、菜单、paper 预设、字体栈
  data/home/zh.yaml        # 首页内容：区块顺序 + 每个条目的标题、日期、简介、链接
  assets/css/project.css   # 墨色按钮、暖光、指标带、卡片等站点自有样式
  assets/icons/mark.svg    # 站点图标（同 static/favicon.svg）
  content/_index.md        # 首页 front matter
index.html · css/ · js/    # 根目录是构建产物，不要手改
build.sh                   # 构建并同步到根目录
```

## 新增或修改条目

只改 `hugo/data/home/zh.yaml`：

- 条目按 `knowledge`（知识库）和 `projects`（项目与图集）两个 `cards` 区块分组；
- 区块顺序由文件顶部的 `sections` 数组决定；
- 每个条目写 `title` / `meta`（栏目 · 日期）/ `icon` / `desc` / `url`，口令站在 `meta` 里加 `🔒 口令站`。

## 构建与发布

```sh
./build.sh          # hugo 构建 + 同步产物到仓库根目录
git add -A && git commit -m "..." && git push
```

GitHub Pages 从 `main` 根目录发布，推送后即生效。`hugo/public/` 已在 `.gitignore` 中，不要提交。

## 收录的站点

按最后更新时间倒序：

| 日期 | 栏目 | 条目 | 地址 |
|------|------|------|------|
| 2026-12-08 | 知识库 | 数据分析笔记（口令站） | https://fadewalk.github.io/data-analysis-notes/ |
| 2026-12-07 | 知识库 | AI-Fundamentals 知识库 | https://fadewalk.github.io/AI-fundamentals/ |
| 2026-12-07 | 知识库 | 学习计划与笔记（口令站） | https://fadewalk.github.io/study/ |
| 2026-12-05 | 知识库 | AI Infra 可视化学习课程 | https://fadewalk.github.io/ai-infra-visual-course/ |
| 2026-12-01 | 项目 | 更夫 Gengfu | https://fadewalk.github.io/gengfu/ |
| 2026-11-27 | 项目 | KubeOsprey | https://fadewalk.github.io/kube-osprey/ |
| 2026-10-29 | 图集 | BK-Lite 架构图集 | https://fadewalk.github.io/bk-lite-architecture/ |
| 2026-10-27 | 项目 | Ops-CMDB | https://fadewalk.github.io/ops-cmdb/ |

> 旧的单文件 `index.html` 版首页、Foam / MkDocs 笔记模板都保留在 git 历史里（`gh-pages` 分支是旧的 MkDocs 部署，已不再使用）。
