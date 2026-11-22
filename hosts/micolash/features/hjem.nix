{
  self,
  inputs,
  ...
}:
{
  flake.hosts.micolash.features.hjem = {
    imports = [ inputs.hjem.finixModules.default ];
    hjem = {
      users.willowispll = {
        user = self.willowispll.username;
        directory = self.willowispll.homedir;
        clobberFiles = true;
      };
    };
  };
}
