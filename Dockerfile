FROM ubuntu:24.04

# eBPF + Go Toolchain:
# - clang/llvm/lld: Compile BPF programs to bytecode
# - golang-go: Go compiler and runtime
# - linux-libc-dev: Kernel headers for BPF
# - libbpf-dev: BPF helper functions and definitions
# - libelf-dev, zlib1g-dev: Required by BPF tooling
# - linux-tools-*: Provides bpftool for debugging
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    clang \
    llvm \
    lld \
    make \
    gcc \
    golang-go \
    linux-libc-dev \
    libbpf-dev \
    libelf-dev \
    zlib1g-dev \
    linux-tools-common \
    linux-tools-generic \
    && rm -rf /var/lib/apt/lists/*

# Create symlink for architecture-specific asm headers
# Required for BPF compilation to find <asm/types.h>
RUN ln -sf /usr/include/$(uname -m)-linux-gnu/asm /usr/include/asm

WORKDIR /app

# Copy Go dependencies first for better Docker layer caching
COPY go.mod go.sum* ./
RUN go mod download

# Copy source code
COPY . .

# Compile eBPF programs to BPF bytecode
# Add more RUN lines here for additional BPF programs
RUN clang -O2 -g -target bpf -c bpf/execs.bpf.c -o bpf/execs.bpf.o

# Build Go userspace loader
RUN go build -o /app/lab ./cmd/lab

CMD ["/app/lab"]
