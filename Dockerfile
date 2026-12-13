FROM node:22-bookworm-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends iputils-ping && rm -rf /var/lib/apt/lists/*
# Debian's ping carries the cap_net_raw file capability. Hosts that drop
# that capability (Render) refuse to exec it at all ("spawn EPERM").
# A plain copy has no file capabilities, so it runs and falls back to an
# unprivileged ICMP socket.
RUN cp /usr/bin/ping /usr/local/bin/ping
COPY package.json package-lock.json* ./
RUN npm install --omit=dev
COPY . .
ENV PORT=3000
EXPOSE 3000
CMD ["node", "server.js"]
