# LinkedIn AI News Bot

Automated LinkedIn posting system that generates and posts daily AI news digests with proper formatting.

## Features

- 🤖 **Daily AI News Digest** - Automatically fetches latest AI news via Tavily API
- 📋 **Formatted Posts** - Uses emoji numbers (1️⃣ 2️⃣ 3️⃣) and 🔗 for links
- 🖼️ **Auto Image Generation** - Creates promotional images with "cr" logo
- ⏰ **Cron Scheduled** - Runs daily at 01:30 UTC (news) and 01:35 UTC (post)
- 📱 **LinkedIn Optimized** - Short, punchy summaries for mobile rendering

## Quick Start

1. Clone this repo
2. Copy `.env.example` to `.env` and add your API keys
3. Run `./scripts/daily-ai-news.sh --preview` to test

## Post Format

```
🤖 Daily AI News Digest - May 03, 2026

1️⃣ **Title Here**  
Summary text here.  
🔗 https://example.com

2️⃣ **Title Here**  
Summary text here.  
🔗 https://example.com

3️⃣ **Title Here**  
Summary text here.  
🔗 https://example.com

#AI #ArtificialIntelligence #MachineLearning #TechNews
```

## License

MIT License
