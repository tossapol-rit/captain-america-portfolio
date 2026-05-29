#!/bin/bash
# Script to download high-quality copyright-free images from Unsplash
# Run this script locally to replace placeholder images with real photos
# All images are from Unsplash (free to use under Unsplash License)

echo "🛡️ Downloading Captain America Portfolio Images..."
echo "Source: Unsplash (Free to use, no attribution required)"
echo ""

ASSETS_DIR="$(dirname "$0")"

# Hero portrait - dramatic dark portrait style
echo "📸 Downloading hero-portrait.jpg..."
curl -sL -o "$ASSETS_DIR/hero-portrait.jpg" \
  "https://images.unsplash.com/photo-1635863138275-d9b33299680b?w=800&q=80"

# Shield - metallic/tech aesthetic
echo "📸 Downloading shield.jpg..."
curl -sL -o "$ASSETS_DIR/shield.jpg" \
  "https://images.unsplash.com/photo-1569003339405-ea396a5a8a90?w=800&q=80"

# Battle of NYC - city skyline dramatic
echo "📸 Downloading battle-nyc.jpg..."
curl -sL -o "$ASSETS_DIR/battle-nyc.jpg" \
  "https://images.unsplash.com/photo-1534430480872-3498386e7856?w=800&q=80"

# Battle of Wakanda - dramatic landscape/nature
echo "📸 Downloading battle-wakanda.jpg..."
curl -sL -o "$ASSETS_DIR/battle-wakanda.jpg" \
  "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800&q=80"

# Endgame - space/galaxy/epic
echo "📸 Downloading battle-endgame.jpg..."
curl -sL -o "$ASSETS_DIR/battle-endgame.jpg" \
  "https://images.unsplash.com/photo-1451187580459-43490279c0fa?w=800&q=80"

echo ""
echo "✅ All images downloaded successfully!"
echo "📁 Location: $ASSETS_DIR"
ls -lh "$ASSETS_DIR"/*.jpg
