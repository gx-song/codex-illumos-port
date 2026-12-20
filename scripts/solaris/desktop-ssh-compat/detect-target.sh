#!/usr/bin/ksh93
# Print the illumos release target for this host or an explicit ELF file.
# A build host can run this script with bash and pass the ELF filename.
set -eu
set -o pipefail

if [ "$#" -gt 1 ]; then
    printf 'Usage: %s [ELF_FILE]\n' "$0" >&2
    exit 2
fi

elf=${1:-/usr/bin/true}
if ! target=$(LC_ALL=C od -An -tu1 -N20 "$elf" | LC_ALL=C awk '
    { for (i = 1; i <= NF; i++) byte[++n] = $i + 0 }
    END {
        if (n != 20 || byte[1] != 127 || byte[2] != 69 ||
            byte[3] != 76 || byte[4] != 70 || byte[5] != 2 || byte[7] != 1) exit 2
        if (byte[6] == 2 && byte[19] == 0 && byte[20] == 183)
            print "aarch64_be-unknown-illumos"
        else if (byte[6] == 1 && byte[19] == 183 && byte[20] == 0)
            print "aarch64-unknown-illumos"
        else if (byte[6] == 1 && byte[19] == 62 && byte[20] == 0)
            print "x86_64-unknown-illumos"
        else exit 2
    }
'); then
    printf 'Unsupported illumos ELF header in %s\n' "$elf" >&2
    exit 2
fi

if [ "$#" -eq 0 ]; then
    isa=$(/usr/bin/isainfo -n)
    bits=$(/usr/bin/isainfo -b)
    case "$isa:$bits:$target" in
        aarch64:64:aarch64*-unknown-illumos|amd64:64:x86_64-unknown-illumos) ;;
        *) printf 'Native ISA %s (%s-bit) does not match %s\n' "$isa" "$bits" "$target" >&2; exit 2 ;;
    esac
fi
printf '%s\n' "$target"
