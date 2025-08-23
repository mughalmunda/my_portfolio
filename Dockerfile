# Base image - Official Apache
FROM httpd:2.4

# Remove default content (optional)
RUN rm -rf /usr/local/apache2/htdocs/*

# Copy all website files into Apache web root
COPY . /usr/local/apache2/htdocs/

# Expose standard web ports
EXPOSE 80 443


