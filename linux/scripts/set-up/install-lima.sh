#!/usr/bin/env bash
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
VERSION=$(curl -fsSL https://api.github.com/repos/lima-vm/lima/releases/latest | jq -r .tag_name)

INSTALL_FILES="$SCRIPT_DIR/lima-install-files"

mkdir -p $INSTALL_FILES
cd $INSTALL_FILES

PKG_VERSION="lima-${VERSION:1}-$(uname -s)-$(uname -m).tar.gz"
AG_PKG_VERSION="lima-additional-guestagents-${VERSION:1}-$(uname -s)-$(uname -m).tar.gz"

curl -fLO "https://github.com/lima-vm/lima/releases/download/${VERSION}/SHA256SUMS"
curl -fLO "https://github.com/lima-vm/lima/releases/download/${VERSION}/${PKG_VERSION}"
curl -fLO "https://github.com/lima-vm/lima/releases/download/${VERSION}/${AG_PKG_VERSION}"

sha256sum --check --ignore-missing SHA256SUMS
if [ $? -eq 0 ]; then
  sudo tar -xzf $PKG_VERSION -C /usr/local
  sudo tar -xzf $AG_PKG_VERSION -C /usr/local
fi


# Old
#curl -fsSL "https://github.com/lima-vm/lima/releases/download/${VERSION}/lima-${VERSION:1}-$(uname -s)-$(uname -m).tar.gz" | tar Cxzvm /usr/local
#curl -fsSL "https://github.com/lima-vm/lima/releases/download/${VERSION}/lima-additional-guestagents-${VERSION:1}-$(uname -s)-$(uname -m).tar.gz" | tar Cxzvm /usr/local
