#!/bin/bash

# Коды ответа:
# 200 — OK (успешный запрос)
# 201 — Created (ресурс создан)
# 400 — Bad Request (ошибка запроса)
# 401 — Unauthorized (нужна авторизация)
# 403 — Forbidden (доступ запрещён)
# 404 — Not Found (ресурс не найден)
# 500 — Internal Server Error (ошибка сервера)
# 501 — Not Implemented (метод не поддерживается)
# 502 — Bad Gateway (ошибка шлюза)
# 503 — Service Unavailable (сервис недоступен)

CODES=(200 201 400 401 403 404 500 501 502 503)
METHODS=(GET POST PUT PATCH DELETE)

URLS=(
"/"
"/index.html"
"/login"
"/products"
"/images/logo.png"
"/api/data"
)

REFERERS=(
"https://google.com"
"https://yandex.ru"
"https://bing.com"
"-"
)

AGENTS=(
"Mozilla/5.0"
"Google Chrome"
"Opera"
"Safari"
"Internet Explorer"
"Microsoft Edge"
"Crawler and bot"
"Library and net tool"
)
