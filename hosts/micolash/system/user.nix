{ self, ... }: {
  flake.hosts.micolash.system.user = {
    users.users."${self.willowispll.username}" = {
      description = "${self.willowispll.username}";
      isNormalUser = true;
      extraGroups = [
        "wheel"
        "video"
        "audio"
        "input"
        "plugdev"
        "dialout"
        "seat"
      ];
    };
  };
}
