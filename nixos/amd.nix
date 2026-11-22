{ ... }:

{
  # Load amdgpu early so the console and display manager use kernel modesetting.
  boot.initrd.kernelModules = [ "amdgpu" ];

  services.xserver.videoDrivers = [ "amdgpu" ];

  # Mesa provides OpenGL/Vulkan acceleration for AMD GPUs. 32-bit support is
  # required by applications such as Steam and Wine.
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
}
