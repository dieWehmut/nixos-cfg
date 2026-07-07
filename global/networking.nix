_: {
  networking = {
    networkmanager.enable = false;
    defaultGateway = "192.168.50.1";
    nameservers = [
      "8.8.8.8"
      "1.1.1.1"
    ];

    interfaces.ens18.ipv4.addresses = [
      {
        address = "192.168.50.15";
        prefixLength = 24;
      }
    ];
  };
}
