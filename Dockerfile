# Start from a small official Python image
FROM python:3.11-slim

WORKDIR /code

# Install packages first so Docker can reuse this step
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt cryptography

# Copy the application code
COPY app ./app

# Run as a normal user, not the all-powerful root user
RUN useradd --create-home appuser
USER appuser

EXPOSE 8000
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
