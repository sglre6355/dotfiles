{
  ...
}:
{
  services.k3s = {
    enable = true;
    role = "server";
    disable = [
      "traefik"
      "servicelb"
    ];
  };

  networking.firewall.interfaces = {
    cni0.allowedTCPPorts = [ 6443 ];
    tailscale0.allowedTCPPorts = [ 6443 ];
  };
}
