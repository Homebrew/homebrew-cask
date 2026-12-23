cask "clash-mi" do
  url_end = on_system_conditional macos: "macos_universal.dmg", linux: "linux_amd64.AppImage"

  version "1.0.34.2003"
  sha256 arm:          "1930497f0d5cffcd1cf87396f94e14adeeb658fe652d97ef76f5bcba2c540224",
         intel:        "1930497f0d5cffcd1cf87396f94e14adeeb658fe652d97ef76f5bcba2c540224",
         x86_64_linux: "34ef0168972e96e04cfc1085bb32926df211707f086696c009184903aa1fa62c"

  on_macos do
    depends_on macos: :monterey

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
