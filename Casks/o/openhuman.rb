cask "openhuman" do
  arch arm: "aarch64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "darwin", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.64.15"
  sha256 arm:          "00b175f6280046ed04fea925bd2d7454db4eebcc9fbe79553d81eb0ac46110b9",
         intel:        "5454dc58e610f73a8cc62f2c5e3c91a63cf2bd648fa2f473e6671ea29822e2d0",
         arm64_linux:  "14564459534f24397d513525b81af93eb8fdbbab9e8f280d882738745fb88fa1",
         x86_64_linux: "2ca83b32e6bf15961dc44fafcb2cf8f9cdd6abeb8b27b6539dd028219becfe62"

  on_macos do
    auto_updates true
    depends_on macos: :monterey

    app "OpenHuman.app"

    uninstall quit: "com.openhuman.app"

    zap trash: [
      "~/.openhuman",
      "~/Library/Preferences/com.openhuman.app.plist",
    ]
  end
  on_linux do
    app_image "OpenHuman_#{version}_#{arch}.AppImage", target: "OpenHuman.AppImage"

    zap trash: [
      "~/.local/share/com.openhuman.app",
      "~/.openhuman",
    ]
  end

  url "https://github.com/tinyhumansai/openhuman/releases/download/v#{version}/OpenHuman_#{version}_#{arch}.#{url_end}"
  name "OpenHuman"
  desc "Personal AI assistant with local memory and integrations"
  homepage "https://tinyhumans.ai/openhuman"

  livecheck do
    url :url
    strategy :github_latest
  end
end
