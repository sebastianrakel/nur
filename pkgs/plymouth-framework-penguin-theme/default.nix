{
  stdenvNoCC,
  fetchFromGitHub,
  lib,
  unstableGitUpdater,
}:

stdenvNoCC.mkDerivation {
  pname = "plymouth-framework-penguin-theme";
  version = "0.1.2";

  src = fetchFromGitHub {
    owner = "sebastianrakel";
    repo = "framework-penguin";
    rev = "553dd1d1f98bd9a72aa82c922a65fc77ec641697";
    hash = "sha256-imWgI/qPvbklP7hslixWLb2NOokmxmH85i6V+cqTtuY=";
  };

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/plymouth/themes/framework-penguin
    cp -r * $out/share/plymouth/themes/framework-penguin
    substituteInPlace $out/share/plymouth/themes/framework-penguin/framework-penguin.plymouth \
      --replace-fail "/usr/" "$out/"
    runHook postInstall
  '';

  passthru.updateScript = unstableGitUpdater { };

  meta = {
    description = "Plymouth Framework Penguin boot theme";
    longDescription = "";
    homepage = "https://github.com/ygurin/framework-penguin";
    license = lib.licenses.gpl3;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ johnrtitor ];
  };
}
