cask "craft-anything" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.7.0"
  sha256 arm:          "4a0dcc3b03639fc0d35533f17b4d8277f7bb1559eba5aa99966f7a651c20759a",
         intel:        "4a0dcc3b03639fc0d35533f17b4d8277f7bb1559eba5aa99966f7a651c20759a",
         arm64_linux:  "7af42cd2e1348c127d7aadd479ce49f55d380a2bd28b41f510c1faa6b8836a7d",
         x86_64_linux: "6271cb5260f93c0d1c8e8a78bbf6252347cf73f59e22734c8e1905e482655864"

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
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
end
