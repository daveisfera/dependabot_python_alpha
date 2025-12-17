# syntax = docker/dockerfile:1.7-labs
FROM python:3.14.1-slim-trixie

WORKDIR /usr/src/app

ENV PYTHONPATH=/usr/src/app

COPY --link requirements.txt /usr/src/app/
RUN --mount=type=cache,target=/root/.cache/uv \
  pip install --require-hashes -r requirements.txt

COPY . /usr/src/app/

CMD ["python3", "main.py"]
