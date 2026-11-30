FROM node:20-alpine AS build

ARG VITE_API_URL
ARG NODE_ENV
ARG VITE_WEBSITE_HOST
ARG VITE_SESSION_COOKIE_AGE

# Build from source
COPY . /src
WORKDIR /src

RUN npm ci && \
    npm run build

FROM nginx/nginx-unprivileged:1.31-alpine

COPY --from=build /src/dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
