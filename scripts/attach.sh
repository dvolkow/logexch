#! /bin/bash

set -e

if [ -f envs/env.conf ]; then
    echo "Load env.conf..."
    source envs/env.conf
fi

export RELEASE_DISTRIBUTION RELEASE_NODE RELEASE_COOKIE

APP_NAME="logexch"
INSTALL_DIR="/srv/${APP_NAME}"

$INSTALL_DIR/bin/logexch_release remote
