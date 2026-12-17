FROM ghcr.io/ministryofjustice/hmpps-node:26-alpine AS base

ENV NODE_ENV=production

RUN apk --no-cache upgrade

WORKDIR /app

COPY . .

RUN npm install

# appuser and appgroup (2000) are created in the HMPPS base image
RUN chown -R appuser:appgroup /app

RUN chmod +x start.sh

USER 2000

CMD ["./start.sh"]
