# Claude Code Instructions

This repository contains AI skills for Claude Code.

## Skills

### xiangyu-slides

AI presentation generator skill.

**Trigger**: When user wants to create a presentation, PPT, or slide deck.

**Files**:
- `skills/xiangyu-slides/SKILL.md` - Main skill definition
- `skills/xiangyu-slides/scripts/generate-slides.sh` - Generator script
- `skills/xiangyu-slides/references/config.md` - Configuration guide

## Usage

When user says something like:
- "帮我做个 PPT"
- "生成一个演示文稿"
- "make a presentation about X"

Follow the SKILL.md instructions in `skills/xiangyu-slides/`.

## Development

To test locally:

1. Start the API server:
```bash
cd frontend-slides-app
npm install
npm start
```

2. Test the API:
```bash
curl -X POST http://localhost:3007/api/generate \
  -H "Content-Type: application/json" \
  -d '{"topic":"测试","purpose":"teaching","length":"short","style":"bold-signal"}'
```
