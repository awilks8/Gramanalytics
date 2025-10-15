#!/bin/bash
# Quick deployment script for Gramlytics

echo "🏆 Gramlytics Deployment Helper"
echo "================================"
echo ""

# Check if git is initialized
if [ ! -d .git ]; then
    echo "📦 Initializing git repository..."
    git init
    git add .
    git commit -m "Initial commit - Gramlytics Grammy Prediction App"
    echo "✅ Git repository initialized"
    echo ""
    echo "⚠️  Next steps:"
    echo "   1. Create a repository on GitHub"
    echo "   2. Run: git remote add origin <your-github-repo-url>"
    echo "   3. Run: git push -u origin main"
else
    echo "✅ Git repository already initialized"
fi

echo ""
echo "🚀 Deployment Options:"
echo ""
echo "1️⃣  Streamlit Community Cloud (RECOMMENDED - FREE)"
echo "   → Visit: https://share.streamlit.io/"
echo "   → Sign in with GitHub"
echo "   → Deploy from your repository"
echo "   → Set main file: app/main.py"
echo ""
echo "2️⃣  Docker (Any Cloud Platform)"
echo "   → Build: docker build -t gramlytics ."
echo "   → Run: docker run -p 8501:8501 gramlytics"
echo "   → Visit: http://localhost:8501"
echo ""
echo "3️⃣  Local Testing"
echo "   → Run: streamlit run app/main.py"
echo ""
echo "📖 For detailed instructions, see DEPLOYMENT.md"
echo ""
