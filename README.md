# eBPF + Go Lab Starter

A portable development environment for learning and experimenting with **eBPF** programs in **Go**.

Runs on Docker Desktop (macOS/Windows) or any Linux machine with Docker.

## Quick Start

```bash
# Build and run
make up

# View logs
make logs

# Shell into container
make shell

# Stop
make down
```

## Project Structure

```
bpf/         # eBPF C programs (*.bpf.c)
cmd/lab/     # Go userspace loader code
go.mod       # Go dependencies
Dockerfile   # Container with eBPF toolchain
```

## How It Works

1. **Write eBPF programs** in `bpf/*.bpf.c` using restricted C
2. **Compile to BPF bytecode** with clang (happens in Dockerfile)
3. **Load and attach in Go** from `cmd/lab/main.go`
4. **Receive events** via ring buffers or maps

## Development Workflow

### Create a New eBPF Program

1. Add your BPF C code to `bpf/yourprogram.bpf.c`
2. Update `Dockerfile` to compile it: 
   ```dockerfile
   RUN clang -O2 -g -target bpf -c bpf/yourprogram.bpf.c -o bpf/yourprogram.bpf.o
   ```
3. Write Go loader code in `cmd/lab/main.go`
4. Run `make up`

### Example Programs

See `bpf/execs.bpf.c` for a working example that traces execve syscalls.

## Requirements

- Docker Desktop (macOS/Windows) or Docker Engine (Linux)
- Container must run in privileged mode (for BPF operations)

## Notes

- Go version: 1.22
- Uses `cilium/ebpf` library for Go eBPF operations
- Your lab code in `cmd/lab/` is git-ignored
