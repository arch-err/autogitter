{
  lib,
  libX11,
  buildGoModule,
  git,
  makeWrapper,
  openssh,
}:

buildGoModule rec {
  pname = "autogitter";
  version = "0.9.0";

  src = ./.;

  vendorHash = "sha256-lbyO2LD6JOA1mDGIy0zDWebWUVgQoQpNxCX3Lt0Xy6s=";

  subPackages = [ "cmd/ag" ];

  buildInputs = [ libX11 ];

  nativeBuildInputs = [ makeWrapper ];

  ldflags = [
    "-s"
    "-w"
    "-X main.version=v${version}"
  ];

  postInstall = ''
    wrapProgram "$out/bin/ag" \
      --prefix PATH : ${
        lib.makeBinPath [
          git
          openssh
        ]
      }
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    "$out/bin/ag" --version | grep -Fx "ag version v${version}"
  '';

  meta = {
    description = "Git repository synchronization tool for managing multiple repos across providers";
    homepage = "https://git.3rr.dev/arch-err/autogitter";
    license = lib.licenses.mit;
    mainProgram = "ag";
    platforms = [ "x86_64-linux" "aarch64-linux" ];
  };
}
