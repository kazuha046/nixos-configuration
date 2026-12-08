{ lib, pkgs, ... }:

let
  eacKernelPackages = pkgs.linuxPackages_cachyos-eac-bin;
in
{
  specialisation.eac-v2-beta.configuration = {
    boot.kernelPackages = lib.mkForce eacKernelPackages;

    hardware.nvidia.package = lib.mkForce eacKernelPackages.nvidiaPackages.stable;

    boot.kernelParams = [
      "lockdown=integrity"
      "module.sig_enforce=1"
      "iommu=on"
      "iommu.passthrough=0"
      "sysctl.kernel.kexec_load_disabled=1"
    ];

    security.lsm = lib.mkForce [
      "landlock"
      "lockdown"
      "yama"
      "integrity"
      "bpf"
    ];

    systemd.sockets.easyanticheat_eos = {
      wantedBy = [ "sockets.target" ];
      socketConfig.ListenSequentialPacket = "@easyanticheat_eos";
    };

    systemd.services.easyanticheat_eos = {
      description = "Easy Anti-Cheat v2 (Epic Online Services)";
      requires = [ "easyanticheat_eos.socket" ];
      startLimitIntervalSec = 10;
      startLimitBurst = 20;
      unitConfig.ConditionPathExists = "/usr/local/bin/easyanticheat_eos";

      environment = {
        EAC_MODE_SERVICE = "1";

        LD_LIBRARY_PATH = lib.makeLibraryPath [
          pkgs.systemd
          pkgs.stdenv.cc.cc.lib
        ];
      };

      serviceConfig = {
        Type = "simple";
        ExecStart = "/usr/local/bin/easyanticheat_eos";
        IOSchedulingClass = "idle";
        CPUSchedulingPolicy = "idle";
        StandardOutput = "journal";
        StandardError = "journal";
        DynamicUser = "yes";
        ProtectHome = "yes";
        PrivateTmp = "yes";
        PrivateDevices = "yes";
        ProtectKernelTunables = "yes";
        ProtectControlGroups = "yes";
        MemoryDenyWriteExecute = "yes";
        RestrictRealtime = "yes";
      };
    };

    systemd.tmpfiles.rules = [
      "d /usr/local/bin 0755 root root -"
    ];

    programs.nix-ld = {
      enable = true;

      libraries = [
        pkgs.systemd
        pkgs.stdenv.cc.cc.lib
      ];
    };

    environment.systemPackages = with pkgs; [
      sbctl
      sbsigntool
      tpm2-tools
      efibootmgr
      systemd-boot-cachyos-signed
      openssl
    ];
  };
}
