{
  imports = [
    ./network.nix
    ./hardware-configuration.nix

    # core
    ../public

    # user(s)
    ../../users/apostolic

  ];

  system.stateVersion = "24.11";
}
