# Imagem base
FROM python:3.11-slim

# Diretório de trabalho
WORKDIR /app

# Copiar arquivos
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app/ .

# Expor a porta
EXPOSE 5000

# Comando para rodar o app
CMD ["python", "app.py"]
