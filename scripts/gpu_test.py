import torch
import tensorflow as tf

print("PyTorch CUDA:", torch.cuda.is_available())
if torch.cuda.is_available():
    print("Device:", torch.cuda.get_device_name(0))

print("TensorFlow GPUs:", tf.config.list_physical_devices("GPU"))
