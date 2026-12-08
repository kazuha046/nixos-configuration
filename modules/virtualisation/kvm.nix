{ pkgs, ... }:

{
  programs.virt-manager.enable = true;

  boot.kernelModules = [ "kvm-amd" ];

  virtualisation = {
    spiceUSBRedirection.enable = true;

    libvirtd = {
      enable = true;

      qemu = {
        package = pkgs.qemu_kvm;

        runAsRoot = true;
        swtpm.enable = true;

        vhostUserPackages = [ pkgs.virtiofsd ];
      };
    };
  };

  services.spice-vdagentd.enable = true;
}
