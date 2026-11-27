#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
git clone --branch v26.10.0 --depth 1 https://github.com/AMD-AGI/Primus.git Primus
git -C Primus submodule update --init --recursive --depth 1 third_party/Megatron-LM
[[ $(git -C Primus rev-parse HEAD) == b66e63e1e45ed27a6ff74119c26e96d5870c3df9 ]]
[[ $(git -C Primus/third_party/Megatron-LM rev-parse HEAD) == 4b4acac9a1d28ea6829c8d4f566d75698a21249d ]]
