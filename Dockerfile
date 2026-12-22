# Small official Python image
FROM python:3.12-slim

# Work inside /app in the container
WORKDIR /app

# Install the libraries first, so later rebuilds are faster
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the app
COPY app.py .

# Streamlit listens on port 8501
EXPOSE 8501

# Start the app and accept connections from outside the container
CMD ["streamlit", "run", "app.py", "--server.address=0.0.0.0", "--server.port=8501", "--server.headless=true", "--browser.gatherUsageStats=false"]
