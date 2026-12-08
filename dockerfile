FROM python:3.14-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    openssh-client \
    iputils-ping \
    git \
    nano \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir ansible-core==2.22.1

WORKDIR /playbooks