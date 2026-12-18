# Base Image
FROM nginx:latest

# Copy Website Files
COPY index.html /usr/share/nginx/html/

# Display Working Directory
RUN pwd

# Update Package Repository
RUN apt update

# Install Nano Editor
RUN apt install nano -y