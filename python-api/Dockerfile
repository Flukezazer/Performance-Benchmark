FROM python:3.9-slim

WORKDIR /app

# ติดตั้ง FastAPI และ Uvicorn
RUN pip install --no-cache-dir fastapi uvicorn

COPY main.py .

# สั่งรัน API
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]