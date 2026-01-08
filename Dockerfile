FROM ubuntu:24.04

# Toolchain:
# - clang/llvm: compile BPF
# - libbpf-dev: BPF helper headers
# - linux-tools-*: provides bpftool on Ubuntu (there is no standalone 'bpftool' package)
# - libelf/zlib: required by libbpf / common tooling
RUN apt-get update && apt-get install -y --no-install-recommends     ca-certificates     clang llvm lld make gcc     golang-go     linux-libc-dev     libbpf-dev libelf-dev zlib1g-dev     linux-tools-common linux-tools-generic  && rm -rf /var/lib/apt/lists/*

# Create symlink for asm headers (needed for BPF compilation)
RUN ln -sf /usr/include/$(uname -m)-linux-gnu/asm /usr/include/asm

WORKDIR /app
COPY . .

# Compile the eBPF object
RUN clang -O2 -g -target bpf -c bpf/execs.bpf.c -o bpf/execs.bpf.o

# Build Go loader
RUN go mod tidy && go build -o /app/lab ./cmd/lab

CMD ["/app/lab"]
