FROM python:3.11-slim

WORKDIR /app

COPY pyproject.toml ./
COPY src/ ./src/
COPY scripts/ ./scripts/
COPY data/ ./data/
RUN pip install --no-cache-dir --upgrade pip && pip install --no-cache-dir -e .

ENV PYTHONUNBUFFERED=1
ENV TRADING_MODE=paper

CMD ["python", "scripts/run_bot.py"]
