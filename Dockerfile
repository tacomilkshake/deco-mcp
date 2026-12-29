FROM docker.io/library/python:3.15-slim-trixie@sha256:0f67aa500f18586fe4e9bb124c4431661e28e5254fddab76027fc8b8fc751b8a

RUN apt-get update && apt-get upgrade -y && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt ./
RUN pip install --no-cache-dir --require-hashes -r requirements.txt \
    && python -m pip uninstall --yes pip

COPY server.py ./

RUN addgroup --gid 1001 deco && \
    adduser --disabled-password --uid 1001 --gid 1001 deco
USER deco

EXPOSE 8086

CMD ["python", "server.py"]
