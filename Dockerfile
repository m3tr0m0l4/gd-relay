FROM python:3.12-slim
WORKDIR /app
ADD https://raw.githubusercontent.com/web-ports/geometry-dash/8166f9fc671c81fc38c51b3e211523d61a82d37f/relay.py /app/relay.py
RUN chmod 644 /app/relay.py && python -m py_compile /app/relay.py
ENV PYTHONUNBUFFERED=1 GD_RELAY_ALLOWLIST_ONLY=1 GD_RELAY_PLAYERS=4
USER 65534:65534
CMD ["python", "/app/relay.py", "--host", "0.0.0.0", "--allow-origin", "https://m3tr0m0l4.github.io"]
