{ pkgs, ... }:

{
  channel = "stable-24.11";

  packages = with pkgs; [
    jdk17
    tigervnc
    novnc
    wget
    curl
    unzip
    git
    gradle
  ];

  env = {
    JAVA_HOME = "${pkgs.jdk17}";
    DISPLAY = ":1";
  };

  idx = {
    extensions = [
      "vscjava.vscode-java-pack"
      "fwcd.kotlin"
      "vscjava.vscode-gradle"
    ];

    previews = {
      enable = true;
      previews = {
        web = {
          command = [
            "bash"
            "scripts/start-vnc.sh"
          ];
          manager = "web";
          env = { PORT = "$PORT"; };
        };
      };
    };

    workspace = {
      onCreate = {
        download-android = ''
          bash scripts/download-android.sh 2>&1 | tee /tmp/android-setup.log
        '';
        default.openFiles = [ "README.md" ];
      };
      onStart = {
        vnc-and-studio = ''
          bash scripts/start-vnc.sh &
          bash scripts/start-android-studio.sh &
        '';
      };
    };
  };
}
