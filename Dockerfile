FROM python:3.8-slim
 
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    DB_PATH=/data/db.sqlite3
 
WORKDIR /app
 
COPY requirements.txt .
 
RUN pip install --no-cache-dir -r requirements.txt
 
COPY . .
 
RUN mkdir -p /data
 
CMD ["gunicorn", "--bind", "0.0.0.0:8000", "yourproject.wsgi:application"]
