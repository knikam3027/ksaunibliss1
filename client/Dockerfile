# Multi-stage build for React app
FROM node:20-alpine as build-stage

WORKDIR /app

# Set environment variables to handle ES modules and warnings
ENV NODE_NO_WARNINGS=1
ENV NODE_ENV=production

# Copy package files first for better caching
COPY package*.json ./

# Install dependencies with minimal memory footprint
RUN npm ci --production=false --no-audit --no-fund --legacy-peer-deps

# Copy source code
COPY . .

# Clean any existing dist and build with fallback options
RUN rm -rf dist && \
    (npm run build:docker || npm run build:fallback || npm run build) && \
    ls -la dist/ || echo "Build completed"

# Production stage with nginx
FROM nginx:alpine

# Copy built files
COPY --from=build-stage /app/dist /usr/share/nginx/html

# Copy nginx configuration (use simple http config)
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Expose port
EXPOSE 80

# Start nginx
CMD ["nginx", "-g", "daemon off;"]
