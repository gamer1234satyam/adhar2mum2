FROM python:3.12-slim

# Tesseract install karo (OCR ke liye zaroori)
RUN apt-get update && apt-get install -y \
    tesseract-ocr \
    libgl1-mesa-glx \
    libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Vercel PORT env var use karta hai
CMD gunicorn --bind 0.0.0.0:$PORT app:app
