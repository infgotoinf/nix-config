{
 programs.librewolf = {
    enable = true;

    policies = {
      DefaultDownloadDirectory = "\${home}/Downloads";
      DontCheckDefaultBrowser = true;

      ExtensionSettings = {
        "uBlock0@raymondhill.net" = {
          default_area = "navbar";
          install_url = "https://mozilla.org";
          installation_mode = "force_installed";
          private_browsing = true;
        };
        "addon@darkreader.org" = {
          default_area = "navbar";
          install_url = "https://mozilla.org";
          installation_mode = "force_installed";
          private_browsing = true;
        };
        "{d7742d87-e61d-4b78-b8a1-b469842139fa}" = {
          default_area = "navbar";
          install_url = "https://mozilla.org";
          installation_mode = "force_installed";
          private_browsing = true;
        };
      };
    };

    profiles.default = {
      id = 0;
      isDefault = true;

      settings = {
        "browser.startup.page" = 3;
        "privacy.clearOnShutdown.history" = false;
        "privacy.clearOnShutdown.cookies" = false;
        "privacy.clearOnShutdown_v2.historyFormDataAndDownloads" = false;
        "privacy.clearOnShutdown_v2.cookiesAndStorage" = false;

        # All animations must die!
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        "ui.prefersReducedMotion" = 1;
        "toolkit.cosmeticAnimations.enabled" = false;
        "browser.fullscreen.autohide" = false;
      };

      userChrome = ''
        * {
          border-radius: 0px !important;
        }
      '';
    };
  };

  stylix.targets.librewolf = {
    enable = true;
    profileNames = [ "default" ];
  };
}
