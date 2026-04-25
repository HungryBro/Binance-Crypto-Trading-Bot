# Workflow: Weekly Review (อาทิตย์ 21:00 ICT)
วิเคราะห์ผลงานรายสัปดาห์และปรับปรุงกลยุทธ์

## 📋 ขั้นตอนการทำงาน
1. **รวบรวมข้อมูล:** อ่าน `memory/TRADE-LOG.md` ของทั้งสัปดาห์
2. **คำนวณ Performance:** Win Rate, Total Return, Max Drawdown
3. **วิเคราะห์ข้อผิดพลาด:** ใช้ OpenRouter ช่วยวิเคราะห์ว่าการเทรดที่พลาดเกิดจากอะไร
4. **ปรับปรุงกลยุทธ์:** หากจำเป็น ให้เสนอการปรับปรุงใน `memory/TRADING-STRATEGY.md`
5. **บันทึก:** เขียนสรุปลงใน `memory/WEEKLY-REVIEW.md`
6. **แจ้งเตือน:** ส่งรายงานสรุปรายสัปดาห์เข้า Telegram

## 💾 Persistence
```bash
git add memory/WEEKLY-REVIEW.md memory/TRADING-STRATEGY.md
git commit -m "review: weekly performance and strategy update"
git push origin main
```
