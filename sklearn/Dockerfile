# Starting Docker Image required by AWS Lambda
FROM public.ecr.aws/lambda/python:3.13

# Install uv in container
COPY --from=ghcr.io/astral-sh/uv:latest /uv /bin/

# Copy dependency files from local project root directory
COPY pyproject.toml uv.lock ./

# Disable development dependencies
ENV UV_NO_DEV=1

# Install dependencies from copied dependency files in global python environment instead of creating a venv with RUN uv sync
RUN uv pip install --system -r <(uv export --format requirements-txt)


# Copy lambda function and model files from local project root directory
COPY lambda_function.py model.bin ./

# Call command to run lambda function
CMD ["lambda_function.lambda_handler"]