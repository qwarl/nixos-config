{ ... }: {
  nix.settings = {
    substituters = [
      "https://yazi.cachix.org"
      "https://hyprland.cachix.org"
      "https://noctalia.cachix.org"
      "https://ngosen.cachix.org"
    ];
    trusted-public-keys = [
      "yazi.cachix.org-1:Dcdz63NZKfvUCbDGngQDAZq6kOroIrFoyO064uvLh8k="
      "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "ngosen.cachix.org-1:Jw9PFe+fgcd9L3cXu4CiaN1Vk0ifrrApj+1pXcl/AzU="
    ];
  };
}
