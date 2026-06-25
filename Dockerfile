FROM nginx:alpine

ARG API_URL=http://localhost:3001

COPY index.html /usr/share/nginx/html/index.html

RUN sed -i "s|__API_URL__|${API_URL}|g" /usr/share/nginx/html/index.html

EXPOSE 80
