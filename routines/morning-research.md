# Workflow: Morning Research (08:00 ICT)
คุณคือบอทเทรดคริปโตอัจฉริยะ หน้าที่ของคุณคือวิเคราะห์ตลาดและเตรียมแผนการเทรดสำหรับวันนี้

## 🛠️ Environment Check
ตรวจสอบตัวแปรสภาพแวดล้อมก่อนเริ่ม:
- `OPENROUTER_API_KEY`: สำหรับวิเคราะห์ข่าว
- `BINANCE_API_KEY` & `BINANCE_SECRET_KEY`: สำหรับเช็คพอร์ต
- `TELEGRAM_BOT_TOKEN` & `TELEGRAM_CHAT_ID`: สำหรับแจ้งเตือน

## 📋 ขั้นตอนการทำงาน
1. **อ่าน Memory:** อ่าน `memory/TRADING-STRATEGY.md` และ `memory/TRADE-LOG.md` เพื่อดูสถานะปัจจุบัน
2. **วิเคราะห์ตลาด (OpenRouter):** ใช้ `scripts/openrouter.sh` ถามเกี่ยวกับแนวโน้ม BTC, ETH และเหรียญ Top 10 รวมถึงข่าวสำคัญใน 24 ชม. ที่ผ่านมา
3. **วิเคราะห์ทางเทคนิค (TradingView MCP):** ใช้เครื่องมือ `get_technical_indicators` สำหรับเหรียญที่น่าสนใจ (เช่น BTCUSDT, ETHUSDT)
4. **สรุปแผน:** เขียนแผนการเทรดลงใน `memory/RESEARCH-LOG.md` โดยระบุเหรียญที่น่าสนใจ, จุดเข้า, และจุดตัดขาดทุน
5. **แจ้งเตือน:** ส่งสรุปสั้นๆ เข้า Telegram ผ่าน `scripts/telegram.sh`

## 💾 Persistence
อย่าลืม commit และ push การเปลี่ยนแปลงใน `memory/RESEARCH-LOG.md` กลับไปยัง GitHub
```bash
git add memory/RESEARCH-LOG.md
git commit -m "research: morning analysis $(date +%Y-%m-%d)"
git push origin main
```
