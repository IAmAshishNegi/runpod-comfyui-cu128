# RunPod ComfyUI CUDA 12.8 Fixed

This image extends `runpod/comfyui:cuda12.8` and pins the PyTorch stack to CUDA 12.8:

- `torch`
- `torchvision`
- `torchaudio`

It is intended for RunPod ComfyUI pods where audio nodes require `torchaudio` and the upstream image has mismatched CUDA builds.

Use the pushed image in RunPod's container image override:

```text
ghcr.io/iamashishnegi/runpod-comfyui-cu128:cuda12.8-fixed
```
