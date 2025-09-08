# Imagen base de Python
FROM python:3.9-slim

# Establecer directorio de trabajo
WORKDIR /app
# Para que spark funcione necesita Java
RUN apt-get update && apt-get install -y default-jre

# Copiar archivos de la app
COPY requirements.txt requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Comando para ejecutar Streamlit
CMD ["python","app.py"]
 