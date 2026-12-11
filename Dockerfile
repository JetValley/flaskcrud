FROM python:3.10-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PORT=5000

# Librerías del sistema que necesita mysqlclient para compilar
RUN apt-get update && apt-get install -y --no-install-recommends \
        gcc pkg-config default-libmysqlclient-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /code

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt gunicorn

COPY . .

EXPOSE 5000

# ⚠️ REVISA ESTA LÍNEA: "--chdir app" = carpeta, "app:app" = archivo app.py : variable app
CMD gunicorn --bind 0.0.0.0:$PORT --chdir app main:app