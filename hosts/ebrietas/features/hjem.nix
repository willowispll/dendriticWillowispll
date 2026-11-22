{ self, ... }: {
  flake.hosts.ebrietas.features.hjem = {
    imports = [ self.inputs.hjem.finixModules.default ];
    hjem = {
      users.willowispll = {
        user = self.willowispll.username;
        directory = self.willowispll.homedir;
        clobberFiles = true;
      };
    };
  };
}
