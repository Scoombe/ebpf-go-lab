#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

// TEMPLATE: eBPF Program Starter
// Replace this with your own BPF logic

#define TASK_COMM_LEN 16

// Define your event structure here
// This must match the Go struct definition
struct example_event {
    __u32 pid;
    char comm[TASK_COMM_LEN];
};

// Define your BPF map (ring buffer for kernel-to-userspace communication)
struct {
    __uint(type, BPF_MAP_TYPE_RINGBUF);
    __uint(max_entries, 1 << 24); // 16MB ring buffer
} events SEC(".maps");

// Example: Attach to a tracepoint
// Replace "syscalls/sys_enter_execve" with your target tracepoint
// Find available tracepoints: sudo bpftool perf list
SEC("tracepoint/syscalls/sys_enter_execve")
int on_execve(void *ctx)
{
    struct example_event *event;

    // Reserve space in ring buffer
    event = bpf_ringbuf_reserve(&events, sizeof(*event), 0);
    if (!event)
        return 0;

    // Populate event data
    event->pid = bpf_get_current_pid_tgid() >> 32;
    bpf_get_current_comm(&event->comm, sizeof(event->comm));

    // Submit event to userspace
    bpf_ringbuf_submit(event, 0);
    return 0;
}

// Required: GPL license for using BPF helper functions
char LICENSE[] SEC("license") = "GPL";
