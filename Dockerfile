# Stage 1: Use a standard Python image as the base
FROM python:3.12-slim

# Set the working directory inside the container
WORKDIR /app

# Copy the application code into the container at /app
COPY app.py .

# Install Python dependencies (just Flask for this project)
# Since we are using pip inside the Dockerfile, we don't need the venv here.
RUN pip install Flask

# Expose the port the Flask app runs on (default is 5000)
EXPOSE 5000

# Define the command to run when the container starts
CMD ["python", "app.py"]
