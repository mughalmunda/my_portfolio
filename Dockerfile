# By Mehmood Ashraf DevOps Engineer


# Base image: lightweight nginx
FROM nginx:alpine

# Remove default nginx static content
RUN rm -rf /usr/share/nginx/html/*

# Copy your website files to nginx web root
COPY . /usr/share/nginx/html/

# Expose port 80 for HTTP and 443 for HTTPS
EXPOSE 80 443

# Start nginx server (default)
CMD ["nginx", "-g", "daemon off;"]

