{ inputs, ... }:

{
  imports = [
    inputs.zapret-rust.nixosModules.zapret-rust
  ];

  services.zapret-rust = {
    enable = true;

    interface = "any";
    strategy = "general (ALT10).bat";
    backend = "nftables";
    gamefilterTcp = true;
    gamefilterUdp = true;
  };
}
