{ pkgs, ... }:

let
  pythonEnv = pkgs.python3.withPackages (p: with p; [
    playwright
  ]);

  pwDriver = pkgs.playwright-driver;

in {
  home.packages = [
    pythonEnv
    pkgs.python3Packages.python-lsp-server
    pwDriver
    pwDriver.browsers
  ];

  home.sessionVariables = {
    PLAYWRIGHT_BROWSERS_PATH = "${pwDriver.browsers}";
    PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS = "true";
  };
}
