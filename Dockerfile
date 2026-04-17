FROM nikolaik/python-nodejs:python3.11-nodejs20

WORKDIR /app

# Install system tools
RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg \
    aria2 \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Copy everything at once (Simpler for debugging)
COPY . .

# Install dependencies only if the files exist
RUN if [ -f package.json ]; then npm install; fi
RUN if [ -f requirements.txt ]; then pip install --no-cache-dir -r requirements.txt; fi

# Edit this to your actual start file (e.g., bot.py or server.py)
CMD ["python3", "main.py"]
