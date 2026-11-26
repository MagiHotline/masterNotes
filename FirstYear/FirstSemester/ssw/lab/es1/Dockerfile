# syntax=docker/dockerfile:1
FROM --platform=linux/amd64 ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    TERM=xterm-256color

# Enable 32-bit (i386) runtime support and install GCC (with 32-bit multilib), GDB + GEF, QEMU user-mode
RUN dpkg --add-architecture i386 && \
    apt-get update && \
    apt-get install -y --no-install-recommends \
        libc6:i386 \
        gcc \
        gcc-multilib \
        gdb \
        qemu-user \
        tmux \
        python3 \
        file \
        binutils \
        procps \
        curl \
        ca-certificates && \
    rm -rf /var/lib/apt/lists/*

# Install GEF (GDB Enhanced Features)
RUN curl -fsSL https://gef.blah.cat/py -o /root/.gef.py && \
    echo "source /root/.gef.py" > /root/.gdbinit

WORKDIR /workspace
COPY tutorial.c compile.sh ./

CMD ["/bin/bash"]
