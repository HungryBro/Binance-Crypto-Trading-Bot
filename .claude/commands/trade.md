# Command: /trade [SYMBOL] [SIDE] [QTY]
คำสั่งเทรดแบบ Manual ผ่าน Claude

## 📋 ขั้นตอนการทำงาน
1. ตรวจสอบพารามิเตอร์ (เช่น `/trade BTCUSDT BUY 0.001`)
2. ตรวจสอบกฎความเสี่ยงใน `memory/TRADING-STRATEGY.md`
3. ดำเนินการส่งคำสั่งซื้อขายผ่าน `scripts/binance.sh order`
4. บันทึกรายการลงใน `memory/TRADE-LOG.md`
5. แจ้งเตือนผ่าน Telegram
