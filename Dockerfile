FROM ubuntu:latest


RUN apt-get update \
    && apt-get install -y --no-install-recommends \
    git \
    make \
    wget \
    vim \
    build-essential \
    openssh-client \
    ca-certificates \
    gnupg2 \
    && rm -rf /var/lib/apt/lists/*

ARG USERNAME=ubuntu

USER $USERNAME
WORKDIR /home/$USERNAME

RUN ["/bin/bash", "-c", "set -o pipefail && wget -qO- https://astral.sh/uv/install.sh | sh"]

ENV PATH="/home/$USERNAME/.local/bin/:$PATH"
RUN uv python install 3.13

RUN --mount=type=bind,source=devnag.c,target=devnag.c \
    gcc -o devnag devnag.c

COPY --chown=$USERNAME:$USERNAME dn_to_vs.py .

ENTRYPOINT ["uv", "run", "python", "dn_to_vs.py", "dn"]

