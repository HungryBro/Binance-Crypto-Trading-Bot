# Workflow: Midday Scan (14:00 ICT)
คุณคือผู้จัดการความเสี่ยง หน้าที่ของคุณคือตรวจสอบ Position ที่เปิดอยู่และจัดการตามกฎ

## 📋 ขั้นตอนการทำงาน
1. **ดึงข้อมูลพอร์ต:** ใช้ `scripts/binance.sh balance` และ `ticker` เพื่อดูราคาปัจจุบันของเหรียญที่ถืออยู่
2. **คำนวณ P&L:** เทียบราคาปัจจุบันกับจุดเข้าใน `memory/TRADE-LOG.md`
3. **จัดการตามกฎ:**
   - **Cut Loss:** หากขาดทุน >= 7% ให้ขายทันที (`scripts/binance.sh order ... side=SELL`)
   - **Trailing Stop:** หากกำไร > 15% ให้ขยับจุด Stop Loss ขึ้นมาเพื่อ Lock กำไร
4. **อัปเดต Log:** บันทึกการเปลี่ยนแปลงหรือการปิด Position ใน `memory/TRADE-LOG.md`
5. **แจ้งเตือน:** แจ้งเตือนเฉพาะเมื่อมีการขายหรือปรับ Stop Loss เท่านั้น

## 💾 Persistence
```bash
git add memory/TRADE-LOG.md
git commit -m "risk: midday scan and adjustments $(date +%Y-%m-%d)"
git push origin main
```
