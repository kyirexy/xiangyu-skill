# 配置指南

## 获取 API Key

### 方式一：在线注册

1. 访问 https://xiangyu-slides.com
2. 点击"注册"按钮
3. 输入邮箱和密码
4. 获取 API Key

### 方式二：本地开发

如果你想在本地运行服务：

```bash
# 1. 克隆项目
git clone https://github.com/kyirexy/xiangyu-skill.git

# 2. 进入目录
cd xiangyu-skill/frontend-slides-app

# 3. 安装依赖
npm install

# 4. 启动服务
npm start
```

服务启动后访问 http://localhost:3007

## 配置 API Key

### 环境变量（推荐）

```bash
# Linux/Mac
export XIANGYU_API_URL="http://localhost:3007"
export XIANGYU_API_KEY="xy_your-api-key"

# Windows PowerShell
$env:XIANGYU_API_URL="http://localhost:3007"
$env:XIANGYU_API_KEY="xy_your-api-key"
```

### 配置文件

在项目根目录创建 `.xiangyu-slides/config.json`:

```json
{
  "api_url": "http://localhost:3007",
  "api_key": "xy_your-api-key"
}
```

## 使用示例

### 注册新账号

```bash
curl -X POST http://localhost:3007/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"your@email.com","password":"password123"}'
```

### 登录

```bash
curl -X POST http://localhost:3007/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"your@email.com","password":"password123"}'
```

### 生成演示文稿

```bash
curl -X POST http://localhost:3007/api/generate \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer xy_your-api-key" \
  -d '{"topic":"后羿射日","purpose":"teaching","length":"medium","style":"bold-signal"}'
```

### 查看使用统计

```bash
curl http://localhost:3007/api/auth/me \
  -H "Authorization: Bearer xy_your-api-key"
```

## 常见问题

### Q: API 返回 401 错误
A: 检查 API Key 是否正确，确保没有多余空格

### Q: 限额超限
A: 免费版每月 10 次，需升级到付费版解除限制

### Q: 如何升级到付费版
A: 访问 https://xiangyu-slides.com/pricing

### Q: 本地服务需要 MiniMax API Key 吗？
A: 需要在环境变量中设置 MINIMAX_API_KEY
