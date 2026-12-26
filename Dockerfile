# Etapa 1: instala dependencias
FROM node:26-slim AS deps
WORKDIR /app
COPY package*.json ./
RUN npm install --omit=dev

# Etapa 2: runtime distroless no root (UID 65532)
FROM gcr.io/distroless/nodejs26-debian13:nonroot
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY --chmod=644 index.js ./
EXPOSE 3000
CMD ["index.js"]
