# 张健 · Jian Zhang — Curriculum Vitae (LaTeX)

中英双语学术与技术简历（XeLaTeX 直出 PDF），通过 **GitHub Actions** 自动编译并托管至 **GitHub Pages**。

## 在线访问与固定直链

部署完成后（假设仓库名为 `cv`，GitHub 用户名为 `zhang2023-byte`）：

- **双语在线预览页**：`https://zhang2023-byte.github.io/cv/`（英文默认视图可加 `#en`）
- **中文 PDF 固定直链**：`https://zhang2023-byte.github.io/cv/cv_zh.pdf`
- **英文 PDF 固定直链**：`https://zhang2023-byte.github.io/cv/cv_en.pdf`

## 目录结构

```text
.
├── cvstyle.sty                     # 中英共享学术简历版式与宏定义
├── cv_zh.tex                       # 中文版简历源码 -> cv_zh.pdf
├── cv_en.tex                       # 英文版简历源码 -> cv_en.pdf
├── Makefile                        # 本地一键编译与站点打包脚本
├── site/index.html                 # GitHub Pages 在线预览与中英切换页面
└── .github/workflows/deploy-cv.yml # 自动编译 XeLaTeX 并发布至 GitHub Pages
```

## 本地编译

依赖 TeX Live / MacTeX（含 `xelatex`）：

```bash
# 编译中英双版 PDF (cv_zh.pdf, cv_en.pdf)
make

# 打包本地网页预览目录 (dist/)
make site

# 清理 LaTeX 编译中间文件
make clean
```

## GitHub Pages 首次启用说明

1. 将本仓库推送到 GitHub（`main` 分支）。
2. 打开 GitHub 仓库页面：**Settings → Pages → Build and deployment**。
3. 将 **Source** 选择为 **GitHub Actions**（若通过 `gh api` 自动启用则无需手动操作）。
4. 每次修改 `cv_zh.tex` 或 `cv_en.tex` 并 `git push` 后，GitHub Actions 会自动重新编译并更新在线 PDF。
