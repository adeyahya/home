{ pkgs, lib, ... }:
{
  home.activation.macosKeyRepeat = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    # Repeat speed, fastest option through UI is = 2, 1 super fast
    /usr/bin/defaults write NSGlobalDomain KeyRepeat -int 1

    # Pause before repeat start, fastest in UI 15, 10 = 150ms
    /usr/bin/defaults write NSGlobalDomain InitialKeyRepeat -int 20

    # Disable popup when accent key hold. its a must for modal editor user
    /usr/bin/defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false
  '';
}
