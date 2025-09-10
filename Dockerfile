# Usar una imagen base oficial de Python
FROM python:3.13-alpine

# Establecer el directorio de trabajo en /app
WORKDIR /app

# Copiar los archivos de requisitos primero (para aprovechar el caché de capas)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiar el resto del código de la aplicación
COPY . .

# Exponer el puerto 8080
EXPOSE 8080

CMD [ "python", "run.py" ]