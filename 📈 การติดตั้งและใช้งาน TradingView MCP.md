# 📈 การติดตั้งและใช้งาน TradingView MCP

TradingView MCP เป็นเครื่องมือที่ช่วยให้ Claude สามารถดึงข้อมูล Technical Analysis และทำ Backtest ได้โดยตรง

## 🛠️ การติดตั้ง

### 1. ติดตั้งผ่าน pip
รันคำสั่งนี้ใน Terminal ของคุณ:
```bash
pip install tradingview-mcp-server
```

### 2. ตั้งค่าใน Claude Desktop
หากคุณใช้งานผ่าน Claude Desktop ให้เพิ่มการตั้งค่าในไฟล์ `claude_desktop_config.json`:

**macOS:** `~/Library/Application Support/Claude/claude_desktop_config.json`
**Windows:** `%APPDATA%\Claude\claude_desktop_config.json`

```json
{
  "mcpServers": {
    "tradingview": {
      "command": "uvx",
      "args": ["tradingview-mcp-server"]
    }
  }
}
```

## 🔍 เครื่องมือที่มีให้ใช้งาน (Tools)

| ชื่อเครื่องมือ | หน้าที่ |
| --- | --- |
| `get_technical_indicators` | ดึงค่า RSI, MACD, Bollinger Bands ฯลฯ |
| `get_market_sentiment` | วิเคราะห์ Sentiment จาก Reddit และข่าวสาร |
| `backtest_strategy` | ทดสอบกลยุทธ์ (RSI, EMA Cross, Supertrend) กับข้อมูลย้อนหลัง |
| `compare_strategies` | เปรียบเทียบผลลัพธ์ของหลายกลยุทธ์พร้อมกัน |

## 💡 ตัวอย่างการใช้งานใน Bot
บอทจะเรียกใช้เครื่องมือเหล่านี้โดยอัตโนมัติในขั้นตอน `morning-research` เพื่อยืนยันสัญญาณการเทรดก่อนตัดสินใจเข้าซื้อจริง
