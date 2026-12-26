{ ... }: {
  nix.settings = {
    substituters = [
      "https://yazi.cachix.org"
      "https://hyprland.cachix.org"
      "https://noctalia.cachix.org"
      "https://qwarl.cachix.org"
    ];
    trusted-public-keys = [
      "yazi.cachix.org-1:Dcdz63NZKfvUCbDGngQDAZq6kOroIrFoyO064uvLh8k="
      "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "qwarl.cachix.org-1:j34uiaVjccdSSe/uFqsa98YifQUF6tiopxzMpHSPREI="
    ];
  };
}
