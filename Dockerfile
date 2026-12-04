FROM node:20-alpine AS build
RUN corepack enable
WORKDIR /app
COPY package.json pnpm-lock.yaml ./
ARG CACHE_BUST=0
RUN echo "cache-bust=$CACHE_BUST" && pnpm install --frozen-lockfile
COPY src ./src
ARG FAIL_DOCKER=0
RUN if [ "$FAIL_DOCKER" = "1" ]; then echo "Error: Cannot find module 'marked/lib/renderer'" >&2; exit 1; fi
RUN pnpm build

FROM nginx:1.27-alpine
COPY --from=build /app/dist /usr/share/nginx/html
