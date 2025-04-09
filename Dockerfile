# syntax=docker/dockerfile:1

FROM silkeh/clang:16

RUN --mount=type=cache,target=/var/cache/apt \
    apt-get update && \
    rm -rf /var/cache/apt/archives/lock && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    software-properties-common \
    curl zsh git pipx \
    gdb vim \
    libboost-all-dev \
    bison ccache doxygen flex g++ g++-multilib ghc libghc-regex-tdfa-dev libghc-regex-compat-dev libghc-split-dev

# Install and use oh-my-zsh
RUN curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh > install.sh && \
    sh install.sh && \
    rm install.sh
ENV THEME="agnoster"
RUN sed -i s/^ZSH_THEME=".\+"$/ZSH_THEME=\"$THEME\"/g ~/.zshrc
RUN echo "zsh" >> ~/.bashrc

WORKDIR /root/benchmarks

# Install Poetry
RUN --mount=type=cache,target=/root/.cache pipx install poetry
RUN --mount=type=cache,target=/root/.cache pipx install virtualenv
ENV PATH="/root/.local/bin:$PATH"
# Create virtualenv
ENV VIRTUAL_ENV=/root/.venv
RUN virtualenv $VIRTUAL_ENV
ENV PATH="$VIRTUAL_ENV/bin:$PATH"
# Install dependencies
# COPY pyproject.toml poetry.lock README.md /root/
# Install dependencies
# RUN --mount=type=cache,target=/root/.cache poetry install

ENV LC_ALL=C.UTF-8
ENV LANG=C.UTF-8

#RUN git config --global --add safe.directory '*'

