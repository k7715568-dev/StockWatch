
import os
import requests

TOKEN = os.environ["BOT_TOKEN"]
CHAT_ID = os.environ["CHAT_ID"]
URL = os.environ["PRODUCT_URL"]

headers = {"User-Agent": "Mozilla/5.0"}

try:
    page = requests.get(URL, headers=headers, timeout=30)
    page.raise_for_status()
    text = page.text.lower()

    unavailable = ["нет в наличии", "нет в продаже", "товар закончился"]
    available = ["купить", "в корзину", "добавить в корзину"]

    if any(x in text for x in available) and not any(x in text for x in unavailable):
        requests.post(
            f"https://api.telegram.org/bot{TOKEN}/sendMessage",
            data={
                "chat_id": CHAT_ID,
                "text": "🎉 Возможно, товар появился в наличии!\n" + URL
            },
            timeout=20
        )
except Exception as e:
    print("Ошибка проверки:", e)
  
