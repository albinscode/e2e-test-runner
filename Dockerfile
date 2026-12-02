# syntax=docker/dockerfile:1
FROM cypress/base:latest
ENV TZ=Europe/Paris
RUN apt-get update && \
    apt-get install -y tzdata && \
    ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && \
    echo $TZ > /etc/timezone
WORKDIR /app/e2e
COPY package*.json ./
RUN --mount=type=cache,target=/root/.npm,sharing=locked \
    npm ci
COPY . .
CMD [ "npm", "run", "start" ]
