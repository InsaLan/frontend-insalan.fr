FROM node:20-alpine


# Build from source
COPY . /src
WORKDIR /src

RUN chown -R 1000:1000 /src

USER node

ENTRYPOINT ["./entrypoint.sh"]
