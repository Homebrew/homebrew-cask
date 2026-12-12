cask "steamcmd" do
  version "1794537082"
  sha256 :no_check

  url "https://steamcdn-a.akamaihd.net/client/installer/steamcmd_osx.tar.gz"
  name "SteamCMD"
  desc "Command-line client for Steam"
  homepage "https://developer.valvesoftware.com/wiki/SteamCMD"

  livecheck do
    url "https://media.steampowered.com/client/steam_cmd_osx"
    regex(/"version"\s*"([^"]+)"/i)
  end

  auto_updates true
  depends_on :macos

  command_wrapper "steamcmd",
                  executable: "#{staged_path}/MacOS/steamcmd.sh"

  preflight_steps do
    # Running for the first time will create a Frameworks symlink in the parent
    # directory pointing to a MacOS directory, so move the files in a MacOS directory.
    move_contents ".", "MacOS"
    # The first-run update installs a Breakpad.framework with a broken seal, which
    # Gatekeeper rejects if the framework directories are still quarantined.
    remove "MacOS/Frameworks", recursive: true
  end

  uninstall launchctl: "com.valvesoftware.steamclean"

  zap trash: "~/Library/Application Support/Steam/logs/stderr.txt",
      rmdir: [
        "~/Library/Application Support/Steam",
        "~/Library/Application Support/Steam/logs",
      ]
end
