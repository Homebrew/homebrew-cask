cask "craft-anything" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.8.0"
  sha256 arm:          "bbf2a9b03d6c37aa0748eff97c37aa2ac2a0a656f8b16bf69e37daba7036b51e",
         intel:        "bbf2a9b03d6c37aa0748eff97c37aa2ac2a0a656f8b16bf69e37daba7036b51e",
         arm64_linux:  "94217ad7edd146bbbd206cc1ef3b67617350452b96d148aa5f59c6cf090ba6b7",
         x86_64_linux: "7edf2c4c9509e2c54a7bd4b721d1784a3bc95a40c9b7fbbbc79a4720b3ccb362"

  on_macos do
    app "Craft Anything.app"
    binary "#{appdir}/Craft Anything.app/Contents/MacOS/craft-anything-cli"

    zap trash: [
      "~/Library/Application Support/ai.storyteller.craft-anything",
      "~/Library/Application Support/Craft Anything",
      "~/Library/Application Support/craft-anything",
      "~/Library/Caches/Craft Anything",
      "~/Library/Preferences/ai.storyteller.craft-anything.plist",
      "~/Library/Saved Application State/ai.storyteller.craft-anything.savedState",
    ]
  end
  on_linux do
    app_image "craft-anything-#{version}-linux-#{arch}.AppImage", target: "Craft Anything.AppImage"

    zap trash: [
      "~/.cache/Craft Anything",
      "~/.cache/craft-anything",
      "~/.config/craft-anything",
      "~/.local/share/ai.storyteller.craft-anything",
      "~/.local/share/craft-anything",
      "~/.local/share/icons/hicolor/*/apps/ai.storyteller.craft-anything.*",
    ]
  end

  url "https://github.com/storytold/craft-anything/releases/download/v#{version}/craft-anything-#{version}-#{os}-#{arch}.#{url_end}"
  name "Craft Anything"
  desc "Reverse-engineering and app rebuilding tool"
  homepage "https://getartcraft.com/apps/craft-anything"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
end
