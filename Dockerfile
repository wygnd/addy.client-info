FROM node:lts-alpine AS build-stage
WORKDIR /app

COPY package*.json pnpm-lock.yaml ./

RUN npm install -g pnpm@12.29.0

RUN pnpm install --frozen-lockfile

RUN date

COPY . .
RUN pnpm run build

FROM nginx:stable-alpine AS prod-stage
COPY --from=build-stage /app/dist /app
COPY ./nginx/nginx.conf /etc/nginx/nginx.conf

EXPOSE 8080

CMD [ "nginx", "-c", "/etc/nginx/nginx.conf", "-g", "daemon off;" ]