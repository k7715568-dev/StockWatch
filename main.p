
import os
import requests
import time
import re
from telegram import Bot

TOKEN = os.environ["BOT_TOKEN"]
CHAT_ID = os.environ["CHAT_ID"]
URL = os.environ["PRODUCT_URL"]

bot = Bot(token=TOKEN)

def check_stock():
    headers = {"User-Agent": "Mozilla/5.0"}
    try:
        r = requests.get(URL, headers=headers, timeout=20)
        text = r.text.lower()

        unavailable = [
            "нет в наличии",
            "товар закончился",
            "нет в продаже",
            "распродан"
        ]

        available = [
            "в корзину",
            "купить",
            "добавить в корзину"
        ]

        if any(x in text for x in available) and not any(x in text for x in unavailable):
            return True
    except Exception as e:
        print(e)
    return False

def main():
    was_available = False
    while True:
        available = check_stock()
        if available and not was_available:
            bot.send_message(
                chat_id=CHAT_ID,
                text="🎉 Возможно, товар появился в наличии! Проверь:\n" + URL
            )
        was_available = available
        time.sleep(900)

if __name__ == "__main__":
    main()
    
