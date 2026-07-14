{ lib, config, ... }:{

  options = {
    fdMod = lib.mkEnableOption "enables fdMod";
  };

  config = lib.mkIf config.fdMod {
    programs.fd = {
      enable = true;
      ignores = [
        ".git/"
        ".cache/"
        "node_modules/"
        "target/"
        "__pycache__/"
        "*.pyc"
        ".venv/"
        "venv/"
        ".tox/"
        ".mypy_cache/"
        ".pytest_cache/"
        ".sass-cache/"
        ".DS_Store"
      ];
      hidden = true;
    };
  };
}
