FROM mirror.gcr.io/library/python:3.12-slim

WORKDIR /app
COPY app.py .

RUN useradd --create-home appuser
USER appuser

CMD ["python", "app.py"]
