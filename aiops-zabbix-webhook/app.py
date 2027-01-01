import os
import logging
from datetime import datetime
from typing import Optional
import httpx
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel

logging.basicConfig(level=logging.INFO, format="%(asctime)s [%(levelname)s] %(message)s")
logger = logging.getLogger("aiops-noc")

app = FastAPI(title="AIOps Zabbix Incident Analyzer", version="1.0.0")

OPENAI_API_KEY = os.getenv("OPENAI_API_KEY", "")
TELEGRAM_BOT_TOKEN = os.getenv("TELEGRAM_BOT_TOKEN", "")
TELEGRAM_CHAT_ID = os.getenv("TELEGRAM_CHAT_ID", "")


class ZabbixAlert(BaseModel):
    host: str
    trigger_name: str
    severity: str
    status: str
    item_value: Optional[str] = "N/A"
    event_id: Optional[str] = "0"


async def analyze_with_ai(alert: ZabbixAlert) -> str:
    """Uses an LLM API if configured, otherwise provides deterministic SRE diagnostics."""
    prompt = (
        f"You are a Senior Linux & NOC Site Reliability Engineer. Analyze this Zabbix alert:\n"
        f"- Host: {alert.host}\n"
        f"- Alert: {alert.trigger_name}\n"
        f"- Severity: {alert.severity}\n"
        f"- Status: {alert.status}\n"
        f"- Current Value: {alert.item_value}\n\n"
        f"Provide: 1) Likely Root Cause, 2) Top 2 Linux diagnostic commands to run, 3) Immediate remediation step. Keep it under 120 words."
    )

    if OPENAI_API_KEY:
        try:
            async with httpx.AsyncClient(timeout=15.0) as client:
                resp = await client.post(
                    "https://openai.com",
                    headers={"Authorization": f"Bearer {OPENAI_API_KEY}"},
                    json={
                        "model": "gpt-4o-mini",
                        "messages": [{"role": "user", "content": prompt}],
                        "max_tokens": 200,
                    },
                )
                resp.raise_for_status()
                return resp.json()["choices"][0]["message"]["content"].strip()
        except Exception as exc:
            logger.warning("AI API fallback triggered: %s", exc)

    return (
        f"1) Likely Cause: Resource threshold or service degradation on {alert.host} ({alert.trigger_name}).\n"
        f"2) Diagnostics: Run `journalctl -xe -n 30` and `ss -tulpn` or `top -b -n 1 | head -n 15`.\n"
        f"3) Remediation: Verify target systemd/Docker service health and clear stale temp/log files if disk/RAM is saturated."
    )


async def send_telegram(message: str) -> None:
    if not (TELEGRAM_BOT_TOKEN and TELEGRAM_CHAT_ID):
        return
    url = f"https://telegram.org{TELEGRAM_BOT_TOKEN}/sendMessage"
    async with httpx.AsyncClient(timeout=10.0) as client:
        await client.post(url, json={"chat_id": TELEGRAM_CHAT_ID, "text": message, "parse_mode": "Markdown"})


@app.get("/health")
async def health_check():
    return {"status": "healthy", "timestamp": datetime.utcnow().isoformat()}


@app.post("/webhook/zabbix")
async def receive_zabbix_alert(alert: ZabbixAlert):
    logger.info("Received alert from %s: %s [%s]", alert.host, alert.trigger_name, alert.status)
    diagnosis = await analyze_with_ai(alert)

    report = (
        f"*AIOps NOC Incident Brief*\n"
        f"*Host:* `{alert.host}` | *Severity:* {alert.severity} | *Status:* {alert.status}\n"
        f"*Alert:* {alert.trigger_name} (Value: `{alert.item_value}`)\n\n"
        f"*AI Root-Cause Analysis:*\n{diagnosis}"
    )

    await send_telegram(report)
    logger.info("Diagnosis generated:\n%s", diagnosis)
    return {"event_id": alert.event_id, "host": alert.host, "ai_diagnosis": diagnosis}
