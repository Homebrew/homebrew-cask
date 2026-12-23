cask "clash-mi" do
  url_end = on_system_conditional macos: "macos_universal.dmg", linux: "linux_amd64.AppImage"

  version "1.0.35.3002"
  sha256 arm:          "07a1f227ab8fb585bb74e5e894108edb49842571e141e7d1fa3904df9eea0549",
         intel:        "07a1f227ab8fb585bb74e5e894108edb49842571e141e7d1fa3904df9eea0549",
         x86_64_linux: "b9149e9bac44843c41b16ecd16015a0a14226dffbb4aab277b1c3f560f8f688f"

  on_macos do
    depends_on macos: :ventura

    app "Clash Mi.app"

    zap trash: [
      "~/Library/Application Scripts/com.nebula.clashmi",
      "~/Library/Application Scripts/group.com.nebula.clashmi",
      "~/Library/Application Support/clashmi",
      "~/Library/Caches/com.nebula.clashmi",
      "~/Library/Containers/com.nebula.clashmi",
      "~/Library/Group Containers/group.com.nebula.clashmi",
      "~/Library/Preferences/com.nebula.clashmi.plist",
      "~/Library/Saved Application State/com.nebula.clashmi.savedState",
      "~/Library/WebKit/com.nebula.clashmi",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "clashmi_#{version}_linux_amd64.AppImage", target: "Clash Mi.AppImage"

    zap trash: "~/.local/share/com.nebula.clashmi"
  end

  url "https://github.com/KaringX/clashmi/releases/download/v#{version}/clashmi_#{version}_#{url_end}"
  name "Clash Mi"
  desc "Another Mihomo GUI based on Flutter"
  homepage "https://github.com/KaringX/clashmi"

  livecheck do
    url :url
    strategy :github_latest
  end
end
