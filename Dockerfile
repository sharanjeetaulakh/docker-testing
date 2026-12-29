# Use the latest official Nginx image as the base image
FROM nginx:latest

# Display the current working directory inside the container
RUN pwd

# Update the package index to get the latest package information
RUN apt update

# Install required Linux packages inside the container
RUN apt install -y

# Copy index.html from the local build context to Nginx web root
ADD index.html /usr/share/nginx/html/

# Download the logo from the URL and place it inside the container
ADD https://devopsinsiders.com/assets/logo-dark.png /usr/src/things/
