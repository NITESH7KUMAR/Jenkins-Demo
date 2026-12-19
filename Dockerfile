
# Use lightweight Nginx web server
FROM nginx:alpine

# Copy HTML file into Nginx web directory
COPY index.html /usr/share/nginx/html/index.html

# Copy CSS file into Nginx web directory
COPY style.css /usr/share/nginx/html/style.css

# Expose web server port
EXPOSE 80
