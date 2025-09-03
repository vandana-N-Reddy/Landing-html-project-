# Use a small nginx image to serve static content
FROM nginx:alpine
# Remove default nginx html
RUN rm -rf /usr/share/nginx/html/*
# Copy site
COPY . /usr/share/nginx/html
# Optionally copy a custom nginx.conf (if you add one)
# COPY nginx.conf /etc/nginx/nginx.conf
# Expose port
EXPOSE 80
# Use the default nginx entrypoint
CMD ["nginx", "-g", "daemon off;"]
