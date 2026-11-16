{ config, pkgs, ... }:

{
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;

    wireplumber.extraConfig."51-noms-audio" = {
      "monitor.alsa.rules" = [
        # Renommer l'adaptateur USB-jack (la carte, vue dans pavucontrol / Configuration)
        {
          matches = [ { "device.name" = "alsa_card.usb-KTMicro_KT_USB_Audio_2021-06-07-0000-0000-0000--00"; } ];
          actions.update-props = {
            "device.description" = "Enceinte bureau (adaptateur USB)";
          };
        }
        # Renommer la sortie (celle affichée dans le widget Audio de Plasma)
        {
          matches = [ { "node.name" = "alsa_output.usb-KTMicro_KT_USB_Audio_2021-06-07-0000-0000-0000--00.analog-stereo"; } ];
          actions.update-props = {
            "node.description" = "Enceinte bureau";
            "node.nick" = "Enceinte bureau";
          };
        }
        # Masquer les sorties HDMI/DP (écrans)
        {
          matches = [ { "node.name" = "~alsa_output.pci-0000_00_1f.3-platform-skl_hda_dsp_generic.HiFi__HDMI.*"; } ];
          actions.update-props = {
            "node.disabled" = true;
          };
        }
      ];
  };
  };
}
