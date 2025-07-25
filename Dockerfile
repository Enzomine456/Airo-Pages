FROM python:3.11-slim

WORKDIR /app
COPY . /app

RUN pip install fastapi uvicorn jinja2 passlib[bcrypt] python-multipart python-jose sqlite3

CMD ["uvicorn", "airo_pages:app", "--host", "0.0.0.0", "--port", "8080"]