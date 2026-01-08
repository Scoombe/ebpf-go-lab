# ebpf-go-lab (portable starter repo)

Learn **eBPF + Go** on **macOS** using **Docker Desktop** (and run the same repo on any Linux machine/VM).

> Note: On macOS, this attaches to the **Linux kernel inside Docker Desktop’s VM** (not the macOS kernel).
> The eBPF lifecycle and kernel interaction are the same as on native Linux.

## What this does

- Loads an eBPF program that attaches to:
  - `tracepoint/syscalls/sys_enter_execve`
- The eBPF program writes `pid` + `comm` events into a **ring buffer map**
- The Go program reads the ring buffer and prints events to stdout

## Prerequisites

- Docker Desktop
- `docker compose` (Compose v2)

## Quick start

```bash
docker compose up --build
```

In another terminal, generate some exec events:

```bash
# open a shell in the container and run a few commands
docker compose exec ebpf bash
ls
echo hello
```

You should see output like:

```
execve: pid=1234 comm=bash
execve: pid=1235 comm=ls
```

Stop with `Ctrl+C` in the `docker compose up` terminal.

## Useful introspection (how the kernel sees your program)

Open a shell:

```bash
docker compose exec ebpf bash
```

Then:

```bash
bpftool prog show
bpftool map show
# (optional) find your ringbuf map and see details
bpftool map show | head -n 50
```

## Common issues

### "Operation not permitted" / attach fails
Make sure you're running via compose (it runs privileged + host pid namespace). This is required for most eBPF use in containers.

### No events printing
Some environments have different tracepoint availability. Verify the program is attached with:

```bash
bpftool prog show
```

If you see the program loaded but not attached, check the container logs:

```bash
docker compose logs -f ebpf
```

## Next steps (learning path ideas)

- Add a hash map to count execs by `comm` and print totals every second
- Attach a kprobe/kretprobe to observe kernel functions (more power, more portability pitfalls)
- Add CO-RE (BTF) so the same `.o` works across more kernels without rebuild

---
