{
  config,
  lib,
  pkgs,
  ...
}:
let
  keepAvailable =
    name: connector:
    let
      section = availability: ''
        [Jack ${connector}]
        state.plugged = ${availability}
        state.unplugged = unknown
      '';
    in
    {
      "alsa-card-profile/paths/${name}.conf".source = pkgs.substitute {
        src = "${config.services.pipewire.package}/share/alsa-card-profile/mixer/paths/${name}.conf";
        substitutions = [
          "--replace-fail"
          (section "no")
          (section "unknown")
        ];
      };
    };
in
{
  environment.etc = lib.mkMerge [
    (keepAvailable "analog-output-speaker" "Headphone")
    (keepAvailable "analog-input-internal-mic" "Mic")
  ];
}
