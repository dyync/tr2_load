FROM xoo4foo/tr1:latest

WORKDIR /app
COPY . /app

# Optional: install extra dependencies
RUN pip install --no-cache-dir uvicorn fastapi gradio

# Entrypoint for FastAPI or Gradio
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "7860"]
