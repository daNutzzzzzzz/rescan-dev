FROM python:3.11-slim

WORKDIR /app

COPY rescan.py .
COPY config-example.ini ./config.ini

# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

CMD ["python", "rescan.py"] 