#!/bin/sh

# Docker build script for KsauniBliss client
echo "Starting Docker build for KsauniBliss client..."

# Set environment variables
export NODE_NO_WARNINGS=1
export NODE_ENV=production

# Clean previous builds
echo "Cleaning previous builds..."
rm -rf dist

# Try different build commands in order of preference
echo "Attempting to build..."

if npm run build:docker; then
    echo "✅ Docker build successful!"
elif npm run build:fallback; then
    echo "⚠️  Fallback build successful!"
elif npm run build; then
    echo "⚠️  Basic build successful!"
else
    echo "❌ All build attempts failed!"
    exit 1
fi

# Verify build output
if [ -d "dist" ] && [ "$(ls -A dist)" ]; then
    echo "✅ Build output verified in dist/ directory"
    ls -la dist/
else
    echo "❌ Build output not found or empty"
    exit 1
fi

echo "🎉 Build completed successfully!"