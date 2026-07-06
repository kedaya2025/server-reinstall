#!/bin/bash
set -e

PASSWORD="${1:-LeitboGi3ro}"

DIRECT_URL="https://raw.githubusercontent.com/leitbogioro/Tools/master/Linux_reinstall/InstallNET.sh"
CDN_URL="https://fastly.jsdelivr.net/gh/leitbogioro/Tools@master/Linux_reinstall/InstallNET.sh"
MIRROR="http://mirrors.aliyun.com/ubuntu/"

download() {
    local url="$1"
    wget --no-check-certificate -qO InstallNET.sh "$url" && chmod a+x InstallNET.sh
}

check_file() {
    local size
    size=$(stat -c%s InstallNET.sh 2>/dev/null || echo 0)
    [ "$size" -gt 102400 ]
}

rm -f InstallNET.sh

echo ">> Trying direct download..."
download "$DIRECT_URL" || true

if ! check_file; then
    echo ">> Direct download failed, fixing DNS..."
    echo -e "nameserver 223.5.5.5\nnameserver 119.29.29.29" > /etc/resolv.conf

    echo ">> Trying CDN download..."
    download "$CDN_URL" || true
fi

if ! check_file; then
    echo "ERROR: Failed to download InstallNET.sh"
    exit 1
fi

echo ">> InstallNET.sh ready ($(stat -c%s InstallNET.sh) bytes)"
echo ">> Starting DD... password: $PASSWORD"

bash InstallNET.sh -ubuntu "22.04" -pwd "$PASSWORD" -mirror "$MIRROR"
