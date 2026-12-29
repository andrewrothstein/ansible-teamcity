#!/usr/bin/env sh
set -e
MIRROR=https://download.jetbrains.com/teamcity

dl_ver() {
    ver=$1
    file=TeamCity-${ver}.tar.gz
    url=$MIRROR/$file.sha256
    line=$(curl -fsSL --proto '=https' --tlsv1.2 "$url")
    sum=$(printf '%s\n' "$line" | awk -v f="$file" '$2 == f || $2 == "*" f {print $1}')
    if ! printf '%s\n' "$sum" | grep -Eq '^[0-9a-f]{64}$'; then
        echo "ERROR: no valid sha256 for $file at $url" >&2
        exit 1
    fi
    printf "  # %s\n" "$url"
    printf "  '%s': sha256:%s\n" "$ver" "$sum"
}

for v in "${@:-2026.3.1}"; do
    dl_ver "$v"
done
