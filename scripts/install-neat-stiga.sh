#!/usr/bin/env bash
# TEST ONLY. Puts the NEAT 0.6.2 set for Stiga (public 0.6.2 + the EV74 stereo depth step +
# BoxDecode for other mask sizes; Manuel Roldan, 28 December 2026, not an official release)
# over the public 0.6.2 that install-neat-core installed. Every deb of the set whose package is
# installed is replaced, and simaai-kernels-dev is added: stiga's stereo_depth node is built
# only when it is in the image.
set -euo pipefail
dir="${1:?usage: install-neat-stiga <dir>}"
cd "${dir}"
sha256sum -c --quiet SHA256SUMS
for f in *.deb *.whl; do
    [[ "$(head -c 7 "${f}")" == '!<arch>' || "${f}" == *.whl ]] || { echo "${f} is not a deb (git lfs?)" >&2; exit 1; }
done

debs=()
for deb in *.deb; do
    pkg="$(dpkg-deb -f "${deb}" Package)"
    if [[ "${pkg}" == simaai-kernels-dev ]] || \
       dpkg-query -W -f='${Status}' "${pkg}" 2>/dev/null | grep -q 'install ok installed'; then
        debs+=("./${deb}")
    fi
done
apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends --allow-downgrades "${debs[@]}"
rm -rf /var/lib/apt/lists/*

for deb in "${debs[@]}"; do
    pkg="$(dpkg-deb -f "${deb}" Package)"; want="$(dpkg-deb -f "${deb}" Version)"
    got="$(dpkg-query -W -f='${Version}' "${pkg}")"
    [[ "${got}" == "${want}" ]] || { echo "${pkg} is ${got}, expected ${want}" >&2; exit 1; }
    echo "neat-stiga: ${pkg} ${got}"
done

if python3 -m pip show pyneat >/dev/null 2>&1; then
    python3 -m pip install --no-deps --force-reinstall --break-system-packages ./pyneat-*.whl
fi
