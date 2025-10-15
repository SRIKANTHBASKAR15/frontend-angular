# Stage 1: Build Angular app
FROM node:18-alpine AS build
WORKDIR /project
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build -- --configuration production

# Stage 2: Serve app with NGINX
FROM nginx:alpine
COPY --from=build /project/dist/angular-17-crud/browser /usr/share/nginx/html
EXPOSE 80
