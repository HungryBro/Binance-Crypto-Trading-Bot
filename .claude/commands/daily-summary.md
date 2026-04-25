# Workflow: Daily Summary (20:00 ICT)
สรุปผลการทำงานประจำวัน

## 📋 ขั้นตอนการทำงาน
1. **สรุปพอร์ต:** ดึงมูลค่าพอร์ตรวม (Equity) และรายการ Position ที่ยังเปิดอยู่
2. **บันทึกสถิติ:** บันทึกมูลค่าพอร์ตปิดท้ายวันลงใน `memory/TRADE-LOG.md`
3. **แจ้งเตือน:** ส่งสรุปสั้นๆ เข้า Telegram:
   - Total Equity: $XXXX
   - Daily P&L: +X.X%
   - Open Positions: [List]
   - Actions Taken: [Summary]

## 💾 Persistence
```bash
git add memory/TRADE-LOG.md
git commit -m "summary: daily report $(date +%Y-%m-%d)"
git push origin main
```
