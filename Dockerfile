# Use official Node.js image
FROM node:22-alpine

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm install --omit=dev

# Copy application files
COPY . .

# Application port
ENV PORT=2000

# Expose port
EXPOSE 2000

# Start application
CMD ["node", "server.js"]
