# Step 1: Use an official Nginx image as the base
FROM nginx:alpine

# Step 2: Copy the compiled Flutter web files into Nginx's public folder
COPY build/web /usr/share/nginx/html

# Step 3: Expose port 80 to access the app
EXPOSE 80

# Step 4: Start Nginx in the foreground
CMD ["nginx", "-g", "daemon off;"]
