{
  fetchFromGitHub,
  yubikey-agent,
}:
yubikey-agent.overrideAttrs (finalAttrs: {
  version = "0.2.0";

  src = fetchFromGitHub {
    owner = "FiloSottile";
    repo = "yubikey-agent";
    tag = "v${finalAttrs.version}";
    hash = "sha256-YIIw2pqEoG1jZs9uQfhaXM5Tfj6aXTIrpQ4UrAbY/nY=";
  };

  vendorHash = "sha256-yPzy0r5ogxSE6A433OalqcGVuEvtLm+Vn2fRSXfWdk4=";
})
