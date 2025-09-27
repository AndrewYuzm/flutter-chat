#!/bin/bash

# Flutter Chat App Deployment Script

echo "🚀 Starting Flutter Chat App deployment..."

# Check if device is connected
echo "📱 Checking connected devices..."
~/bin/flutter devices

# Run the app on Android device
echo "📱 Running app on Android device..."
~/bin/flutter run -d RFCT81GGQ1A --debug

echo "✅ App deployment complete!"