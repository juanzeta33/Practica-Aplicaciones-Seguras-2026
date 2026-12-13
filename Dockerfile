
FROM python:3.12-slim

WORKDIR /app

# Instalar dependencias
COPY requirements.txt .

RUN pip install  --only-binary=:all: --no-cache-dir -r requirements.txt

# Copiar únicamente el código de la aplicación
COPY app/main.py .

# Crear usuario sin privilegios de root
RUN useradd --system --uid 10001 app

USER app

EXPOSE 8000

CMD ["python", "app.py"]

