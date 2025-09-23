# Use Python base image
FROM python:3.12-slim

# Set working directory inside container
WORKDIR /app

# Copy requirements first (better caching)
COPY requirements.txt . 
# copy -> local 
# ADD source=url destination
# add- to get any image from web

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy all source code
COPY . . 
# copy <source> <destionation = WORKDIR (incase not mentioned then)>
# example: COPY . /app (if WORKDIR not set to /app)
EXPOSE 8000
# Run main script
CMD ["python", "-m","http.server","8000"]
