FROM python:3.12-slim
WORKDIR /app
ADD https://raw.githubusercontent.com/web-ports/geometry-dash/8166f9fc671c81fc38c51b3e211523d61a82d37f/relay.py /app/relay.py
RUN python -c "from pathlib import Path; p=Path('/app/relay.py'); s=p.read_text(); old='\"www.boomlings.com\",'; assert old in s; p.write_text(s.replace(old, old+' \"www.robtopgames.org\", \"robtopgames.org\",', 1))" \
    && chmod 644 /app/relay.py && python -m py_compile /app/relay.py
ENV PYTHONUNBUFFERED=1 GD_RELAY_ALLOWLIST_ONLY=1 GD_RELAY_PLAYERS=4
USER 65534:65534
CMD ["python", "/app/relay.py", "--host", "0.0.0.0", "--allow-origin", "https://m3tr0m0l4.github.io"]
