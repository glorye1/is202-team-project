FROM python:3.12-slim
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 DB_PATH=/data/parkspace.db
WORKDIR /app
RUN pip install --no-cache-dir "psycopg[binary]==3.2.13" && mkdir -p /data && chown 10001:10001 /data
COPY app.py schema.sql site.css ./
USER 10001:10001
EXPOSE 8080
CMD ["python", "app.py"]
