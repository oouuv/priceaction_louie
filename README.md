# 价格行为 - 在线书站

## Windows 快速启动

### 方式一：零依赖直接看（最简单）

双击打开 `site/index.html`，直接在浏览器里看完整网站。

> 如果图片/样式不显示，用方式二。

### 方式二：本地预览服务器（推荐）

```
双击运行 setup.bat → 选择 1 → 浏览器打开 http://127.0.0.1:8000
```

前提：已安装 Python 3.11+

### 方式三：可修改重新导出

```
双击运行 setup.bat → 选择 2 → 自动重新导出 + 启动预览
```

前提：已安装 Python 3.11+，会自动安装 minerupress

## 项目结构

```
price_action_book/
├── book.yml          # 章节配置
├── mkdocs.yml        # 站点配置
├── setup.bat         # Windows 一键启动
├── docs/
│   ├── chapters/     # 8 个章节 Markdown
│   └── images/       # 122 张图片
├── resources/        # MinerU 解析原始数据（重新导出需要）
└── site/             # 构建好的静态站点（可直接部署）
```

## macOS/Linux 快速启动

```bash
python3.11 -m venv .venv
source .venv/bin/activate
pip install mkdocs-material
mkdocs serve --dev-addr 127.0.0.1:8000
```
