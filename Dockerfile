# Base image
FROM node:18

# Install dependencies (ffmpeg, postgres client, redis)
RUN apt-get update && apt-get install -y \
    ffmpeg \
    postgresql \
    redis-server \
    supervisor \
    && rm -rf /var/lib/apt/lists/*

# Install n8n
RUN npm install -g n8n

# Create directories
RUN mkdir -p /var/log/supervisor
RUN mkdir -p /workspace

WORKDIR /workspace

# Supervisor config
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf

# Expose n8n default port
EXPOSE 5678

# Start supervisor (it will run n8n, redis, postgres, worker)
CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor/conf.d/supervisord.conf"]
