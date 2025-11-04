# Use an official lightweight Python image
FROM python:3.11-slim

# Set the working directory in the container
WORKDIR /app

# Copy the requirements file and install dependencies
COPY requirements.txt requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application code
COPY . .

# Tell Cloud Run how to start our app
# Gunicorn will run the 'app' object from our 'main.py' file
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "main:app"]