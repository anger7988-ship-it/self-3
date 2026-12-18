FROM python:3.12-slim

RUN apt-get update && apt-get install -y --no-install-recommends git && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . .

ENV LD_LIBRARY_PATH=/usr/local/lib

RUN pip install --no-cache-dir -r requirements.txt

CMD ["python", "hook_launch.py"]
