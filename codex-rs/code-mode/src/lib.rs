mod grpc_session;
mod remote_session;
mod tool_catalog;

use std::process::Command;

use codex_protocol::shell_environment::scrub_non_inheritable_env_vars;

pub use codex_code_mode_protocol::*;
pub use grpc_session::GrpcCodeModeSessionProvider;
pub use grpc_session::GrpcSessionOpenError;
pub use remote_session::DisabledCodeModeSessionProvider;
pub use remote_session::ProcessOwnedCodeModeSession;
pub use remote_session::ProcessOwnedCodeModeSessionProvider;

/// Prepares the child environment for the local V8 host, for either transport.
pub fn configure_code_mode_host_environment(command: &mut Command) {
    scrub_non_inheritable_env_vars(command);

    #[cfg(target_os = "illumos")]
    {
        // V8 reserves large mmap ranges that can obstruct libc's brk heap.
        // Route malloc through libumem's mmap backend before V8 starts.
        const LIBUMEM: &str = "libumem.so";
        let ld_preload_64 = match std::env::var("LD_PRELOAD_64") {
            Ok(existing) if existing.split_whitespace().any(|entry| entry == LIBUMEM) => existing,
            Ok(existing) if !existing.is_empty() => format!("{existing} {LIBUMEM}"),
            _ => LIBUMEM.to_string(),
        };
        command.env("LD_PRELOAD_64", ld_preload_64);
        command.env("UMEM_OPTIONS", "backend=mmap");
    }
}
