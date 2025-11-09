# Use Python 3.11 slim base image
FROM python:3.11-slim

# Set working directory in the container
WORKDIR /app

# Copy requirements.txt to the working directory
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the application code to the working directory
COPY app.py .

# Expose port 8080
EXPOSE 8080

# Run the Flask application
CMD ["python", "app.py"]

