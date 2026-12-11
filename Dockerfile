# The DownloadForge engine, run on a third free host.
# The engine itself is pulled from the main repository at build time, so this
# repo holds no copy of the code and cannot drift from it.
FROM python:3.11-slim
RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg ca-certificates curl \
 && rm -rf /var/lib/apt/lists/*
WORKDIR /app
RUN curl -fsSL https://raw.githubusercontent.com/josam999/DownloadForge/main/requirements.txt -o requirements.txt \
 && pip install --no-cache-dir -r requirements.txt \
 && curl -fsSL https://raw.githubusercontent.com/josam999/DownloadForge/main/app.py -o app.py \
 && curl -fsSL https://raw.githubusercontent.com/josam999/DownloadForge/main/yt_inner.py -o yt_inner.py
ENV PYTHONUNBUFFERED=1 MEDIAFORGE_WORK=/tmp/mediaforge
EXPOSE 8080
CMD ["sh","-c","exec uvicorn app:app --host 0.0.0.0 --port ${PORT:-8080} --proxy-headers"]
