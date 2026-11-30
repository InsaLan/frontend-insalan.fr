FROM node:20-alpine AS build


# Build from source
COPY . /src
WORKDIR /src

RUN npm ci && \
    npm run build

FROM nginx/nginx-unprivileged:1.31-alpine

COPY --from=build /src/dist /usr/share/nginx/html
