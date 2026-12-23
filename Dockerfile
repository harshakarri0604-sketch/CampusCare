FROM node:24-alpine

WORKDIR /app

# Create non-root runtime user and persistent data volume dir
RUN addgroup -S campus && adduser -S campus -G campus \
 && mkdir -p /app/data/uploads \
 && chown -R campus:campus /app/data

COPY --chown=campus:campus package.json ./
COPY --chown=campus:campus server ./server
COPY --chown=campus:campus public ./public

ENV NODE_ENV=production \
    HOST=0.0.0.0 \
    PORT=3000 \
    DATA_DIR=/app/data \
    TRUST_PROXY=true \
    SECURE_COOKIES=true

USER campus
EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD node -e "fetch('http://127.0.0.1:' + (process.env.PORT || 3000) + '/api/health').then(r => process.exit(r.ok ? 0 : 1)).catch(() => process.exit(1))"

CMD ["node", "server/index.js"]
