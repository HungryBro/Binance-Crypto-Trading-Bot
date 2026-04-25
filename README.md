# ☁️ Cloud Routines Setup

โฟลเดอร์นี้ประกอบด้วย Prompt สำหรับตั้งค่าใน Claude Code Cloud Routines

## วิธีการตั้งค่า
1. ไปที่หน้าการตั้งค่า Cloud Routines ใน Claude Code
2. สร้าง Routine ใหม่ตามตารางเวลาที่กำหนด
3. คัดลอกเนื้อหาจากไฟล์ `.md` ในโฟลเดอร์นี้ไปวางในส่วน Prompt
4. ตั้งค่า Environment Variables ในหน้า Routine (ห้ามใช้ไฟล์ .env ใน Cloud)

## รายการ Routine และเวลา (ICT)
- **Morning Research:** `08:00 * * 1-7` (ทุกวัน)
- **Trade Execution:** `09:00 * * 1-7` (ทุกวัน)
- **Midday Scan:** `14:00 * * 1-7` (ทุกวัน)
- **Daily Summary:** `20:00 * * 1-7` (ทุกวัน)
- **Weekly Review:** `21:00 * * 7` (ทุกวันอาทิตย์)

## Environment Variables ที่ต้องตั้งค่า
- `BINANCE_API_KEY`
- `BINANCE_SECRET_KEY`
- `OPENROUTER_API_KEY`
- `TELEGRAM_BOT_TOKEN`
- `TELEGRAM_CHAT_ID`
