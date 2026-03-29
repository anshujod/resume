FROM debian:bookworm-slim

ARG USERNAME=resume
ARG USER_UID=1000
ARG USER_GID=1000

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    biber \
    ca-certificates \
    chktex \
    curl \
    fonts-font-awesome \
    fonts-lmodern \
    git \
    ghostscript \
    latexmk \
    libfile-homedir-perl \
    libunicode-linebreak-perl \
    libyaml-tiny-perl \
    make \
    perl \
    python3 \
    texlive-extra-utils \
    texlive-fonts-extra \
    texlive-fonts-recommended \
    texlive-lang-english \
    texlive-latex-base \
    texlive-latex-extra \
    texlive-latex-recommended \
    texlive-luatex \
    texlive-pictures \
    texlive-xetex \
    && rm -rf /var/lib/apt/lists/*

RUN groupadd --gid "${USER_GID}" "${USERNAME}" \
    && useradd --uid "${USER_UID}" --gid "${USER_GID}" --create-home --shell /bin/bash "${USERNAME}"

WORKDIR /workspace
USER ${USERNAME}

CMD ["sleep", "infinity"]
