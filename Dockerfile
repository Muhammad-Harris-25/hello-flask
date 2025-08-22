# Use slim Python base
FROM python:3.12-slim

# Avoid buffering + set workdir
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
WORKDIR /app

# Install deps
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy code
COPY app.py .

# Expose and run
EXPOSE 5000
CMD ["python", "app.py"]
