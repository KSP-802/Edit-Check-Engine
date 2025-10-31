FROM python:3.10-slim

# Install R (for R scripts) and basic tools
RUN apt-get update && apt-get install -y --no-install-recommends \
    r-base \
    sqlite3 \ 
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt || true

COPY . .

# Note: SAS scripts included for reference; SAS execution requires licensed SAS.
# Entrypoint runs Python script by default; adjust as needed.
CMD ["python", "src/convert_cdash_to_sdtm.py"]
