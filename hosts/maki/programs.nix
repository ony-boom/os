{pkgs, ...}: {
  users.users.ony.packages = with pkgs.unstable; [
    feishin
    nicotine-plus
    jetbrains-toolbox
    gimp
    glab
    video-downloader
  ];

  virtualisation.waydroid.enable = true;
  virtualisation.waydroid.package = pkgs.waydroid-nftables;
}
