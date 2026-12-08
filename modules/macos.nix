{ lib, ... }:
{
  home.activation.macosKeyRepeat = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    # Repeat speed, fastest option through UI is = 2, 1 super fast
    /usr/bin/defaults write NSGlobalDomain KeyRepeat -int 1

    # Pause before repeat start, fastest in UI 15, 10 = 150ms
    /usr/bin/defaults write NSGlobalDomain InitialKeyRepeat -int 20

    # Disable popup when accent key hold. its a must for modal editor user
    /usr/bin/defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false
  '';

  # Remap capslock to esc
  launchd.agents.remap-capslock-to-esc = {
    enable = true;
    config = {
      ProgramArguments = [
        "/usr/bin/hidutil"
        "property"
        "--set"
        ''{"UserKeyMapping":[{"HIDKeyboardModifierMappingSrc":0x700000039,"HIDKeyboardModifierMappingDst":0x700000029}]}''
      ];
      RunAtLoad = true;
    };
  };
}
