{ self, ... }: {
  flake.hosts.ebrietas.features.hjem = {
    imports = [ self.inputs.hjem.finixModules.default ];
    hjem = {
      users.willowispll = {
        user = self.userWillowispll.username;
        directory = self.userWillowispll.homedir;
        clobberFiles = true;
      };
    };
  };
}
