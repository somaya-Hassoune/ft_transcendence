# Use official Node.js runtime as base image
FROM node:20-alpine

# Set working directory in container
WORKDIR /app

# Install bash and make (needed for Makefile)
RUN apk add --no-cache bash make

# Copy the entire intra_version project
COPY intra_version/ /app/

# Copy entrypoint script
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

# Expose the port the app runs on
EXPOSE 3000

# Set environment variables (can be overridden in docker-compose)
ENV PORT=3000
ENV MONGO_URI=mongodb://mongo:27017/ludox

# Run entrypoint script
ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
