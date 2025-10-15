# Gramlytics Deployment Guide

## Option 1: Streamlit Community Cloud (Recommended - FREE)

**Streamlit Community Cloud** is the easiest way to deploy Streamlit apps with zero cost.

### Prerequisites
- GitHub account
- Your code pushed to a GitHub repository

### Steps to Deploy

1. **Push your code to GitHub** (if not already done):
   ```bash
   cd /Users/awilks/Downloads/Gramlytics-main
   git init
   git add .
   git commit -m "Initial commit - Gramlytics app"
   git remote add origin <your-github-repo-url>
   git push -u origin main
   ```

2. **Go to Streamlit Community Cloud**:
   - Visit: https://share.streamlit.io/
   - Sign in with your GitHub account

3. **Deploy your app**:
   - Click "New app"
   - Select your repository
   - Set **Main file path**: `app/main.py`
   - Click "Deploy!"

4. **Your app will be live** at: `https://<your-username>-gramlytics.streamlit.app`

### Configuration Files Created
- `.streamlit/config.toml` - UI theme and server settings
- `packages.txt` - System dependencies (if needed)
- `requirements.txt` - Python dependencies (already exists)

---

## Option 2: Docker Deployment

Deploy to any cloud platform (AWS, GCP, Azure, DigitalOcean, etc.)

### Create Dockerfile

```dockerfile
FROM python:3.10-slim

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    curl \
    software-properties-common \
    && rm -rf /var/lib/apt/lists/*

# Copy application files
COPY . .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Expose Streamlit port
EXPOSE 8501

# Health check
HEALTHCHECK CMD curl --fail http://localhost:8501/_stcore/health

# Run the app
ENTRYPOINT ["streamlit", "run", "app/main.py", "--server.port=8501", "--server.address=0.0.0.0"]
```

### Build and run locally:
```bash
docker build -t gramlytics .
docker run -p 8501:8501 gramlytics
```

### Deploy to cloud:
- **AWS ECS/Fargate**: Use the Dockerfile with ECS
- **Google Cloud Run**: `gcloud run deploy --source .`
- **Azure Container Instances**: Deploy with Azure CLI
- **Heroku**: Use Heroku container registry

---

## Option 3: Heroku (Simple Cloud Deployment)

### Prerequisites
- Heroku account (free tier available)
- Heroku CLI installed

### Files needed:

**Procfile**:
```
web: streamlit run app/main.py --server.port=$PORT --server.address=0.0.0.0
```

**setup.sh**:
```bash
mkdir -p ~/.streamlit/
echo "\
[server]\n\
headless = true\n\
port = $PORT\n\
enableCORS = false\n\
\n\
" > ~/.streamlit/config.toml
```

### Deploy:
```bash
heroku login
heroku create your-app-name
git push heroku main
heroku open
```

---

## Option 4: AWS EC2 / DigitalOcean Droplet

For full control, deploy on a virtual machine:

1. **Launch a VM** (Ubuntu recommended)

2. **SSH into the server**:
   ```bash
   ssh user@your-server-ip
   ```

3. **Install dependencies**:
   ```bash
   sudo apt update
   sudo apt install python3-pip git
   git clone <your-repo-url>
   cd Gramlytics-main
   pip3 install -r requirements.txt
   ```

4. **Run with screen or tmux**:
   ```bash
   screen -S gramlytics
   streamlit run app/main.py --server.port=8501 --server.address=0.0.0.0
   ```

5. **Set up nginx as reverse proxy** (optional but recommended)

---

## Recommended: Start with Streamlit Community Cloud

For most users, **Streamlit Community Cloud** is the best option because:
- ✅ **Free** hosting
- ✅ **Zero configuration** needed
- ✅ **Automatic deployments** from GitHub
- ✅ **Built-in CI/CD**
- ✅ **SSL certificates** included
- ✅ **Easy updates** - just push to GitHub

## Notes

- The app requires data files (`data/`, `model/`) which will be generated on first run via `bootstrap_artifacts()`
- Ensure `image002.png` is included in your repository for the background image
- The app will automatically fetch Billboard data and train the model on first run if needed

## Support

For issues or questions:
- Streamlit Docs: https://docs.streamlit.io/
- Streamlit Community: https://discuss.streamlit.io/
