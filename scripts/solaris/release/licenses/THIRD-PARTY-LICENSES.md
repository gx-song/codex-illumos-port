# Third-party licenses

Codex 0.177.4+illumos.2 for illumos (`x86_64-unknown-illumos`, `aarch64-unknown-illumos`, and `aarch64_be-unknown-illumos`). The parent project is available under the Apache License 2.0. See `LICENSE` and the [port source](https://github.com/gx-song/codex-illumos-port/tree/main).

## Bundled components

| Component | Version and license | Source and notices |
| --- | --- | --- |
| Rusty V8 bindings | 152.2.0, MIT | [Pinned fork source](https://github.com/openai-oss-forks/rusty_v8/tree/90a65f887a0c0f048f3784afbcb320b373c8a2e0), [license](licenses/native/RUSTY-V8-LICENSE) |
| V8 engine | 15.2.124.1, BSD 3-Clause | [V8 source](https://github.com/v8/v8/tree/15.2.124.1), [archive build source crate](https://crates.io/crates/v8/152.2.0), [license](licenses/native/V8-LICENSE), [illumos build notes and patches](https://github.com/gx-song/codex-illumos-port/blob/main/scripts/solaris/V8_BUILD.md) |
| ICU and Unicode data | Chromium ICU revision d578f2e8b7bd5938e21cfb6bf15c079e0aa5b738, Unicode-3.0 and additional data notices | [Chromium ICU source](https://chromium.googlesource.com/chromium/deps/icu/+/d578f2e8b7bd5938e21cfb6bf15c079e0aa5b738), [ICU, Unicode and additional data notices](licenses/native/ICU-LICENSE) |
| Deno ICU data crate | 0.78.0, MIT | [Published crate](https://crates.io/crates/deno_core_icudata/0.78.0), [source](https://github.com/denoland/deno_core_icudata/tree/9adfc1019ed4fce2e873c8bc7aebec09928010c8). The embedded data is covered by the ICU and Unicode notices above. |
| ripgrep | 15.2.0, MIT OR Unlicense | [Source at the build revision](https://github.com/BurntSushi/ripgrep/tree/e89fff89ac9af12e8d4ce9d5fd07beb408ca730f), [COPYING](licenses/ripgrep/COPYING), [MIT license](licenses/ripgrep/LICENSE-MIT), [Unlicense](licenses/ripgrep/UNLICENSE) |
| PCRE2 | 10.46 in the AArch64 big-endian ripgrep build, BSD-3-Clause WITH PCRE2-exception | [Source](https://github.com/PCRE2Project/pcre2/tree/pcre2-10.46), [license](licenses/ripgrep/PCRE2-LICENCE.md) |

`licenses/native/` contains license texts for native components included with the published build. Dynamically loaded operating-system libraries are supplied by the target system.

## Components of the V8 archive

| Component | License | Source and notices |
| --- | --- | --- |
| Abseil | Apache-2.0 | [Pinned Chromium Abseil source](https://chromium.googlesource.com/chromium/src/third_party/abseil-cpp/+/d16e32215c3ab90ba57c2e904a5344d85c7353e4), [license](licenses/native/ABSEIL-LICENSE) |
| libc++ | Apache-2.0 WITH LLVM-exception | [Pinned libc++ source](https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxx/+/b16984ce99c702355a5b2b4c52574e82cec41fb9), [license](licenses/native/LIBCXX-LICENSE) |
| libc++abi | Apache-2.0 WITH LLVM-exception | [Pinned libc++abi source](https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxxabi/+/8f11bb1d4438d0239d0dfc1bd9456a9f31629dda), [license](licenses/native/LIBCXXABI-LICENSE) |
| simdutf | MIT | [Pinned Chromium simdutf source](https://chromium.googlesource.com/chromium/src/third_party/simdutf/+/f7356eed293f8208c40b3c1b344a50bd70971983), [license](licenses/native/SIMDUTF-LICENSE) |
| Strongtalk assembler | BSD 3-Clause | [Upstream notice](https://github.com/v8/v8/blob/15.2.124.1/LICENSE.strongtalk), [license](licenses/native/STRONGTALK-LICENSE) |
| Valgrind client API header | BSD-style | [Upstream header](https://github.com/v8/v8/blob/15.2.124.1/third_party/valgrind/valgrind.h), [license notice](licenses/native/VALGRIND-LICENSE) |
| Wasm C/C++ API headers | Apache-2.0 | [V8's vendored Wasm API](https://github.com/v8/v8/tree/15.2.124.1/third_party/wasm-api), [license](licenses/native/WASM-C-API-LICENSE) |

## Rust dependency licenses

Cargo's resolved dependency trees for `codex-cli` and `codex-code-mode-host` on the illumos target supply the package names, versions, and declared license expressions below. The inventory covers runtime dependencies, build-time tools, and test crates from those trees. Each name and version appears once. Codex workspace crates are covered by the project license above.

| Package | Version | Declared license | Source |
| --- | --- | --- | --- |
| addr2line | 0.25.1 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/addr2line/0.25.1) |
| adler2 | 2.0.1 | 0BSD OR MIT OR Apache-2.0 | [Source](https://crates.io/crates/adler2/2.0.1) |
| aead | 0.5.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/aead/0.5.2) |
| aes | 0.8.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/aes/0.8.4) |
| aes | 0.9.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/aes/0.9.3) |
| aes-gcm | 0.10.3 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/aes-gcm/0.10.3) |
| age | 0.12.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/age/0.12.1) |
| age-core | 0.12.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/age-core/0.12.0) |
| ahash | 0.8.12 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/ahash/0.8.12) |
| aho-corasick | 1.1.4 | Unlicense OR MIT | [Source](https://crates.io/crates/aho-corasick/1.1.4) |
| allocative | 0.3.6 | Apache-2.0 | [Source](https://crates.io/crates/allocative/0.3.6) |
| allocative_derive | 0.3.6 | Apache-2.0 | [Source](https://crates.io/crates/allocative_derive/0.3.6) |
| allocator-api2 | 0.2.21 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/allocator-api2/0.2.21) |
| annotate-snippets | 0.9.2 | Apache-2.0/MIT | [Source](https://crates.io/crates/annotate-snippets/0.9.2) |
| ansi-to-tui | 8.0.1 | MIT | [Source](https://crates.io/crates/ansi-to-tui/8.0.1) |
| anstream | 0.6.21 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/anstream/0.6.21) |
| anstyle | 1.0.13 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/anstyle/1.0.13) |
| anstyle-parse | 0.2.7 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/anstyle-parse/0.2.7) |
| anstyle-query | 1.1.5 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/anstyle-query/1.1.5) |
| anyhow | 1.0.103 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/anyhow/1.0.103) |
| arc-swap | 1.9.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/arc-swap/1.9.0) |
| arrayref | 0.3.9 | BSD-2-Clause | [Source](https://crates.io/crates/arrayref/0.3.9) |
| arrayvec | 0.7.6 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/arrayvec/0.7.6) |
| ascii | 1.1.0 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/ascii/1.1.0) |
| asn1-rs | 0.7.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/asn1-rs/0.7.1) |
| asn1-rs-derive | 0.6.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/asn1-rs-derive/0.6.0) |
| asn1-rs-impl | 0.2.0 | MIT/Apache-2.0 | [Source](https://crates.io/crates/asn1-rs-impl/0.2.0) |
| assert-json-diff | 2.0.2 | MIT | [Source](https://crates.io/crates/assert-json-diff/2.0.2) |
| assert_cmd | 2.1.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/assert_cmd/2.1.2) |
| async-channel | 2.5.0 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/async-channel/2.5.0) |
| async-compression | 0.4.44 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/async-compression/0.4.44) |
| async-stream | 0.3.6 | MIT | [Source](https://crates.io/crates/async-stream/0.3.6) |
| async-stream-impl | 0.3.6 | MIT | [Source](https://crates.io/crates/async-stream-impl/0.3.6) |
| async-trait | 0.1.89 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/async-trait/0.1.89) |
| asynk-strim | 0.1.5 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/asynk-strim/0.1.5) |
| atoi | 2.0.0 | MIT | [Source](https://crates.io/crates/atoi/2.0.0) |
| atomic | 0.5.3 | Apache-2.0/MIT | [Source](https://crates.io/crates/atomic/0.5.3) |
| atomic-waker | 1.1.2 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/atomic-waker/1.1.2) |
| autocfg | 1.5.1 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/autocfg/1.5.1) |
| aws-config | 1.8.12 | Apache-2.0 | [Source](https://crates.io/crates/aws-config/1.8.12) |
| aws-credential-types | 1.2.11 | Apache-2.0 | [Source](https://crates.io/crates/aws-credential-types/1.2.11) |
| aws-lc-rs | 1.18.1 | ISC AND (Apache-2.0 OR ISC) | [Source](https://crates.io/crates/aws-lc-rs/1.18.1) |
| aws-lc-sys | 0.45.0 | ISC AND (Apache-2.0 OR ISC) AND Apache-2.0 AND MIT AND BSD-3-Clause AND (Apache-2.0 OR ISC OR MIT) AND (Apache-2.0 OR ISC OR MIT-0) | [Source](https://crates.io/crates/aws-lc-sys/0.45.0) |
| aws-runtime | 1.5.17 | Apache-2.0 | [Source](https://crates.io/crates/aws-runtime/1.5.17) |
| aws-sdk-signin | 1.2.0 | Apache-2.0 | [Source](https://crates.io/crates/aws-sdk-signin/1.2.0) |
| aws-sdk-sso | 1.91.0 | Apache-2.0 | [Source](https://crates.io/crates/aws-sdk-sso/1.91.0) |
| aws-sdk-ssooidc | 1.93.0 | Apache-2.0 | [Source](https://crates.io/crates/aws-sdk-ssooidc/1.93.0) |
| aws-sdk-sts | 1.95.0 | Apache-2.0 | [Source](https://crates.io/crates/aws-sdk-sts/1.95.0) |
| aws-sigv4 | 1.3.7 | Apache-2.0 | [Source](https://crates.io/crates/aws-sigv4/1.3.7) |
| aws-smithy-async | 1.2.14 | Apache-2.0 | [Source](https://crates.io/crates/aws-smithy-async/1.2.14) |
| aws-smithy-http | 0.62.6 | Apache-2.0 | [Source](https://crates.io/crates/aws-smithy-http/0.62.6) |
| aws-smithy-http-client | 1.1.12 | Apache-2.0 | [Source](https://crates.io/crates/aws-smithy-http-client/1.1.12) |
| aws-smithy-json | 0.61.9 | Apache-2.0 | [Source](https://crates.io/crates/aws-smithy-json/0.61.9) |
| aws-smithy-observability | 0.1.5 | Apache-2.0 | [Source](https://crates.io/crates/aws-smithy-observability/0.1.5) |
| aws-smithy-query | 0.60.9 | Apache-2.0 | [Source](https://crates.io/crates/aws-smithy-query/0.60.9) |
| aws-smithy-runtime | 1.9.5 | Apache-2.0 | [Source](https://crates.io/crates/aws-smithy-runtime/1.9.5) |
| aws-smithy-runtime-api | 1.12.0 | Apache-2.0 | [Source](https://crates.io/crates/aws-smithy-runtime-api/1.12.0) |
| aws-smithy-runtime-api-macros | 1.0.0 | Apache-2.0 | [Source](https://crates.io/crates/aws-smithy-runtime-api-macros/1.0.0) |
| aws-smithy-types | 1.4.7 | Apache-2.0 | [Source](https://crates.io/crates/aws-smithy-types/1.4.7) |
| aws-smithy-xml | 0.60.13 | Apache-2.0 | [Source](https://crates.io/crates/aws-smithy-xml/0.60.13) |
| aws-types | 1.3.11 | Apache-2.0 | [Source](https://crates.io/crates/aws-types/1.3.11) |
| axum | 0.8.8 | MIT | [Source](https://crates.io/crates/axum/0.8.8) |
| axum-core | 0.5.6 | MIT | [Source](https://crates.io/crates/axum-core/0.5.6) |
| backtrace | 0.3.76 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/backtrace/0.3.76) |
| base16ct | 0.2.0 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/base16ct/0.2.0) |
| base64 | 0.22.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/base64/0.22.1) |
| base64 | 0.23.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/base64/0.23.0) |
| base64-simd | 0.8.0 | MIT | [Source](https://crates.io/crates/base64-simd/0.8.0) |
| base64ct | 1.8.3 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/base64ct/1.8.3) |
| basic-toml | 0.1.10 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/basic-toml/0.1.10) |
| bech32 | 0.11.1 | MIT | [Source](https://crates.io/crates/bech32/0.11.1) |
| beef | 0.5.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/beef/0.5.2) |
| bincode | 1.3.3 | MIT | [Source](https://crates.io/crates/bincode/1.3.3) |
| bindgen | 0.72.1 | BSD-3-Clause | [Source](https://crates.io/crates/bindgen/0.72.1) |
| bit-set | 0.8.0 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/bit-set/0.8.0) |
| bit-vec | 0.8.0 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/bit-vec/0.8.0) |
| bitflags | 1.3.2 | MIT/Apache-2.0 | [Source](https://crates.io/crates/bitflags/1.3.2) |
| bitflags | 2.13.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/bitflags/2.13.1) |
| blake2 | 0.10.6 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/blake2/0.10.6) |
| blake3 | 1.8.2 | CC0-1.0 OR Apache-2.0 OR Apache-2.0 WITH LLVM-exception | [Source](https://crates.io/crates/blake3/1.8.2) |
| block-buffer | 0.10.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/block-buffer/0.10.4) |
| block-buffer | 0.12.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/block-buffer/0.12.0) |
| bm25 | 2.3.2 | MIT | [Source](https://crates.io/crates/bm25/2.3.2) |
| bstr | 1.12.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/bstr/1.12.1) |
| bumpalo | 3.19.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/bumpalo/3.19.1) |
| bytemuck | 1.25.0 | Zlib OR Apache-2.0 OR MIT | [Source](https://crates.io/crates/bytemuck/1.25.0) |
| bytemuck_derive | 1.10.2 | Zlib OR Apache-2.0 OR MIT | [Source](https://crates.io/crates/bytemuck_derive/1.10.2) |
| byteorder | 1.5.0 | Unlicense OR MIT | [Source](https://crates.io/crates/byteorder/1.5.0) |
| byteorder-lite | 0.1.0 | Unlicense OR MIT | [Source](https://crates.io/crates/byteorder-lite/0.1.0) |
| bytes | 1.12.1 | MIT | [Source](https://crates.io/crates/bytes/1.12.1) |
| bytes-utils | 0.1.4 | Apache-2.0/MIT | [Source](https://crates.io/crates/bytes-utils/0.1.4) |
| bzip2 | 0.6.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/bzip2/0.6.1) |
| bzip2-sys | 0.1.13+1.0.8 | MIT/Apache-2.0 | [Source](https://crates.io/crates/bzip2-sys/0.1.13%2B1.0.8) |
| cached | 0.56.0 | MIT | [Source](https://crates.io/crates/cached/0.56.0) |
| cached_proc_macro | 0.25.0 | MIT | [Source](https://crates.io/crates/cached_proc_macro/0.25.0) |
| cached_proc_macro_types | 0.1.1 | MIT | [Source](https://crates.io/crates/cached_proc_macro_types/0.1.1) |
| calendrical_calculations | 0.2.4 | Apache-2.0 | [Source](https://crates.io/crates/calendrical_calculations/0.2.4) |
| caseless | 0.2.2 | MIT | [Source](https://crates.io/crates/caseless/0.2.2) |
| castaway | 0.2.4 | MIT | [Source](https://crates.io/crates/castaway/0.2.4) |
| cc | 1.2.55 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/cc/1.2.55) |
| cexpr | 0.6.0 | Apache-2.0/MIT | [Source](https://crates.io/crates/cexpr/0.6.0) |
| cfg-if | 1.0.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/cfg-if/1.0.4) |
| cfg_aliases | 0.1.1 | MIT | [Source](https://crates.io/crates/cfg_aliases/0.1.1) |
| cfg_aliases | 0.2.1 | MIT | [Source](https://crates.io/crates/cfg_aliases/0.2.1) |
| chacha20 | 0.10.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/chacha20/0.10.2) |
| chacha20 | 0.9.1 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/chacha20/0.9.1) |
| chacha20poly1305 | 0.10.1 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/chacha20poly1305/0.10.1) |
| chardetng | 0.1.17 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/chardetng/0.1.17) |
| chrono | 0.4.43 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/chrono/0.4.43) |
| chunked_transfer | 1.5.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/chunked_transfer/1.5.0) |
| cipher | 0.4.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/cipher/0.4.4) |
| cipher | 0.5.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/cipher/0.5.2) |
| clang-sys | 1.8.1 | Apache-2.0 | [Source](https://crates.io/crates/clang-sys/1.8.1) |
| clap | 4.5.58 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/clap/4.5.58) |
| clap_builder | 4.5.58 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/clap_builder/4.5.58) |
| clap_complete | 4.5.65 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/clap_complete/4.5.65) |
| clap_derive | 4.5.55 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/clap_derive/4.5.55) |
| clap_lex | 1.0.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/clap_lex/1.0.0) |
| clatter | 2.2.0 | MIT | [Source](https://crates.io/crates/clatter/2.2.0) |
| clru | 0.6.3 | MIT | [Source](https://crates.io/crates/clru/0.6.3) |
| cmake | 0.1.57 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/cmake/0.1.57) |
| cmov | 0.5.3 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/cmov/0.5.3) |
| cmp_any | 0.8.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/cmp_any/0.8.1) |
| cobs | 0.3.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/cobs/0.3.0) |
| color-eyre | 0.6.5 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/color-eyre/0.6.5) |
| color-spantrace | 0.3.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/color-spantrace/0.3.0) |
| color_quant | 1.1.0 | MIT | [Source](https://crates.io/crates/color_quant/1.1.0) |
| colorchoice | 1.0.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/colorchoice/1.0.4) |
| compact_str | 0.9.1 | MIT | [Source](https://crates.io/crates/compact_str/0.9.1) |
| compression-codecs | 0.4.39 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/compression-codecs/0.4.39) |
| compression-core | 0.4.34 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/compression-core/0.4.34) |
| concurrent-queue | 2.5.0 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/concurrent-queue/2.5.0) |
| const-hex | 1.17.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/const-hex/1.17.0) |
| const-oid | 0.10.2 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/const-oid/0.10.2) |
| const-oid | 0.9.6 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/const-oid/0.9.6) |
| const_format | 0.2.35 | Zlib | [Source](https://crates.io/crates/const_format/0.2.35) |
| const_format_proc_macros | 0.2.34 | Zlib | [Source](https://crates.io/crates/const_format_proc_macros/0.2.34) |
| constant_time_eq | 0.3.1 | CC0-1.0 OR MIT-0 OR Apache-2.0 | [Source](https://crates.io/crates/constant_time_eq/0.3.1) |
| constant_time_eq | 0.6.1 | CC0-1.0 OR MIT-0 OR Apache-2.0 | [Source](https://crates.io/crates/constant_time_eq/0.6.1) |
| convert_case | 0.10.0 | MIT | [Source](https://crates.io/crates/convert_case/0.10.0) |
| convert_case | 0.6.0 | MIT | [Source](https://crates.io/crates/convert_case/0.6.0) |
| cookie | 0.18.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/cookie/0.18.1) |
| cookie-factory | 0.3.3 | MIT | [Source](https://crates.io/crates/cookie-factory/0.3.3) |
| cookie_store | 0.22.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/cookie_store/0.22.1) |
| core_maths | 0.1.1 | MIT | [Source](https://crates.io/crates/core_maths/0.1.1) |
| cpubits | 0.1.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/cpubits/0.1.1) |
| cpufeatures | 0.2.17 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/cpufeatures/0.2.17) |
| cpufeatures | 0.3.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/cpufeatures/0.3.0) |
| crc | 3.4.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/crc/3.4.0) |
| crc-catalog | 2.4.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/crc-catalog/2.4.0) |
| crc32fast | 1.5.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/crc32fast/1.5.0) |
| critical-section | 1.2.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/critical-section/1.2.0) |
| crossbeam-channel | 0.5.15 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/crossbeam-channel/0.5.15) |
| crossbeam-deque | 0.8.6 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/crossbeam-deque/0.8.6) |
| crossbeam-epoch | 0.9.20 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/crossbeam-epoch/0.9.20) |
| crossbeam-queue | 0.3.12 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/crossbeam-queue/0.3.12) |
| crossbeam-utils | 0.8.21 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/crossbeam-utils/0.8.21) |
| crossterm | 0.29.0 | MIT | [Source](https://github.com/openai-oss-forks/crossterm/tree/37ca4a27a9424ec5dbe6451f48c339d7b45f8d63) |
| crypto-bigint | 0.5.5 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/crypto-bigint/0.5.5) |
| crypto-common | 0.1.7 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/crypto-common/0.1.7) |
| crypto-common | 0.2.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/crypto-common/0.2.2) |
| crypto_box | 0.9.1 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/crypto_box/0.9.1) |
| crypto_secretbox | 0.1.1 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/crypto_secretbox/0.1.1) |
| csv | 1.4.0 | Unlicense/MIT | [Source](https://crates.io/crates/csv/1.4.0) |
| csv-core | 0.1.13 | Unlicense/MIT | [Source](https://crates.io/crates/csv-core/0.1.13) |
| ctor | 0.6.3 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/ctor/0.6.3) |
| ctor | 1.0.6 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/ctor/1.0.6) |
| ctor-proc-macro | 0.0.7 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/ctor-proc-macro/0.0.7) |
| ctr | 0.9.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/ctr/0.9.2) |
| ctutils | 0.4.5 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/ctutils/0.4.5) |
| curve25519-dalek | 4.1.3 | BSD-3-Clause | [Source](https://crates.io/crates/curve25519-dalek/4.1.3) |
| curve25519-dalek-derive | 0.1.1 | MIT/Apache-2.0 | [Source](https://crates.io/crates/curve25519-dalek-derive/0.1.1) |
| darling | 0.20.11 | MIT | [Source](https://crates.io/crates/darling/0.20.11) |
| darling | 0.21.3 | MIT | [Source](https://crates.io/crates/darling/0.21.3) |
| darling | 0.23.0 | MIT | [Source](https://crates.io/crates/darling/0.23.0) |
| darling | 0.24.0 | MIT | [Source](https://crates.io/crates/darling/0.24.0) |
| darling_core | 0.20.11 | MIT | [Source](https://crates.io/crates/darling_core/0.20.11) |
| darling_core | 0.21.3 | MIT | [Source](https://crates.io/crates/darling_core/0.21.3) |
| darling_core | 0.23.0 | MIT | [Source](https://crates.io/crates/darling_core/0.23.0) |
| darling_core | 0.24.0 | MIT | [Source](https://crates.io/crates/darling_core/0.24.0) |
| darling_macro | 0.20.11 | MIT | [Source](https://crates.io/crates/darling_macro/0.20.11) |
| darling_macro | 0.21.3 | MIT | [Source](https://crates.io/crates/darling_macro/0.21.3) |
| darling_macro | 0.23.0 | MIT | [Source](https://crates.io/crates/darling_macro/0.23.0) |
| darling_macro | 0.24.0 | MIT | [Source](https://crates.io/crates/darling_macro/0.24.0) |
| dashmap | 6.1.0 | MIT | [Source](https://crates.io/crates/dashmap/6.1.0) |
| data-encoding | 2.10.0 | MIT | [Source](https://crates.io/crates/data-encoding/2.10.0) |
| deadpool | 0.12.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/deadpool/0.12.3) |
| deadpool-runtime | 0.1.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/deadpool-runtime/0.1.4) |
| debugid | 0.8.0 | Apache-2.0 | [Source](https://crates.io/crates/debugid/0.8.0) |
| debugserver-types | 0.5.0 | MIT | [Source](https://crates.io/crates/debugserver-types/0.5.0) |
| deflate64 | 0.1.10 | MIT | [Source](https://crates.io/crates/deflate64/0.1.10) |
| deno_core_icudata | 0.78.0 | MIT | [Source](https://crates.io/crates/deno_core_icudata/0.78.0) |
| der | 0.7.10 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/der/0.7.10) |
| der-parser | 10.0.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/der-parser/10.0.0) |
| deranged | 0.5.9 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/deranged/0.5.9) |
| derivative | 2.2.0 | MIT/Apache-2.0 | [Source](https://crates.io/crates/derivative/2.2.0) |
| derive_more | 1.0.0 | MIT | [Source](https://crates.io/crates/derive_more/1.0.0) |
| derive_more | 2.1.1 | MIT | [Source](https://crates.io/crates/derive_more/2.1.1) |
| derive_more-impl | 1.0.0 | MIT | [Source](https://crates.io/crates/derive_more-impl/1.0.0) |
| derive_more-impl | 2.1.1 | MIT | [Source](https://crates.io/crates/derive_more-impl/2.1.1) |
| deunicode | 1.6.2 | BSD-3-Clause | [Source](https://crates.io/crates/deunicode/1.6.2) |
| difflib | 0.4.0 | MIT | [Source](https://crates.io/crates/difflib/0.4.0) |
| diffy | 0.4.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/diffy/0.4.2) |
| digest | 0.10.7 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/digest/0.10.7) |
| digest | 0.11.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/digest/0.11.3) |
| diplomat | 0.15.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/diplomat/0.15.0) |
| diplomat-runtime | 0.15.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/diplomat-runtime/0.15.1) |
| diplomat_core | 0.15.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/diplomat_core/0.15.0) |
| dirs | 6.0.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/dirs/6.0.0) |
| dirs-next | 2.0.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/dirs-next/2.0.0) |
| dirs-sys | 0.5.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/dirs-sys/0.5.0) |
| dirs-sys-next | 0.1.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/dirs-sys-next/0.1.2) |
| display_container | 0.9.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/display_container/0.9.0) |
| displaydoc | 0.2.5 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/displaydoc/0.2.5) |
| dns-lookup | 3.0.1 | MIT/Apache-2.0 | [Source](https://crates.io/crates/dns-lookup/3.0.1) |
| document-features | 0.2.12 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/document-features/0.2.12) |
| dotenvy | 0.15.7 | MIT | [Source](https://crates.io/crates/dotenvy/0.15.7) |
| downcast-rs | 1.2.1 | MIT/Apache-2.0 | [Source](https://crates.io/crates/downcast-rs/1.2.1) |
| dtor | 0.1.1 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/dtor/0.1.1) |
| dtor-proc-macro | 0.0.6 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/dtor-proc-macro/0.0.6) |
| dunce | 1.0.5 | CC0-1.0 OR MIT-0 OR Apache-2.0 | [Source](https://crates.io/crates/dunce/1.0.5) |
| dupe | 0.9.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/dupe/0.9.1) |
| dupe_derive | 0.9.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/dupe_derive/0.9.1) |
| dyn-clone | 1.0.20 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/dyn-clone/1.0.20) |
| ecdsa | 0.16.9 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/ecdsa/0.16.9) |
| ed25519 | 2.2.3 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/ed25519/2.2.3) |
| ed25519-dalek | 2.2.0 | BSD-3-Clause | [Source](https://crates.io/crates/ed25519-dalek/2.2.0) |
| either | 1.15.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/either/1.15.0) |
| elliptic-curve | 0.13.8 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/elliptic-curve/0.13.8) |
| encoding_rs | 0.8.35 | (Apache-2.0 OR MIT) AND BSD-3-Clause | [Source](https://crates.io/crates/encoding_rs/0.8.35) |
| endian-type | 0.1.2 | MIT | [Source](https://crates.io/crates/endian-type/0.1.2) |
| endian-type | 0.2.0 | MIT | [Source](https://crates.io/crates/endian-type/0.2.0) |
| enum-as-inner | 0.6.1 | MIT/Apache-2.0 | [Source](https://crates.io/crates/enum-as-inner/0.6.1) |
| env_filter | 1.0.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/env_filter/1.0.0) |
| env_home | 0.1.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/env_home/0.1.0) |
| env_logger | 0.11.9 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/env_logger/0.11.9) |
| equivalent | 1.0.2 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/equivalent/1.0.2) |
| erased-serde | 0.3.31 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/erased-serde/0.3.31) |
| erased-serde | 0.4.10 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/erased-serde/0.4.10) |
| errno | 0.3.14 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/errno/0.3.14) |
| event-listener | 5.4.1 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/event-listener/5.4.1) |
| event-listener-strategy | 0.5.4 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/event-listener-strategy/0.5.4) |
| eventsource-stream | 0.2.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/eventsource-stream/0.2.3) |
| extended | 0.1.0 | MIT | [Source](https://crates.io/crates/extended/0.1.0) |
| eyre | 0.6.12 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/eyre/0.6.12) |
| fancy-regex | 0.16.2 | MIT | [Source](https://crates.io/crates/fancy-regex/0.16.2) |
| faster-hex | 0.10.1 | MIT | [Source](https://crates.io/crates/faster-hex/0.10.1) |
| fastrand | 2.5.0 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/fastrand/2.5.0) |
| fd-lock | 4.0.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/fd-lock/4.0.4) |
| fdeflate | 0.3.7 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/fdeflate/0.3.7) |
| ff | 0.13.1 | MIT/Apache-2.0 | [Source](https://crates.io/crates/ff/0.13.1) |
| file-id | 0.2.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/file-id/0.2.3) |
| filedescriptor | 0.8.3 | MIT | [Source](https://crates.io/crates/filedescriptor/0.8.3) |
| filetime | 0.2.27 | MIT/Apache-2.0 | [Source](https://crates.io/crates/filetime/0.2.27) |
| find-crate | 0.6.3 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/find-crate/0.6.3) |
| find-msvc-tools | 0.1.9 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/find-msvc-tools/0.1.9) |
| fixed_decimal | 0.7.2 | Unicode-3.0 | [Source](https://crates.io/crates/fixed_decimal/0.7.2) |
| fixedbitset | 0.5.7 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/fixedbitset/0.5.7) |
| flate2 | 1.1.8 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/flate2/1.1.8) |
| fluent | 0.17.0 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/fluent/0.17.0) |
| fluent-bundle | 0.16.0 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/fluent-bundle/0.16.0) |
| fluent-langneg | 0.13.1 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/fluent-langneg/0.13.1) |
| fluent-syntax | 0.12.0 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/fluent-syntax/0.12.0) |
| fluent-uri | 0.1.4 | MIT | [Source](https://crates.io/crates/fluent-uri/0.1.4) |
| flume | 0.12.0 | Apache-2.0/MIT | [Source](https://crates.io/crates/flume/0.12.0) |
| fnv | 1.0.7 | Apache-2.0 / MIT | [Source](https://crates.io/crates/fnv/1.0.7) |
| foldhash | 0.1.5 | Zlib | [Source](https://crates.io/crates/foldhash/0.1.5) |
| foldhash | 0.2.0 | Zlib | [Source](https://crates.io/crates/foldhash/0.2.0) |
| foreign-types | 0.3.2 | MIT/Apache-2.0 | [Source](https://crates.io/crates/foreign-types/0.3.2) |
| foreign-types-shared | 0.1.1 | MIT/Apache-2.0 | [Source](https://crates.io/crates/foreign-types-shared/0.1.1) |
| form_urlencoded | 1.2.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/form_urlencoded/1.2.2) |
| fs_extra | 1.3.0 | MIT | [Source](https://crates.io/crates/fs_extra/1.3.0) |
| fslock | 0.2.1 | MIT | [Source](https://crates.io/crates/fslock/0.2.1) |
| futures | 0.3.34 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/futures/0.3.34) |
| futures-channel | 0.3.34 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/futures-channel/0.3.34) |
| futures-core | 0.3.34 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/futures-core/0.3.34) |
| futures-executor | 0.3.34 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/futures-executor/0.3.34) |
| futures-intrusive | 0.5.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/futures-intrusive/0.5.0) |
| futures-io | 0.3.34 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/futures-io/0.3.34) |
| futures-macro | 0.3.34 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/futures-macro/0.3.34) |
| futures-sink | 0.3.34 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/futures-sink/0.3.34) |
| futures-task | 0.3.34 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/futures-task/0.3.34) |
| futures-util | 0.3.34 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/futures-util/0.3.34) |
| fxhash | 0.2.1 | Apache-2.0/MIT | [Source](https://crates.io/crates/fxhash/0.2.1) |
| generic-array | 0.14.7 | MIT | [Source](https://crates.io/crates/generic-array/0.14.7) |
| gethostname | 1.1.0 | Apache-2.0 | [Source](https://crates.io/crates/gethostname/1.1.0) |
| getrandom | 0.2.17 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/getrandom/0.2.17) |
| getrandom | 0.3.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/getrandom/0.3.4) |
| getrandom | 0.4.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/getrandom/0.4.2) |
| ghash | 0.5.1 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/ghash/0.5.1) |
| gif | 0.14.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gif/0.14.1) |
| gimli | 0.32.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gimli/0.32.3) |
| gix | 0.89.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix/0.89.0) |
| gix-actor | 0.44.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-actor/0.44.0) |
| gix-chunk | 0.10.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-chunk/0.10.0) |
| gix-command | 0.12.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-command/0.12.0) |
| gix-commitgraph | 0.41.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-commitgraph/0.41.0) |
| gix-config | 0.62.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-config/0.62.0) |
| gix-config-value | 0.21.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-config-value/0.21.0) |
| gix-date | 0.18.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-date/0.18.0) |
| gix-diff | 0.69.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-diff/0.69.0) |
| gix-discover | 0.57.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-discover/0.57.0) |
| gix-error | 0.5.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-error/0.5.0) |
| gix-fs | 0.24.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-fs/0.24.0) |
| gix-glob | 0.29.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-glob/0.29.0) |
| gix-hash | 0.28.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-hash/0.28.0) |
| gix-hashtable | 0.18.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-hashtable/0.18.0) |
| gix-lock | 26.0.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-lock/26.0.0) |
| gix-macros | 0.2.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-macros/0.2.0) |
| gix-object | 0.66.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-object/0.66.0) |
| gix-odb | 0.86.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-odb/0.86.0) |
| gix-pack | 0.76.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-pack/0.76.0) |
| gix-packetline | 0.24.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-packetline/0.24.0) |
| gix-parallel | 0.50.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-parallel/0.50.0) |
| gix-path | 0.14.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-path/0.14.0) |
| gix-protocol | 0.67.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-protocol/0.67.0) |
| gix-quote | 0.10.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-quote/0.10.0) |
| gix-ref | 0.69.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-ref/0.69.0) |
| gix-refspec | 0.47.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-refspec/0.47.0) |
| gix-revision | 0.51.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-revision/0.51.0) |
| gix-revwalk | 0.37.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-revwalk/0.37.0) |
| gix-sec | 0.16.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-sec/0.16.0) |
| gix-shallow | 0.15.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-shallow/0.15.0) |
| gix-tempfile | 26.0.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-tempfile/26.0.0) |
| gix-trace | 0.3.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-trace/0.3.0) |
| gix-transport | 0.61.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-transport/0.61.0) |
| gix-traverse | 0.63.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-traverse/0.63.0) |
| gix-url | 0.40.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-url/0.40.0) |
| gix-utils | 0.5.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-utils/0.5.0) |
| gix-validate | 0.13.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-validate/0.13.0) |
| gix-zlib | 0.3.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/gix-zlib/0.3.0) |
| glob | 0.3.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/glob/0.3.3) |
| globset | 0.4.18 | Unlicense OR MIT | [Source](https://crates.io/crates/globset/0.4.18) |
| group | 0.13.0 | MIT/Apache-2.0 | [Source](https://crates.io/crates/group/0.13.0) |
| gzip-header | 1.0.0 | MIT/Apache-2.0 | [Source](https://crates.io/crates/gzip-header/1.0.0) |
| h2 | 0.4.19 | MIT | [Source](https://crates.io/crates/h2/0.4.19) |
| h3 | 0.0.8 | MIT | [Source](https://github.com/hyperium/h3/tree/e07e69412876f7e26f026bd75a48b2704d8c8283) |
| h3-quinn | 0.0.10 | MIT | [Source](https://github.com/hyperium/h3/tree/e07e69412876f7e26f026bd75a48b2704d8c8283) |
| hash32 | 0.2.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/hash32/0.2.1) |
| hash32 | 0.3.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/hash32/0.3.1) |
| hashbrown | 0.14.5 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/hashbrown/0.14.5) |
| hashbrown | 0.15.5 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/hashbrown/0.15.5) |
| hashbrown | 0.16.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/hashbrown/0.16.1) |
| hashbrown | 0.17.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/hashbrown/0.17.1) |
| hashlink | 0.11.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/hashlink/0.11.0) |
| headers | 0.4.1 | MIT | [Source](https://crates.io/crates/headers/0.4.1) |
| headers-core | 0.3.0 | MIT | [Source](https://crates.io/crates/headers-core/0.3.0) |
| heapless | 0.7.17 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/heapless/0.7.17) |
| heapless | 0.8.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/heapless/0.8.0) |
| heck | 0.5.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/heck/0.5.0) |
| hex | 0.4.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/hex/0.4.3) |
| hickory-proto | 0.25.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/hickory-proto/0.25.2) |
| hickory-resolver | 0.25.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/hickory-resolver/0.25.2) |
| hkdf | 0.12.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/hkdf/0.12.4) |
| hmac | 0.12.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/hmac/0.12.1) |
| hmac | 0.13.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/hmac/0.13.0) |
| home | 0.5.12 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/home/0.5.12) |
| hpke | 0.12.0 | MIT/Apache-2.0 | [Source](https://crates.io/crates/hpke/0.12.0) |
| http | 0.2.12 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/http/0.2.12) |
| http | 1.4.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/http/1.4.0) |
| http-body | 0.4.6 | MIT | [Source](https://crates.io/crates/http-body/0.4.6) |
| http-body | 1.0.1 | MIT | [Source](https://crates.io/crates/http-body/1.0.1) |
| http-body-util | 0.1.3 | MIT | [Source](https://crates.io/crates/http-body-util/0.1.3) |
| http-range-header | 0.4.2 | MIT | [Source](https://crates.io/crates/http-range-header/0.4.2) |
| httparse | 1.10.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/httparse/1.10.1) |
| httpdate | 1.0.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/httpdate/1.0.3) |
| hybrid-array | 0.2.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/hybrid-array/0.2.3) |
| hybrid-array | 0.4.12 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/hybrid-array/0.4.12) |
| hyper | 1.11.1 | MIT | [Source](https://crates.io/crates/hyper/1.11.1) |
| hyper-rustls | 0.27.7 | Apache-2.0 OR ISC OR MIT | [Source](https://crates.io/crates/hyper-rustls/0.27.7) |
| hyper-timeout | 0.5.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/hyper-timeout/0.5.2) |
| hyper-tls | 0.6.0 | MIT/Apache-2.0 | [Source](https://crates.io/crates/hyper-tls/0.6.0) |
| hyper-util | 0.1.20 | MIT | [Source](https://crates.io/crates/hyper-util/0.1.20) |
| i18n-config | 0.4.8 | MIT | [Source](https://crates.io/crates/i18n-config/0.4.8) |
| i18n-embed | 0.16.0 | MIT | [Source](https://crates.io/crates/i18n-embed/0.16.0) |
| i18n-embed-fl | 0.10.1 | MIT | [Source](https://crates.io/crates/i18n-embed-fl/0.10.1) |
| i18n-embed-impl | 0.8.4 | MIT | [Source](https://crates.io/crates/i18n-embed-impl/0.8.4) |
| iana-time-zone | 0.1.65 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/iana-time-zone/0.1.65) |
| icu_calendar | 2.2.1 | Unicode-3.0 | [Source](https://crates.io/crates/icu_calendar/2.2.1) |
| icu_calendar_data | 2.2.0 | Unicode-3.0 | [Source](https://crates.io/crates/icu_calendar_data/2.2.0) |
| icu_collections | 2.2.0 | Unicode-3.0 | [Source](https://crates.io/crates/icu_collections/2.2.0) |
| icu_decimal | 2.2.0 | Unicode-3.0 | [Source](https://crates.io/crates/icu_decimal/2.2.0) |
| icu_decimal_data | 2.2.0 | Unicode-3.0 | [Source](https://crates.io/crates/icu_decimal_data/2.2.0) |
| icu_locale | 2.2.0 | Unicode-3.0 | [Source](https://crates.io/crates/icu_locale/2.2.0) |
| icu_locale_core | 2.2.0 | Unicode-3.0 | [Source](https://crates.io/crates/icu_locale_core/2.2.0) |
| icu_locale_data | 2.2.0 | Unicode-3.0 | [Source](https://crates.io/crates/icu_locale_data/2.2.0) |
| icu_normalizer | 2.2.0 | Unicode-3.0 | [Source](https://crates.io/crates/icu_normalizer/2.2.0) |
| icu_normalizer_data | 2.2.0 | Unicode-3.0 | [Source](https://crates.io/crates/icu_normalizer_data/2.2.0) |
| icu_properties | 2.2.0 | Unicode-3.0 | [Source](https://crates.io/crates/icu_properties/2.2.0) |
| icu_properties_data | 2.2.0 | Unicode-3.0 | [Source](https://crates.io/crates/icu_properties_data/2.2.0) |
| icu_provider | 2.2.0 | Unicode-3.0 | [Source](https://crates.io/crates/icu_provider/2.2.0) |
| ident_case | 1.0.1 | MIT/Apache-2.0 | [Source](https://crates.io/crates/ident_case/1.0.1) |
| idna | 1.1.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/idna/1.1.0) |
| idna_adapter | 1.2.1 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/idna_adapter/1.2.1) |
| ignore | 0.4.30 | Unlicense OR MIT | [Source](https://crates.io/crates/ignore/0.4.30) |
| image | 0.25.9 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/image/0.25.9) |
| image-webp | 0.2.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/image-webp/0.2.4) |
| include_dir | 0.7.4 | MIT | [Source](https://crates.io/crates/include_dir/0.7.4) |
| include_dir_macros | 0.7.4 | MIT | [Source](https://crates.io/crates/include_dir_macros/0.7.4) |
| indenter | 0.3.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/indenter/0.3.4) |
| indexmap | 2.14.0 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/indexmap/2.14.0) |
| indoc | 2.0.7 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/indoc/2.0.7) |
| Inflector | 0.11.4 | BSD-2-Clause | [Source](https://crates.io/crates/Inflector/0.11.4) |
| inout | 0.1.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/inout/0.1.4) |
| inout | 0.2.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/inout/0.2.2) |
| instability | 0.3.11 | MIT | [Source](https://crates.io/crates/instability/0.3.11) |
| intl-memoizer | 0.5.3 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/intl-memoizer/0.5.3) |
| intl_pluralrules | 7.0.2 | Apache-2.0/MIT | [Source](https://crates.io/crates/intl_pluralrules/7.0.2) |
| inventory | 0.3.24 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/inventory/0.3.24) |
| io_tee | 0.1.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/io_tee/0.1.1) |
| ipnet | 2.11.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/ipnet/2.11.0) |
| iri-string | 0.7.10 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/iri-string/0.7.10) |
| is-terminal | 0.4.17 | MIT | [Source](https://crates.io/crates/is-terminal/0.4.17) |
| is_ci | 1.2.0 | ISC | [Source](https://crates.io/crates/is_ci/1.2.0) |
| is_terminal_polyfill | 1.70.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/is_terminal_polyfill/1.70.2) |
| itertools | 0.13.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/itertools/0.13.0) |
| itertools | 0.14.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/itertools/0.14.0) |
| itoa | 1.0.17 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/itoa/1.0.17) |
| ixdtf | 0.6.4 | Unicode-3.0 | [Source](https://crates.io/crates/ixdtf/0.6.4) |
| jiff | 0.2.38 | Unlicense OR MIT | [Source](https://crates.io/crates/jiff/0.2.38) |
| jiff-core | 0.1.1 | Unlicense OR MIT | [Source](https://crates.io/crates/jiff-core/0.1.1) |
| jobserver | 0.1.34 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/jobserver/0.1.34) |
| jsonptr | 0.7.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/jsonptr/0.7.1) |
| jsonwebtoken | 9.3.1 | MIT | [Source](https://crates.io/crates/jsonwebtoken/9.3.1) |
| kasuari | 0.4.12 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/kasuari/0.4.12) |
| keccak | 0.1.6 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/keccak/0.1.6) |
| kem | 0.3.0-pre.0 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/kem/0.3.0-pre.0) |
| keyring | 3.6.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/keyring/3.6.3) |
| lazy_static | 1.5.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/lazy_static/1.5.0) |
| libbz2-rs-sys | 0.2.5 | bzip2-1.0.6 | [Source](https://crates.io/crates/libbz2-rs-sys/0.2.5) |
| libc | 0.2.186 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/libc/0.2.186) |
| libloading | 0.8.9 | ISC | [Source](https://crates.io/crates/libloading/0.8.9) |
| libm | 0.2.16 | MIT | [Source](https://crates.io/crates/libm/0.2.16) |
| libsqlite3-sys | 0.39.1 | MIT | [Source](https://crates.io/crates/libsqlite3-sys/0.39.1) |
| line-clipping | 0.3.7 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/line-clipping/0.3.7) |
| link-section | 0.17.2 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/link-section/0.17.2) |
| linked-hash-map | 0.5.6 | MIT/Apache-2.0 | [Source](https://crates.io/crates/linked-hash-map/0.5.6) |
| linkify | 0.11.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/linkify/0.11.0) |
| linktime-proc-macro | 0.1.0 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/linktime-proc-macro/0.1.0) |
| litemap | 0.8.1 | Unicode-3.0 | [Source](https://crates.io/crates/litemap/0.8.1) |
| litrs | 1.0.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/litrs/1.0.0) |
| lock_api | 0.4.14 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/lock_api/0.4.14) |
| lock_free_hashtable | 0.1.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/lock_free_hashtable/0.1.4) |
| log | 0.4.34 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/log/0.4.34) |
| logos | 0.15.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/logos/0.15.1) |
| logos-codegen | 0.15.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/logos-codegen/0.15.1) |
| logos-derive | 0.15.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/logos-derive/0.15.1) |
| lru | 0.18.2 | MIT | [Source](https://crates.io/crates/lru/0.18.2) |
| lru-slab | 0.1.2 | MIT OR Apache-2.0 OR Zlib | [Source](https://crates.io/crates/lru-slab/0.1.2) |
| lsp-types | 0.97.0 | MIT | [Source](https://crates.io/crates/lsp-types/0.97.0) |
| lzma-rust2 | 0.22.0 | Apache-2.0 | [Source](https://crates.io/crates/lzma-rust2/0.22.0) |
| maplit | 1.0.2 | MIT/Apache-2.0 | [Source](https://crates.io/crates/maplit/1.0.2) |
| matchers | 0.2.0 | MIT | [Source](https://crates.io/crates/matchers/0.2.0) |
| matchit | 0.8.4 | MIT AND BSD-3-Clause | [Source](https://crates.io/crates/matchit/0.8.4) |
| matchit | 0.9.1 | MIT AND BSD-3-Clause | [Source](https://crates.io/crates/matchit/0.9.1) |
| md5 | 0.8.0 | Apache-2.0/MIT | [Source](https://crates.io/crates/md5/0.8.0) |
| memchr | 2.8.1 | Unlicense OR MIT | [Source](https://crates.io/crates/memchr/2.8.1) |
| memmap2 | 0.9.11 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/memmap2/0.9.11) |
| memoffset | 0.9.1 | MIT | [Source](https://crates.io/crates/memoffset/0.9.1) |
| mime | 0.3.17 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/mime/0.3.17) |
| mime_guess | 2.0.5 | MIT | [Source](https://crates.io/crates/mime_guess/2.0.5) |
| minimal-lexical | 0.2.1 | MIT/Apache-2.0 | [Source](https://crates.io/crates/minimal-lexical/0.2.1) |
| miniz_oxide | 0.8.9 | MIT OR Zlib OR Apache-2.0 | [Source](https://crates.io/crates/miniz_oxide/0.8.9) |
| mio | 1.2.4 | MIT | [Source](https://crates.io/crates/mio/1.2.4) |
| ml-kem | 0.2.3 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/ml-kem/0.2.3) |
| moka | 0.12.13 | (MIT OR Apache-2.0) AND Apache-2.0 | [Source](https://crates.io/crates/moka/0.12.13) |
| moxcms | 0.7.11 | BSD-3-Clause OR Apache-2.0 | [Source](https://crates.io/crates/moxcms/0.7.11) |
| multimap | 0.10.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/multimap/0.10.1) |
| native-tls | 0.2.14 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/native-tls/0.2.14) |
| nibble_vec | 0.1.0 | MIT | [Source](https://crates.io/crates/nibble_vec/0.1.0) |
| nix | 0.28.0 | MIT | [Source](https://crates.io/crates/nix/0.28.0) |
| nix | 0.30.1 | MIT | [Source](https://crates.io/crates/nix/0.30.1) |
| nix | 0.31.3 | MIT | [Source](https://crates.io/crates/nix/0.31.3) |
| nom | 7.1.3 | MIT | [Source](https://crates.io/crates/nom/7.1.3) |
| nom | 8.0.0 | MIT | [Source](https://crates.io/crates/nom/8.0.0) |
| nonempty | 0.12.0 | MIT | [Source](https://crates.io/crates/nonempty/0.12.0) |
| notify | 8.2.0 | CC0-1.0 | [Source](https://crates.io/crates/notify/8.2.0) |
| notify-types | 2.1.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/notify-types/2.1.0) |
| nu-ansi-term | 0.50.3 | MIT | [Source](https://crates.io/crates/nu-ansi-term/0.50.3) |
| nucleo | 0.5.0 | MPL-2.0 | [Source](https://github.com/helix-editor/nucleo/tree/4253de9faabb4e5c6d81d946a5e35a90f87347ee) |
| nucleo-matcher | 0.3.1 | MPL-2.0 | [Source](https://github.com/helix-editor/nucleo/tree/4253de9faabb4e5c6d81d946a5e35a90f87347ee) |
| num-bigint | 0.4.6 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/num-bigint/0.4.6) |
| num-complex | 0.4.6 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/num-complex/0.4.6) |
| num-conv | 0.2.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/num-conv/0.2.2) |
| num-integer | 0.1.46 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/num-integer/0.1.46) |
| num-traits | 0.2.19 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/num-traits/0.2.19) |
| num_cpus | 1.17.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/num_cpus/1.17.0) |
| num_threads | 0.1.7 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/num_threads/0.1.7) |
| oauth2 | 5.0.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/oauth2/5.0.0) |
| object | 0.37.3 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/object/0.37.3) |
| oid-registry | 0.8.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/oid-registry/0.8.1) |
| once_cell | 1.21.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/once_cell/1.21.4) |
| opaque-debug | 0.3.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/opaque-debug/0.3.1) |
| openssl | 0.10.82 | Apache-2.0 | [Source](https://crates.io/crates/openssl/0.10.82) |
| openssl-macros | 0.1.1 | MIT/Apache-2.0 | [Source](https://crates.io/crates/openssl-macros/0.1.1) |
| openssl-probe | 0.1.6 | MIT/Apache-2.0 | [Source](https://crates.io/crates/openssl-probe/0.1.6) |
| openssl-probe | 0.2.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/openssl-probe/0.2.1) |
| openssl-sys | 0.9.118 | MIT | [Source](https://crates.io/crates/openssl-sys/0.9.118) |
| opentelemetry | 0.31.0 | Apache-2.0 | [Source](https://crates.io/crates/opentelemetry/0.31.0) |
| opentelemetry-appender-tracing | 0.31.1 | Apache-2.0 | [Source](https://crates.io/crates/opentelemetry-appender-tracing/0.31.1) |
| opentelemetry-http | 0.31.0 | Apache-2.0 | [Source](https://crates.io/crates/opentelemetry-http/0.31.0) |
| opentelemetry-otlp | 0.31.0 | Apache-2.0 | [Source](https://crates.io/crates/opentelemetry-otlp/0.31.0) |
| opentelemetry-proto | 0.31.0 | Apache-2.0 | [Source](https://crates.io/crates/opentelemetry-proto/0.31.0) |
| opentelemetry-semantic-conventions | 0.31.0 | Apache-2.0 | [Source](https://crates.io/crates/opentelemetry-semantic-conventions/0.31.0) |
| opentelemetry_sdk | 0.31.0 | Apache-2.0 | [Source](https://crates.io/crates/opentelemetry_sdk/0.31.0) |
| option-ext | 0.2.0 | MPL-2.0 | [Source](https://crates.io/crates/option-ext/0.2.0) |
| os_info | 3.14.0 | MIT | [Source](https://crates.io/crates/os_info/3.14.0) |
| outref | 0.5.2 | MIT | [Source](https://crates.io/crates/outref/0.5.2) |
| owo-colors | 4.3.0 | MIT | [Source](https://crates.io/crates/owo-colors/4.3.0) |
| p256 | 0.13.2 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/p256/0.13.2) |
| pagable | 0.4.1 | Apache-2.0 | [Source](https://crates.io/crates/pagable/0.4.1) |
| pagable_derive | 0.4.1 | Apache-2.0 | [Source](https://crates.io/crates/pagable_derive/0.4.1) |
| parking | 2.2.1 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/parking/2.2.1) |
| parking_lot | 0.12.5 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/parking_lot/0.12.5) |
| parking_lot_core | 0.9.12 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/parking_lot_core/0.9.12) |
| paste | 1.0.15 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/paste/1.0.15) |
| pastey | 0.2.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/pastey/0.2.1) |
| pathdiff | 0.2.3 | MIT/Apache-2.0 | [Source](https://crates.io/crates/pathdiff/0.2.3) |
| pbkdf2 | 0.12.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/pbkdf2/0.12.2) |
| pbkdf2 | 0.13.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/pbkdf2/0.13.0) |
| pem | 3.0.6 | MIT | [Source](https://crates.io/crates/pem/3.0.6) |
| pem-rfc7468 | 0.7.0 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/pem-rfc7468/0.7.0) |
| percent-encoding | 2.3.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/percent-encoding/2.3.2) |
| petgraph | 0.8.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/petgraph/0.8.3) |
| pin-project | 1.1.10 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/pin-project/1.1.10) |
| pin-project-internal | 1.1.10 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/pin-project-internal/1.1.10) |
| pin-project-lite | 0.2.16 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/pin-project-lite/0.2.16) |
| pin-utils | 0.1.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/pin-utils/0.1.0) |
| pkcs8 | 0.10.2 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/pkcs8/0.10.2) |
| pkg-config | 0.3.32 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/pkg-config/0.3.32) |
| plist | 1.10.0 | MIT | [Source](https://crates.io/crates/plist/1.10.0) |
| png | 0.18.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/png/0.18.1) |
| poly1305 | 0.8.0 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/poly1305/0.8.0) |
| polyval | 0.6.2 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/polyval/0.6.2) |
| portable-atomic | 1.13.1 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/portable-atomic/1.13.1) |
| portable-pty | 0.9.0 | MIT | [Source](https://crates.io/crates/portable-pty/0.9.0) |
| postcard | 1.1.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/postcard/1.1.3) |
| potential_utf | 0.1.4 | Unicode-3.0 | [Source](https://crates.io/crates/potential_utf/0.1.4) |
| powerfmt | 0.2.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/powerfmt/0.2.0) |
| ppv-lite86 | 0.2.21 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/ppv-lite86/0.2.21) |
| predicates | 3.1.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/predicates/3.1.3) |
| predicates-core | 1.0.9 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/predicates-core/1.0.9) |
| predicates-tree | 1.0.12 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/predicates-tree/1.0.12) |
| prettyplease | 0.2.37 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/prettyplease/0.2.37) |
| primeorder | 0.13.6 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/primeorder/0.13.6) |
| proc-macro-crate | 3.4.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/proc-macro-crate/3.4.0) |
| proc-macro-error-attr3 | 3.1.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/proc-macro-error-attr3/3.1.1) |
| proc-macro-error3 | 3.1.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/proc-macro-error3/3.1.1) |
| proc-macro2 | 1.0.106 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/proc-macro2/1.0.106) |
| process-wrap | 10.0.0 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/process-wrap/10.0.0) |
| prodash | 31.0.1 | MIT | [Source](https://crates.io/crates/prodash/31.0.1) |
| prost | 0.14.3 | Apache-2.0 | [Source](https://crates.io/crates/prost/0.14.3) |
| prost-build | 0.14.3 | Apache-2.0 | [Source](https://crates.io/crates/prost-build/0.14.3) |
| prost-derive | 0.14.3 | Apache-2.0 | [Source](https://crates.io/crates/prost-derive/0.14.3) |
| prost-types | 0.14.3 | Apache-2.0 | [Source](https://crates.io/crates/prost-types/0.14.3) |
| protoc-bin-vendored | 3.2.0 | MIT | [Source](https://crates.io/crates/protoc-bin-vendored/3.2.0) |
| protoc-bin-vendored-linux-aarch_64 | 3.2.0 | MIT | [Source](https://crates.io/crates/protoc-bin-vendored-linux-aarch_64/3.2.0) |
| protoc-bin-vendored-linux-ppcle_64 | 3.2.0 | MIT | [Source](https://crates.io/crates/protoc-bin-vendored-linux-ppcle_64/3.2.0) |
| protoc-bin-vendored-linux-s390_64 | 3.2.0 | MIT | [Source](https://crates.io/crates/protoc-bin-vendored-linux-s390_64/3.2.0) |
| protoc-bin-vendored-linux-x86_32 | 3.2.0 | MIT | [Source](https://crates.io/crates/protoc-bin-vendored-linux-x86_32/3.2.0) |
| protoc-bin-vendored-linux-x86_64 | 3.2.0 | MIT | [Source](https://crates.io/crates/protoc-bin-vendored-linux-x86_64/3.2.0) |
| protoc-bin-vendored-macos-aarch_64 | 3.2.0 | MIT | [Source](https://crates.io/crates/protoc-bin-vendored-macos-aarch_64/3.2.0) |
| protoc-bin-vendored-macos-x86_64 | 3.2.0 | MIT | [Source](https://crates.io/crates/protoc-bin-vendored-macos-x86_64/3.2.0) |
| protoc-bin-vendored-win32 | 3.2.0 | MIT | [Source](https://crates.io/crates/protoc-bin-vendored-win32/3.2.0) |
| psl | 2.1.184 | MIT/Apache-2.0 | [Source](https://crates.io/crates/psl/2.1.184) |
| psl-types | 2.0.11 | MIT/Apache-2.0 | [Source](https://crates.io/crates/psl-types/2.0.11) |
| publicsuffix | 2.3.0 | MIT/Apache-2.0 | [Source](https://crates.io/crates/publicsuffix/2.3.0) |
| pulldown-cmark | 0.10.3 | MIT | [Source](https://crates.io/crates/pulldown-cmark/0.10.3) |
| pulldown-cmark-escape | 0.10.1 | MIT | [Source](https://crates.io/crates/pulldown-cmark-escape/0.10.1) |
| pxfm | 0.1.27 | BSD-3-Clause OR Apache-2.0 | [Source](https://crates.io/crates/pxfm/0.1.27) |
| quick-error | 2.0.1 | MIT/Apache-2.0 | [Source](https://crates.io/crates/quick-error/2.0.1) |
| quick-xml | 0.41.0 | MIT | [Source](https://crates.io/crates/quick-xml/0.41.0) |
| quickcheck | 1.1.0 | Unlicense OR MIT | [Source](https://crates.io/crates/quickcheck/1.1.0) |
| quinn | 0.11.9 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/quinn/0.11.9) |
| quinn-proto | 0.11.19 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/quinn-proto/0.11.19) |
| quinn-udp | 0.5.16 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/quinn-udp/0.5.16) |
| quote | 1.0.45 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/quote/1.0.45) |
| radix_trie | 0.2.1 | MIT | [Source](https://crates.io/crates/radix_trie/0.2.1) |
| radix_trie | 0.3.0 | MIT | [Source](https://crates.io/crates/radix_trie/0.3.0) |
| rama-core | 0.3.0-alpha.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rama-core/0.3.0-alpha.4) |
| rama-dns | 0.3.0-alpha.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rama-dns/0.3.0-alpha.4) |
| rama-error | 0.3.0-alpha.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rama-error/0.3.0-alpha.4) |
| rama-http | 0.3.0-alpha.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rama-http/0.3.0-alpha.4) |
| rama-http-backend | 0.3.0-alpha.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rama-http-backend/0.3.0-alpha.4) |
| rama-http-core | 0.3.0-alpha.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rama-http-core/0.3.0-alpha.4) |
| rama-http-headers | 0.3.0-alpha.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rama-http-headers/0.3.0-alpha.4) |
| rama-http-types | 0.3.0-alpha.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rama-http-types/0.3.0-alpha.4) |
| rama-macros | 0.3.0-alpha.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rama-macros/0.3.0-alpha.4) |
| rama-net | 0.3.0-alpha.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rama-net/0.3.0-alpha.4) |
| rama-socks5 | 0.3.0-alpha.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rama-socks5/0.3.0-alpha.4) |
| rama-tcp | 0.3.0-alpha.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rama-tcp/0.3.0-alpha.4) |
| rama-tls-rustls | 0.3.0-alpha.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rama-tls-rustls/0.3.0-alpha.4) |
| rama-udp | 0.3.0-alpha.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rama-udp/0.3.0-alpha.4) |
| rama-unix | 0.3.0-alpha.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rama-unix/0.3.0-alpha.4) |
| rama-utils | 0.3.0-alpha.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rama-utils/0.3.0-alpha.4) |
| rand | 0.10.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rand/0.10.1) |
| rand | 0.8.6 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rand/0.8.6) |
| rand | 0.9.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rand/0.9.3) |
| rand_chacha | 0.3.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rand_chacha/0.3.1) |
| rand_chacha | 0.9.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rand_chacha/0.9.0) |
| rand_core | 0.10.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rand_core/0.10.1) |
| rand_core | 0.6.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rand_core/0.6.4) |
| rand_core | 0.9.5 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rand_core/0.9.5) |
| rand_pcg | 0.10.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rand_pcg/0.10.2) |
| rand_regex | 0.18.1 | MIT | [Source](https://crates.io/crates/rand_regex/0.18.1) |
| ratatui | 0.30.2 | MIT | [Source](https://crates.io/crates/ratatui/0.30.2) |
| ratatui-core | 0.1.2 | MIT | [Source](https://crates.io/crates/ratatui-core/0.1.2) |
| ratatui-crossterm | 0.1.2 | MIT | [Source](https://crates.io/crates/ratatui-crossterm/0.1.2) |
| ratatui-macros | 0.7.2 | MIT | [Source](https://crates.io/crates/ratatui-macros/0.7.2) |
| ratatui-widgets | 0.3.2 | MIT | [Source](https://crates.io/crates/ratatui-widgets/0.3.2) |
| rayon | 1.11.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rayon/1.11.0) |
| rayon-core | 1.13.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rayon-core/1.13.0) |
| rcgen | 0.14.9 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rcgen/0.14.9) |
| ref-cast | 1.0.25 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/ref-cast/1.0.25) |
| ref-cast-impl | 1.0.25 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/ref-cast-impl/1.0.25) |
| regex | 1.12.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/regex/1.12.3) |
| regex-automata | 0.4.13 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/regex-automata/0.4.13) |
| regex-lite | 0.1.8 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/regex-lite/0.1.8) |
| regex-syntax | 0.8.8 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/regex-syntax/0.8.8) |
| reqwest | 0.12.28 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/reqwest/0.12.28) |
| reqwest | 0.13.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/reqwest/0.13.4) |
| resb | 0.1.2 | Unicode-3.0 | [Source](https://crates.io/crates/resb/0.1.2) |
| resolv-conf | 0.7.6 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/resolv-conf/0.7.6) |
| rfc6979 | 0.4.0 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/rfc6979/0.4.0) |
| ring | 0.17.14 | Apache-2.0 AND ISC | [Source](https://crates.io/crates/ring/0.17.14) |
| rmcp | 3.6.0 | Apache-2.0 | [Source](https://github.com/modelcontextprotocol/rust-sdk/tree/b11a40d889e022087d7f2b8cd23aa28e19ceaf5b) |
| rmcp-macros | 3.6.0 | Apache-2.0 | [Source](https://github.com/modelcontextprotocol/rust-sdk/tree/b11a40d889e022087d7f2b8cd23aa28e19ceaf5b) |
| runfiles | 0.1.0 | Apache-2.0 | [Source](https://github.com/dzbarsky/rules_rust/tree/b56cbaa8465e74127f1ea216f813cd377295ad81) |
| rust-embed | 8.11.0 | MIT | [Source](https://crates.io/crates/rust-embed/8.11.0) |
| rust-embed-impl | 8.11.0 | MIT | [Source](https://crates.io/crates/rust-embed-impl/8.11.0) |
| rust-embed-utils | 8.11.0 | MIT | [Source](https://crates.io/crates/rust-embed-utils/8.11.0) |
| rust-stemmers | 1.2.0 | MIT/BSD-3-Clause | [Source](https://crates.io/crates/rust-stemmers/1.2.0) |
| rustc-demangle | 0.1.27 | MIT/Apache-2.0 | [Source](https://crates.io/crates/rustc-demangle/0.1.27) |
| rustc-hash | 2.1.1 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/rustc-hash/2.1.1) |
| rustc_version | 0.4.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rustc_version/0.4.1) |
| rusticata-macros | 4.1.0 | MIT/Apache-2.0 | [Source](https://crates.io/crates/rusticata-macros/4.1.0) |
| rustix | 0.38.44 | Apache-2.0 WITH LLVM-exception OR Apache-2.0 OR MIT | [Source](https://crates.io/crates/rustix/0.38.44) |
| rustix | 1.1.4 | Apache-2.0 WITH LLVM-exception OR Apache-2.0 OR MIT | [Source](https://crates.io/crates/rustix/1.1.4) |
| rustls | 0.23.46 | Apache-2.0 OR ISC OR MIT | [Source](https://crates.io/crates/rustls/0.23.46) |
| rustls-native-certs | 0.8.3 | Apache-2.0 OR ISC OR MIT | [Source](https://crates.io/crates/rustls-native-certs/0.8.3) |
| rustls-pki-types | 1.14.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rustls-pki-types/1.14.0) |
| rustls-webpki | 0.103.16 | ISC | [Source](https://crates.io/crates/rustls-webpki/0.103.16) |
| rustversion | 1.0.22 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/rustversion/1.0.22) |
| rustyline | 14.0.0 | MIT | [Source](https://crates.io/crates/rustyline/14.0.0) |
| ryu | 1.0.22 | Apache-2.0 OR BSL-1.0 | [Source](https://crates.io/crates/ryu/1.0.22) |
| salsa20 | 0.10.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/salsa20/0.10.2) |
| same-file | 1.0.6 | Unlicense/MIT | [Source](https://crates.io/crates/same-file/1.0.6) |
| schemafy | 0.5.2 | MIT | [Source](https://crates.io/crates/schemafy/0.5.2) |
| schemafy_core | 0.5.2 | MIT | [Source](https://crates.io/crates/schemafy_core/0.5.2) |
| schemafy_lib | 0.5.2 | MIT | [Source](https://crates.io/crates/schemafy_lib/0.5.2) |
| schemars | 0.8.22 | MIT | [Source](https://crates.io/crates/schemars/0.8.22) |
| schemars | 1.2.1 | MIT | [Source](https://crates.io/crates/schemars/1.2.1) |
| schemars_derive | 0.8.22 | MIT | [Source](https://crates.io/crates/schemars_derive/0.8.22) |
| schemars_derive | 1.2.1 | MIT | [Source](https://crates.io/crates/schemars_derive/1.2.1) |
| scopeguard | 1.2.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/scopeguard/1.2.0) |
| scrypt | 0.11.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/scrypt/0.11.0) |
| sec1 | 0.7.3 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/sec1/0.7.3) |
| secrecy | 0.10.3 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/secrecy/0.10.3) |
| self_cell | 1.2.2 | Apache-2.0 OR GPL-2.0-only | [Source](https://crates.io/crates/self_cell/1.2.2) |
| semver | 1.0.27 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/semver/1.0.27) |
| sentry | 0.46.1 | MIT | [Source](https://crates.io/crates/sentry/0.46.1) |
| sentry-core | 0.46.1 | MIT | [Source](https://crates.io/crates/sentry-core/0.46.1) |
| sentry-types | 0.46.1 | MIT | [Source](https://crates.io/crates/sentry-types/0.46.1) |
| sequence_trie | 0.3.6 | MIT/Apache-2.0 | [Source](https://crates.io/crates/sequence_trie/0.3.6) |
| serde | 1.0.228 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/serde/1.0.228) |
| serde_core | 1.0.228 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/serde_core/1.0.228) |
| serde_derive | 1.0.228 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/serde_derive/1.0.228) |
| serde_derive_internals | 0.29.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/serde_derive_internals/0.29.1) |
| serde_html_form | 0.3.2 | MIT | [Source](https://crates.io/crates/serde_html_form/0.3.2) |
| serde_ignored | 0.1.14 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/serde_ignored/0.1.14) |
| serde_json | 1.0.149 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/serde_json/1.0.149) |
| serde_path_to_error | 0.1.20 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/serde_path_to_error/0.1.20) |
| serde_repr | 0.1.20 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/serde_repr/0.1.20) |
| serde_spanned | 1.0.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/serde_spanned/1.0.4) |
| serde_urlencoded | 0.7.1 | MIT/Apache-2.0 | [Source](https://crates.io/crates/serde_urlencoded/0.7.1) |
| serde_with | 3.17.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/serde_with/3.17.0) |
| serde_with_macros | 3.17.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/serde_with_macros/3.17.0) |
| serde_yaml | 0.9.34+deprecated | MIT OR Apache-2.0 | [Source](https://crates.io/crates/serde_yaml/0.9.34%2Bdeprecated) |
| serial2 | 0.2.33 | BSD-2-Clause OR Apache-2.0 | [Source](https://crates.io/crates/serial2/0.2.33) |
| sha1 | 0.10.6 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/sha1/0.10.6) |
| sha1 | 0.11.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/sha1/0.11.0) |
| sha1_smol | 1.0.1 | BSD-3-Clause | [Source](https://crates.io/crates/sha1_smol/1.0.1) |
| sha1dc | 0.1.5 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/sha1dc/0.1.5) |
| sha2 | 0.10.9 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/sha2/0.10.9) |
| sha2 | 0.11.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/sha2/0.11.0) |
| sha3 | 0.10.9 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/sha3/0.10.9) |
| sharded-slab | 0.1.7 | MIT | [Source](https://crates.io/crates/sharded-slab/0.1.7) |
| shell-words | 1.1.1 | MIT/Apache-2.0 | [Source](https://crates.io/crates/shell-words/1.1.1) |
| shlex | 1.3.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/shlex/1.3.0) |
| signal-hook | 0.3.18 | Apache-2.0/MIT | [Source](https://crates.io/crates/signal-hook/0.3.18) |
| signal-hook-mio | 0.2.5 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/signal-hook-mio/0.2.5) |
| signal-hook-registry | 1.4.8 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/signal-hook-registry/1.4.8) |
| signature | 2.2.0 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/signature/2.2.0) |
| simd-adler32 | 0.3.8 | MIT | [Source](https://crates.io/crates/simd-adler32/0.3.8) |
| simdutf8 | 0.1.5 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/simdutf8/0.1.5) |
| similar | 2.7.0 | Apache-2.0 | [Source](https://crates.io/crates/similar/2.7.0) |
| simple_asn1 | 0.6.4 | ISC | [Source](https://crates.io/crates/simple_asn1/0.6.4) |
| slab | 0.4.12 | MIT | [Source](https://crates.io/crates/slab/0.4.12) |
| smallvec | 1.15.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/smallvec/1.15.1) |
| smawk | 0.3.2 | MIT | [Source](https://crates.io/crates/smawk/0.3.2) |
| smol_str | 0.3.5 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/smol_str/0.3.5) |
| socket2 | 0.6.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/socket2/0.6.3) |
| sorted_vector_map | 0.2.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/sorted_vector_map/0.2.1) |
| spiffe | 0.18.0 | Apache-2.0 | [Source](https://crates.io/crates/spiffe/0.18.0) |
| spin | 0.9.8 | MIT | [Source](https://crates.io/crates/spin/0.9.8) |
| spki | 0.7.3 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/spki/0.7.3) |
| sqlx | 0.9.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/sqlx/0.9.0) |
| sqlx-core | 0.9.0 | MIT OR Apache-2.0 | [Source](https://github.com/transact-rs/sqlx/tree/10462fa4414c6c7f1ed1d39bb31678e3b726878c) |
| sqlx-macros | 0.9.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/sqlx-macros/0.9.0) |
| sqlx-macros-core | 0.9.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/sqlx-macros-core/0.9.0) |
| sqlx-sqlite | 0.9.0 | MIT OR Apache-2.0 | [Source](https://github.com/transact-rs/sqlx/tree/10462fa4414c6c7f1ed1d39bb31678e3b726878c) |
| sse-stream | 0.2.5 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/sse-stream/0.2.5) |
| stable_deref_trait | 1.2.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/stable_deref_trait/1.2.1) |
| starlark | 0.14.2 | Apache-2.0 | [Source](https://crates.io/crates/starlark/0.14.2) |
| starlark_derive | 0.14.2 | Apache-2.0 | [Source](https://crates.io/crates/starlark_derive/0.14.2) |
| starlark_map | 0.14.2 | Apache-2.0 | [Source](https://crates.io/crates/starlark_map/0.14.2) |
| starlark_syntax | 0.14.2 | Apache-2.0 | [Source](https://crates.io/crates/starlark_syntax/0.14.2) |
| static_assertions | 1.1.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/static_assertions/1.1.0) |
| static_interner | 0.1.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/static_interner/0.1.2) |
| stop-words | 0.9.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/stop-words/0.9.0) |
| strck | 1.0.0 | MIT | [Source](https://crates.io/crates/strck/1.0.0) |
| streaming-iterator | 0.1.9 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/streaming-iterator/0.1.9) |
| strong_hash | 0.1.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/strong_hash/0.1.0) |
| strong_hash_derive | 0.1.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/strong_hash_derive/0.1.0) |
| strsim | 0.10.0 | MIT | [Source](https://crates.io/crates/strsim/0.10.0) |
| strsim | 0.11.1 | MIT | [Source](https://crates.io/crates/strsim/0.11.1) |
| strum | 0.27.2 | MIT | [Source](https://crates.io/crates/strum/0.27.2) |
| strum | 0.28.0 | MIT | [Source](https://crates.io/crates/strum/0.28.0) |
| strum_macros | 0.27.2 | MIT | [Source](https://crates.io/crates/strum_macros/0.27.2) |
| strum_macros | 0.28.0 | MIT | [Source](https://crates.io/crates/strum_macros/0.28.0) |
| subtle | 2.6.1 | BSD-3-Clause | [Source](https://crates.io/crates/subtle/2.6.1) |
| supports-color | 2.1.0 | Apache-2.0 | [Source](https://crates.io/crates/supports-color/2.1.0) |
| supports-color | 3.0.2 | Apache-2.0 | [Source](https://crates.io/crates/supports-color/3.0.2) |
| symphonia | 0.6.0 | MPL-2.0 | [Source](https://crates.io/crates/symphonia/0.6.0) |
| symphonia-bundle-mp3 | 0.6.0 | MPL-2.0 | [Source](https://crates.io/crates/symphonia-bundle-mp3/0.6.0) |
| symphonia-common | 0.6.0 | MPL-2.0 | [Source](https://crates.io/crates/symphonia-common/0.6.0) |
| symphonia-core | 0.6.0 | MPL-2.0 | [Source](https://crates.io/crates/symphonia-core/0.6.0) |
| symphonia-format-isomp4 | 0.6.0 | MPL-2.0 | [Source](https://crates.io/crates/symphonia-format-isomp4/0.6.0) |
| symphonia-format-mkv | 0.6.0 | MPL-2.0 | [Source](https://crates.io/crates/symphonia-format-mkv/0.6.0) |
| symphonia-format-ogg | 0.6.0 | MPL-2.0 | [Source](https://crates.io/crates/symphonia-format-ogg/0.6.0) |
| symphonia-format-riff | 0.6.0 | MPL-2.0 | [Source](https://crates.io/crates/symphonia-format-riff/0.6.0) |
| symphonia-metadata | 0.6.0 | MPL-2.0 | [Source](https://crates.io/crates/symphonia-metadata/0.6.0) |
| syn | 1.0.109 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/syn/1.0.109) |
| syn | 2.0.117 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/syn/2.0.117) |
| syn | 3.0.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/syn/3.0.3) |
| sync_wrapper | 1.0.2 | Apache-2.0 | [Source](https://crates.io/crates/sync_wrapper/1.0.2) |
| synstructure | 0.13.2 | MIT | [Source](https://crates.io/crates/synstructure/0.13.2) |
| syntect | 5.3.0 | MIT | [Source](https://crates.io/crates/syntect/5.3.0) |
| sys-locale | 0.3.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/sys-locale/0.3.2) |
| tagptr | 0.2.0 | MIT/Apache-2.0 | [Source](https://crates.io/crates/tagptr/0.2.0) |
| take_mut | 0.2.2 | MIT | [Source](https://crates.io/crates/take_mut/0.2.2) |
| tar | 0.4.45 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/tar/0.4.45) |
| tempfile | 3.27.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/tempfile/3.27.0) |
| temporal_capi | 0.2.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/temporal_capi/0.2.3) |
| temporal_rs | 0.2.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/temporal_rs/0.2.3) |
| termcolor | 1.4.1 | Unlicense OR MIT | [Source](https://crates.io/crates/termcolor/1.4.1) |
| terminal_size | 0.4.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/terminal_size/0.4.3) |
| termtree | 0.5.1 | MIT | [Source](https://crates.io/crates/termtree/0.5.1) |
| textwrap | 0.11.0 | MIT | [Source](https://crates.io/crates/textwrap/0.11.0) |
| textwrap | 0.16.2 | MIT | [Source](https://crates.io/crates/textwrap/0.16.2) |
| thiserror | 1.0.69 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/thiserror/1.0.69) |
| thiserror | 2.0.18 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/thiserror/2.0.18) |
| thiserror-impl | 1.0.69 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/thiserror-impl/1.0.69) |
| thiserror-impl | 2.0.18 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/thiserror-impl/2.0.18) |
| thiserror-impl-no-std | 2.0.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/thiserror-impl-no-std/2.0.2) |
| thiserror-no-std | 2.0.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/thiserror-no-std/2.0.2) |
| thread_local | 1.1.9 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/thread_local/1.1.9) |
| time | 0.3.55 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/time/0.3.55) |
| time-core | 0.1.9 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/time-core/0.1.9) |
| time-macros | 0.2.32 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/time-macros/0.2.32) |
| timezone_provider | 0.2.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/timezone_provider/0.2.3) |
| tiny_http | 0.12.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/tiny_http/0.12.0) |
| tinystr | 0.8.3 | Unicode-3.0 | [Source](https://crates.io/crates/tinystr/0.8.3) |
| tinyvec | 1.10.0 | Zlib OR Apache-2.0 OR MIT | [Source](https://crates.io/crates/tinyvec/1.10.0) |
| tinyvec_macros | 0.1.1 | MIT OR Apache-2.0 OR Zlib | [Source](https://crates.io/crates/tinyvec_macros/0.1.1) |
| tokio | 1.52.3 | MIT | [Source](https://crates.io/crates/tokio/1.52.3) |
| tokio-graceful | 0.2.2 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/tokio-graceful/0.2.2) |
| tokio-macros | 2.7.0 | MIT | [Source](https://crates.io/crates/tokio-macros/2.7.0) |
| tokio-native-tls | 0.3.1 | MIT | [Source](https://crates.io/crates/tokio-native-tls/0.3.1) |
| tokio-rustls | 0.26.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/tokio-rustls/0.26.4) |
| tokio-stream | 0.1.18 | MIT | [Source](https://crates.io/crates/tokio-stream/0.1.18) |
| tokio-test | 0.4.5 | MIT | [Source](https://crates.io/crates/tokio-test/0.4.5) |
| tokio-tungstenite | 0.28.0 | MIT | [Source](https://github.com/openai-oss-forks/tokio-tungstenite/tree/7447c427513cfe685f236e1ac0513c4ea3dd9c0b) |
| tokio-util | 0.7.18 | MIT | [Source](https://crates.io/crates/tokio-util/0.7.18) |
| toml | 0.5.11 | MIT/Apache-2.0 | [Source](https://crates.io/crates/toml/0.5.11) |
| toml | 0.9.11+spec-1.1.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/toml/0.9.11%2Bspec-1.1.0) |
| toml_datetime | 0.7.5+spec-1.1.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/toml_datetime/0.7.5%2Bspec-1.1.0) |
| toml_edit | 0.23.10+spec-1.0.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/toml_edit/0.23.10%2Bspec-1.0.0) |
| toml_edit | 0.24.0+spec-1.1.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/toml_edit/0.24.0%2Bspec-1.1.0) |
| toml_parser | 1.1.3+spec-1.1.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/toml_parser/1.1.3%2Bspec-1.1.0) |
| toml_writer | 1.0.6+spec-1.1.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/toml_writer/1.0.6%2Bspec-1.1.0) |
| tonic | 0.14.3 | MIT | [Source](https://crates.io/crates/tonic/0.14.3) |
| tonic-build | 0.14.3 | MIT | [Source](https://crates.io/crates/tonic-build/0.14.3) |
| tonic-prost | 0.14.3 | MIT | [Source](https://crates.io/crates/tonic-prost/0.14.3) |
| tonic-prost-build | 0.14.3 | MIT | [Source](https://crates.io/crates/tonic-prost-build/0.14.3) |
| tower | 0.5.3 | MIT | [Source](https://crates.io/crates/tower/0.5.3) |
| tower-http | 0.6.8 | MIT | [Source](https://crates.io/crates/tower-http/0.6.8) |
| tower-layer | 0.3.3 | MIT | [Source](https://crates.io/crates/tower-layer/0.3.3) |
| tower-service | 0.3.3 | MIT | [Source](https://crates.io/crates/tower-service/0.3.3) |
| tracing | 0.1.44 | MIT | [Source](https://crates.io/crates/tracing/0.1.44) |
| tracing-appender | 0.2.4 | MIT | [Source](https://crates.io/crates/tracing-appender/0.2.4) |
| tracing-attributes | 0.1.31 | MIT | [Source](https://crates.io/crates/tracing-attributes/0.1.31) |
| tracing-core | 0.1.36 | MIT | [Source](https://crates.io/crates/tracing-core/0.1.36) |
| tracing-error | 0.2.1 | MIT | [Source](https://crates.io/crates/tracing-error/0.2.1) |
| tracing-log | 0.2.0 | MIT | [Source](https://crates.io/crates/tracing-log/0.2.0) |
| tracing-opentelemetry | 0.32.1 | MIT | [Source](https://crates.io/crates/tracing-opentelemetry/0.32.1) |
| tracing-serde | 0.2.0 | MIT | [Source](https://crates.io/crates/tracing-serde/0.2.0) |
| tracing-subscriber | 0.3.22 | MIT | [Source](https://crates.io/crates/tracing-subscriber/0.3.22) |
| tree-sitter | 0.25.10 | MIT | [Source](https://crates.io/crates/tree-sitter/0.25.10) |
| tree-sitter-bash | 0.25.1 | MIT | [Source](https://crates.io/crates/tree-sitter-bash/0.25.1) |
| tree-sitter-language | 0.1.7 | MIT | [Source](https://crates.io/crates/tree-sitter-language/0.1.7) |
| tree-sitter-powershell | 0.26.4 | MIT | [Source](https://crates.io/crates/tree-sitter-powershell/0.26.4) |
| triomphe | 0.1.15 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/triomphe/0.1.15) |
| try-lock | 0.2.5 | MIT | [Source](https://crates.io/crates/try-lock/0.2.5) |
| ts-rs | 11.1.0 | MIT | [Source](https://crates.io/crates/ts-rs/11.1.0) |
| ts-rs-macros | 11.1.0 | MIT | [Source](https://crates.io/crates/ts-rs-macros/11.1.0) |
| tungstenite | 0.27.0 | MIT OR Apache-2.0 | [Source](https://github.com/openai-oss-forks/tungstenite-rs/tree/bc589d684755a8c02da0fc7e58d0861cbfc306f1) |
| two-face | 0.5.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/two-face/0.5.1) |
| type-map | 0.5.1 | MIT/Apache-2.0 | [Source](https://crates.io/crates/type-map/0.5.1) |
| typed-path | 0.12.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/typed-path/0.12.3) |
| typeid | 1.0.3 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/typeid/1.0.3) |
| typenum | 1.20.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/typenum/1.20.0) |
| unic-langid | 0.9.6 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/unic-langid/0.9.6) |
| unic-langid-impl | 0.9.6 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/unic-langid-impl/0.9.6) |
| unicase | 2.9.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/unicase/2.9.0) |
| unicode-bidi | 0.3.18 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/unicode-bidi/0.3.18) |
| unicode-bom | 2.0.3 | Apache-2.0 | [Source](https://crates.io/crates/unicode-bom/2.0.3) |
| unicode-ident | 1.0.22 | (MIT OR Apache-2.0) AND Unicode-3.0 | [Source](https://crates.io/crates/unicode-ident/1.0.22) |
| unicode-linebreak | 0.1.5 | Apache-2.0 | [Source](https://crates.io/crates/unicode-linebreak/0.1.5) |
| unicode-normalization | 0.1.25 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/unicode-normalization/0.1.25) |
| unicode-segmentation | 1.12.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/unicode-segmentation/1.12.0) |
| unicode-truncate | 2.0.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/unicode-truncate/2.0.1) |
| unicode-width | 0.1.14 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/unicode-width/0.1.14) |
| unicode-width | 0.2.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/unicode-width/0.2.1) |
| unicode-xid | 0.2.6 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/unicode-xid/0.2.6) |
| universal-hash | 0.5.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/universal-hash/0.5.1) |
| unsafe-libyaml | 0.2.11 | MIT | [Source](https://crates.io/crates/unsafe-libyaml/0.2.11) |
| untrusted | 0.7.1 | ISC | [Source](https://crates.io/crates/untrusted/0.7.1) |
| untrusted | 0.9.0 | ISC | [Source](https://crates.io/crates/untrusted/0.9.0) |
| url | 2.5.8 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/url/2.5.8) |
| urlencoding | 2.1.3 | MIT | [Source](https://crates.io/crates/urlencoding/2.1.3) |
| utf-8 | 0.7.6 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/utf-8/0.7.6) |
| utf8_iter | 1.0.4 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/utf8_iter/1.0.4) |
| utf8parse | 0.2.2 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/utf8parse/0.2.2) |
| uuid | 1.20.0 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/uuid/1.20.0) |
| v8 | 152.2.0 | MIT | [Source](https://github.com/openai-oss-forks/rusty_v8/tree/90a65f887a0c0f048f3784afbcb320b373c8a2e0) |
| vcpkg | 0.2.15 | MIT/Apache-2.0 | [Source](https://crates.io/crates/vcpkg/0.2.15) |
| version_check | 0.9.5 | MIT/Apache-2.0 | [Source](https://crates.io/crates/version_check/0.9.5) |
| vsimd | 0.8.0 | MIT | [Source](https://crates.io/crates/vsimd/0.8.0) |
| vtparse | 0.6.2 | MIT | [Source](https://crates.io/crates/vtparse/0.6.2) |
| wait-timeout | 0.2.1 | MIT/Apache-2.0 | [Source](https://crates.io/crates/wait-timeout/0.2.1) |
| walkdir | 2.5.0 | Unlicense/MIT | [Source](https://crates.io/crates/walkdir/2.5.0) |
| want | 0.3.1 | MIT | [Source](https://crates.io/crates/want/0.3.1) |
| web-time | 1.1.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/web-time/1.1.0) |
| webpki-roots | 1.0.10 | CDLA-Permissive-2.0 | [Source](https://crates.io/crates/webpki-roots/1.0.10) |
| weezl | 0.1.12 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/weezl/0.1.12) |
| which | 6.0.3 | MIT | [Source](https://crates.io/crates/which/6.0.3) |
| which | 8.0.0 | MIT | [Source](https://crates.io/crates/which/8.0.0) |
| whoami | 1.6.1 | Apache-2.0 OR BSL-1.0 OR MIT | [Source](https://crates.io/crates/whoami/1.6.1) |
| wildcard | 0.3.0 | Apache-2.0 | [Source](https://crates.io/crates/wildcard/0.3.0) |
| wildmatch | 2.6.1 | MIT | [Source](https://crates.io/crates/wildmatch/2.6.1) |
| windows | 0.58.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/windows/0.58.0) |
| windows-core | 0.58.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/windows-core/0.58.0) |
| windows-implement | 0.58.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/windows-implement/0.58.0) |
| windows-interface | 0.58.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/windows-interface/0.58.0) |
| windows-result | 0.2.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/windows-result/0.2.0) |
| windows-strings | 0.1.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/windows-strings/0.1.0) |
| windows-targets | 0.52.6 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/windows-targets/0.52.6) |
| winnow | 0.7.14 | MIT | [Source](https://crates.io/crates/winnow/0.7.14) |
| winnow | 1.0.4 | MIT | [Source](https://crates.io/crates/winnow/1.0.4) |
| wiremock | 0.6.5 | MIT/Apache-2.0 | [Source](https://crates.io/crates/wiremock/0.6.5) |
| writeable | 0.6.2 | Unicode-3.0 | [Source](https://crates.io/crates/writeable/0.6.2) |
| x25519-dalek | 2.0.1 | BSD-3-Clause | [Source](https://crates.io/crates/x25519-dalek/2.0.1) |
| x509-parser | 0.18.1 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/x509-parser/0.18.1) |
| xmlparser | 0.13.6 | MIT/Apache-2.0 | [Source](https://crates.io/crates/xmlparser/0.13.6) |
| yaml-rust | 0.4.5 | MIT/Apache-2.0 | [Source](https://crates.io/crates/yaml-rust/0.4.5) |
| yasna | 0.6.0 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/yasna/0.6.0) |
| yoke | 0.8.2 | Unicode-3.0 | [Source](https://crates.io/crates/yoke/0.8.2) |
| yoke-derive | 0.8.2 | Unicode-3.0 | [Source](https://crates.io/crates/yoke-derive/0.8.2) |
| zerocopy | 0.8.37 | BSD-2-Clause OR Apache-2.0 OR MIT | [Source](https://crates.io/crates/zerocopy/0.8.37) |
| zerofrom | 0.1.6 | Unicode-3.0 | [Source](https://crates.io/crates/zerofrom/0.1.6) |
| zerofrom-derive | 0.1.6 | Unicode-3.0 | [Source](https://crates.io/crates/zerofrom-derive/0.1.6) |
| zeroize | 1.8.2 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/zeroize/1.8.2) |
| zeroize_derive | 1.4.3 | Apache-2.0 OR MIT | [Source](https://crates.io/crates/zeroize_derive/1.4.3) |
| zerotrie | 0.2.4 | Unicode-3.0 | [Source](https://crates.io/crates/zerotrie/0.2.4) |
| zerovec | 0.11.6 | Unicode-3.0 | [Source](https://crates.io/crates/zerovec/0.11.6) |
| zerovec-derive | 0.11.3 | Unicode-3.0 | [Source](https://crates.io/crates/zerovec-derive/0.11.3) |
| zip | 9.0.5 | MIT | [Source](https://crates.io/crates/zip/9.0.5) |
| zlib-rs | 0.5.5 | Zlib | [Source](https://crates.io/crates/zlib-rs/0.5.5) |
| zlib-rs | 0.6.3 | Zlib | [Source](https://crates.io/crates/zlib-rs/0.6.3) |
| zmij | 1.0.19 | MIT | [Source](https://crates.io/crates/zmij/1.0.19) |
| zoneinfo64 | 0.3.0 | Unicode-3.0 | [Source](https://crates.io/crates/zoneinfo64/0.3.0) |
| zopfli | 0.8.3 | Apache-2.0 | [Source](https://crates.io/crates/zopfli/0.8.3) |
| zstd | 0.13.3 | MIT | [Source](https://crates.io/crates/zstd/0.13.3) |
| zstd | 0.14.3 | BSD-3-Clause | [Source](https://crates.io/crates/zstd/0.14.3) |
| zstd-safe | 7.2.4 | MIT OR Apache-2.0 | [Source](https://crates.io/crates/zstd-safe/7.2.4) |
| zstd-safe | 8.2.0 | BSD-3-Clause | [Source](https://crates.io/crates/zstd-safe/8.2.0) |
| zstd-sys | 2.1.2+zstd.1.5.7 | BSD-3-Clause | [Source](https://crates.io/crates/zstd-sys/2.1.2%2Bzstd.1.5.7) |
| zune-core | 0.5.1 | MIT OR Apache-2.0 OR Zlib | [Source](https://crates.io/crates/zune-core/0.5.1) |
| zune-jpeg | 0.5.12 | MIT OR Apache-2.0 OR Zlib | [Source](https://crates.io/crates/zune-jpeg/0.5.12) |
