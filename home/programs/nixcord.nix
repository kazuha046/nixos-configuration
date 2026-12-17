{ config, ... }:

let
  equicordConfigDir = config.programs.nixcord.discord.phoenix.equicord.configDir;
in
{
  home.file."${equicordConfigDir}/settings/quickCss.css".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/Equicord/themes/noctalia-material.theme.css";

  programs.nixcord = {
    enable = true;

    discord.phoenix = {
      enable = true;

      clientMod = "equicord";

      equicord.settings = {
        useQuickCss = true;
      };
    };

    config.plugins.equicordPhoenix = {
      betterGifPicker.enable = true;
      betterRoleContext.enable = true;
      betterSessions.enable = true;
      betterSettings.enable = true;
      callTimer.enable = true;
      clearUrls.enable = true;
      clientTheme.enable = true;
      colorSighted.enable = true;
      copyEmojiMarkdown.enable = true;
      copyFileContents.enable = true;
      copyUserUrls.enable = true;
      crashHandler.enable = true;
      customRpc.enable = true;
      fakeNitro.enable = true;
      favoriteEmojiFirst.enable = true;
      fixImagesQuality.enable = true;
      fixSpotifyEmbeds.enable = true;
      gameActivityToggle.enable = true;
      imageZoom.enable = true;
      mediaPlaybackSpeed.enable = true;
      memberCount.enable = true;
      messageClickActions.enable = true;
      messageLatency.enable = true;
      noReplyMention.enable = true;
      openInApp.enable = true;
      permissionsViewer.enable = true;
      platformIndicators.enable = true;
      readAllNotificationsButton.enable = true;
      relationshipNotifier.enable = true;
      reverseImageSearch.enable = true;
      reviewDb.enable = true;
      roleColorEverywhere.enable = true;
      serverInfo.enable = true;
      serverListIndicators.enable = true;
      shikiCodeblocks.enable = true;
      showBadgesInChat.enable = true;
      showConnections.enable = true;
      themeAttributes.enable = true;
      typingIndicator.enable = true;
      userMessagesPronouns.enable = true;
      viewIcons.enable = true;
      voiceChatDoubleClick.enable = true;
      voiceDownload.enable = true;
      voiceMessages.enable = true;
      volumeBooster.enable = true;
      whoReacted.enable = true;

      translatePlus = {
        enable = true;
        target = "ru";
      };
    };
  };
}
