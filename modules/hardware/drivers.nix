{ pkgs, lib, config, ... }:
{
  options = {
    has_nvidia_gpu = lib.mkEnableOption ''
      Enables nvidia gpu specific options
    '';
    has_amd_gpu= lib.mkEnableOption ''
      Enables amd gpu specific options
    '';
  };

  config = lib.mkMerge [
    {
      security.pam = {
        loginLimits = [
          { domain = "@users"; item = "rtprio"; type = "-"; value = 1; }
        ];
      };

      services.autorandr.enable = true;

      hardware = {
        graphics = {
          enable = true;
          enable32Bit = true;
        };
        nvidia = lib.mkIf config.has_nvidia_gpu {
          package = config.boot.kernelPackages.nvidiaPackages.stable;

          powerManagement.enable = true;
          # open = true;
          open = false;
          modesetting.enable = true;
        };
      };
    }

    (lib.mkIf config.has_nvidia_gpu {
      services.xserver.videoDrivers = [ "nvidia" ];

      # Early drivers startup
      boot.initrd.kernelModules = [ "nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" ];
      boot.kernelParams = [
        "nvidia-drm.modeset=1"
        "nvidia-drm.fbdev=1"
        "nvidia.NVreg_PreserveVideoMemoryAllocations=1"
        "nvidia.NVreg_TemporaryFilePath=/var/tmp"
      ];

      nixpkgs.config.cudaSupport = true;
    })
  ];
}
