# Xiangyu Skill

AI 技能库 - 为 Claude Code 提供强大的生产力工具。

## 技能列表

### xiangyu-slides

AI 演示文稿生成工具。

- 一键生成 HTML 演示文稿
- 12 种预设风格
- 支持自定义内容
- 响应式设计
- API Key 认证
- 使用次数限制

**使用场景**：
- "帮我做一个关于 AI 的 PPT"
- "生成一个教学演示文稿"
- "做一个《后羿射日》的幻灯片"

**文档**：[skills/xiangyu-slides/SKILL.md](skills/xiangyu-slides/SKILL.md)

## 快速开始

### 1. 获取 API Key

访问 https://xiangyu-slides.com 注册获取 API Key

### 2. 配置

```bash
# 设置环境变量
export XIANGYU_API_URL="https://api.xiangyu-slides.com"
export XIANGYU_API_KEY="xy_your-api-key"
```

或创建配置文件 `.xiangyu-slides/config.json`:

```json
{
  "api_url": "https://api.xiangyu-slides.com",
  "api_key": "xy_your-api-key"
}
```

### 3. 使用

在 Claude Code 中直接使用：

```
帮我做一个《后羿射日》的演示文稿
```

## 本地开发

如果你想本地运行服务：

```bash
# 1. 克隆仓库
git clone https://github.com/kyirexy/xiangyu-skill.git
cd xiangyu-skill

# 2. 安装依赖
cd frontend-slides-app
npm install

# 3. 配置 MiniMax API Key
export MINIMAX_API_KEY="your-minimax-api-key"

# 4. 启动服务
npm start
```

服务将在 http://localhost:3007 启动

## API 价格

| 方案 | 价格 | 限额 |
|------|------|------|
| 免费版 | ¥0 | 10 次/月 |
| 付费版 | ¥9.9/月 | 无限次 |

## 许可证

MIT License
