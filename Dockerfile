# syntax=docker/dockerfile:1

FROM silkeh/clang:16

RUN --mount=type=cache,target=/var/cache/apt \
    apt-get update && \
    rm -rf /var/cache/apt/archives/lock && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    software-properties-common \
    curl zsh git pipx vim \
    autoconf pkg-config \
    g++ gdb \
    opam \
    libclang-14-dev libclang-cpp14-dev llvm-14-dev libclang-cpp-dev libclang-dev llvm-dev zlib1g-dev

# Install and use oh-my-zsh
RUN curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh > install.sh && \
    sh install.sh && \
    rm install.sh
ENV THEME="agnoster"
RUN sed -i 's/^ZSH_THEME=".\+"$/ZSH_THEME="$THEME"/g' ~/.zshrc && \
    echo "zsh" >> ~/.bashrc

# Install Go 1.25.0
RUN curl -fsSL https://go.dev/dl/go1.25.0.linux-amd64.tar.gz \
    | tar -C /usr/local -xzf -
ENV PATH="/usr/local/go/bin:$PATH"

# Install Poetry
RUN --mount=type=cache,target=/root/.cache \
    pipx install poetry && \
    pipx install virtualenv
ENV PATH="/root/.local/bin:$PATH"
# Create virtualenv
ENV VIRTUAL_ENV=/root/.venv
RUN virtualenv $VIRTUAL_ENV
ENV PATH="$VIRTUAL_ENV/bin:$PATH"
# Install dependencies
COPY pyproject.toml poetry.lock README.md /root/benchmark/
RUN --mount=type=cache,target=/root/.cache \
    poetry install

# Install ocaml and required packages
# Keep it at the end since it unfolds and sets the PATH variable in .*rc file
RUN opam init -y && \
    opam switch create scale 4.14.2 && \
    opam install -y dune clangml core sexp core_unix && \
    echo "eval $(opam env --switch=scale)" >> ~/.zshrc

ENV LC_ALL=C.UTF-8
ENV LANG=C.UTF-8

WORKDIR /root/benchmark/
