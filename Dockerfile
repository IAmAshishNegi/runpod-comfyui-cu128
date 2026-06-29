FROM runpod/comfyui:cuda12.8

SHELL ["/bin/bash", "-lc"]

ARG PYTORCH_INDEX_URL=https://download.pytorch.org/whl/cu128

RUN set -eux; \
    python3 -m pip install --no-cache-dir --upgrade pip; \
    python3 -m pip uninstall -y torch torchvision torchaudio || true; \
    python3 -m pip install --no-cache-dir --force-reinstall torch torchvision torchaudio --index-url "${PYTORCH_INDEX_URL}"; \
    if [[ -x /workspace/runpod-slim/ComfyUI/.venv-cu128/bin/python ]]; then \
      /workspace/runpod-slim/ComfyUI/.venv-cu128/bin/python -m pip install --no-cache-dir --upgrade pip; \
      /workspace/runpod-slim/ComfyUI/.venv-cu128/bin/python -m pip uninstall -y torch torchvision torchaudio || true; \
      /workspace/runpod-slim/ComfyUI/.venv-cu128/bin/python -m pip install --no-cache-dir --force-reinstall torch torchvision torchaudio --index-url "${PYTORCH_INDEX_URL}"; \
    fi; \
    python3 - <<'PY'
import torch
import torchaudio
print("system torch:", torch.__version__, "cuda:", torch.version.cuda)
print("system torchaudio:", torchaudio.__version__)
assert torch.version.cuda == "12.8"
assert "+cu128" in torchaudio.__version__
PY
