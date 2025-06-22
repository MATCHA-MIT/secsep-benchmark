FROM ocaml/opam:ubuntu-24.04-ocaml-4.14

USER root

RUN --mount=type=cache,target=/var/cache/apt \
    apt-get update && \
    rm -rf /var/cache/apt/archives/lock && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    software-properties-common \
    curl zsh git \
    libboost-all-dev \
    clang-16 \
    llvm-16 \
    llvm-16-dev \
    llvm-16-runtime \
    libclang-16-dev \
    g++ \
    autoconf \
    pkg-config \
    libclang-15-dev \
    libclang-cpp15-dev \
    llvm-15-dev

RUN opam install -y dune clangml core sexp core_unix


RUN --mount=type=cache,target=/var/cache/apt \
    apt-get update && \
    rm -rf /var/cache/apt/archives/lock && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    fish

RUN update-alternatives --install /usr/bin/clang clang /usr/bin/clang-16 100 && \
    update-alternatives --install /usr/bin/clang++ clang++ /usr/bin/clang++-16 100 && \
    update-alternatives --install /usr/bin/llc llc /usr/bin/llc-16 100 && \
    update-alternatives --install /usr/bin/opt opt /usr/bin/opt-16 100

# Install and use oh-my-zsh
RUN curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh > install.sh && \
    sh install.sh && \
    rm install.sh
ENV THEME="agnoster"
RUN sed -i s/^ZSH_THEME=".\+"$/ZSH_THEME=\"$THEME\"/g ~/.zshrc
RUN echo "zsh" >> ~/.bashrc

# COPY . /root/benchmarks
WORKDIR /root/benchmarks
# 
# RUN cd third_party/scale && \
#     opam exec dune build && \
#     opam exec dune install
# 
# SHELL ["/bin/fish", "-c"]
# 
# CMD ["fish"]

ENV LC_ALL=C.UTF-8
ENV LANG=C.UTF-8
