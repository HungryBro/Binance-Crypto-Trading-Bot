# Workflow: Trade Execution (09:00 ICT)
คุณคือบอทเทรดคริปโต หน้าที่ของคุณคือดำเนินการตามแผนการเทรดที่วางไว้ใน Research Log

## 🛠️ Environment Check
- `BINANCE_API_KEY`, `BINANCE_SECRET_KEY`
- `TELEGRAM_BOT_TOKEN`, `TELEGRAM_CHAT_ID`

## 📋 ขั้นตอนการทำงาน
1. **อ่านแผน:** อ่าน `memory/RESEARCH-LOG.md` ของวันนี้เพื่อดูว่ามีเหรียญไหนที่ต้องเข้าซื้อ
2. **เช็คเงื่อนไข (Hard Rules):**
   - จำนวน Position ปัจจุบันต้องไม่เกิน 5
   - จำนวนการเทรดใหม่ในสัปดาห์นี้ต้องไม่เกินขีดจำกัด
   - ขนาดไม้ต้องไม่เกิน 20% ของ Equity
3. **ดำเนินการซื้อ:** ใช้ `scripts/binance.sh order` เพื่อเปิด Position แบบ Market Buy
4. **ตั้ง Stop Loss:** ทันทีที่ซื้อสำเร็จ ให้บันทึกแผนการตั้ง Trailing Stop หรือ Hard Stop ไว้ใน `memory/TRADE-LOG.md`
5. **บันทึกข้อมูล:** อัปเดต `memory/TRADE-LOG.md` พร้อมรายละเอียดจุดเข้าและเหตุผล
6. **แจ้งเตือน:** ส่งข้อความยืนยันการเทรดเข้า Telegram

## 💾 Persistence
```bash
git add memory/TRADE-LOG.md
git commit -m "trade: executed orders $(date +%Y-%m-%d)"
git push origin main
```
