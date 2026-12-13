
FROM python:3.12-slim

WORKDIR /app

# Aplicar actualizaciones de seguridad del sistema base
RUN apt-get update \
    && apt-get upgrade -y \
    && rm -rf /var/lib/apt/lists/*

# Instalar dependencias Python
COPY requirements.txt .
RUN pip install --no-cache-dir --only-binary=:all: -r requirements.txt

# Copiar la aplicación
COPY app/ ./app/

# Ejecutar con usuario sin privilegios
RUN useradd --system --uid 10001 --create-home app
USER app

EXPOSE 8000

CMD ["python", "app/main.py"]

