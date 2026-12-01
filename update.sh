#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
project_root=$(cd -- "$script_dir/../NoneOS" && pwd)
dist_dir="$project_root/build/dist"

files=(
    "$dist_dir/noneos-install"
    "$dist_dir/libnone.a"
    "$dist_dir/libnone-musl.a"
    "$dist_dir/noneos.h"
    "$project_root/demo/config_demo.c"
    "$project_root/demo/hello_noneos.c"
    "$project_root/demo/install_demo.c"
    "$project_root/demo/minimal_demo.c"
)

for file in "${files[@]}"; do
    if [[ ! -f "$file" ]]; then
        printf 'Falta el artefacto: %s\nEjecuta make dist en %s antes de copiar.\n' \
            "$file" "$project_root" >&2
        exit 1
    fi
done

cp -- "${files[@]}" "$PWD/"

printf 'Archivos copiados a %s\n' "$PWD"
