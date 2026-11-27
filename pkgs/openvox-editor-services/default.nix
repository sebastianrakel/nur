{
  bundlerApp,
  lib,
  ...
}:
bundlerApp {
  pname = "openvox-editor-services";
  gemdir = ./.;
  exes = [
    "openvox-debugserver"
    "openvox-languageserver"
    "openvox-languageserver-sidecar"
    "puppet-debugserver"
    "puppet-languageserver"
    "puppet-languageserver-sidecar"
  ];

  meta = {
    description = "OpenVox Puppet DSL Server for editors";
    homepage = "https://github.com/voxpupuli/openvox-editor-services";
    changelog = "https://github.com/voxpupuli/openvox-editor-services/blob/main/CHANGELOG.md";
    license = lib.licenses.apsl20;
    mainProgram = "openvox-languageserver";
  };
}
