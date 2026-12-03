FROM python:3.12-slim

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

RUN adduser --disabled-password --gecos "" appuser
COPY --chown=appuser:appuser aliexpress_mcp_server.py .

ENV PYTHONUNBUFFERED=1 \
    MCP_TRANSPORT=streamable-http \
    MCP_HOST=0.0.0.0 \
    MCP_PORT=8081 \
    ALIEXPRESS_CREDENTIALS=/credentials/aliexpress.json
USER appuser
EXPOSE 8081
CMD ["python", "aliexpress_mcp_server.py"]
