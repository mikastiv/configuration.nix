{ inputs, ... }:

{
  imports = [ inputs.flux-pro-display.nixosModules.default ];

  services.flux-pro-display = {
    enable = true;

    cpu_vid = 4130;
    cpu_pid = 5347;
    gpu_vid = 4098;
    gpu_pid = 30032;
  };
}
