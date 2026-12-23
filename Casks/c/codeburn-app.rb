cask "codeburn-app" do
  arch arm: "-arm64"
  os macos: "dmg", linux: "AppImage"

  version "0.9.29"
  sha256 arm:          "ae1128d17f08594570a08dfb44b84803d205debab642abd9305903f149aad610",
         intel:        "dd53dfe61ff26da07660579b53f5271aaf1c8aa68d7f0e165b8abc6076805a6c",
         x86_64_linux: "164267c4dc18c808920026b9ca7158593ad73ad0a546d3980f8a88146a3f322f"

  on_macos do
    depends_on macos: :monterey

    app "CodeBurn.app"

    uninstall quit: "org.agentseal.codeburn-desktop"

    zap trash: [
      "~/.cache/codeburn",
      "~/Library/Application Support/codeburn-desktop",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.agentseal.codeburn-desktop.sfl*",
      "~/Library/Caches/codeburn-desktop-updater",
      "~/Library/Preferences/org.agentseal.codeburn-desktop.plist",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "CodeBurn-#{version}.AppImage", target: "CodeBurn.AppImage"

    zap trash: [
      "~/.cache/codeburn",
      "~/.cache/codeburn-desktop-updater",
      "~/.config/codeburn-desktop",
    ]
  end

  url "https://github.com/getagentseal/codeburn/releases/download/desktop-v#{version}/CodeBurn-#{version}#{arch}.#{os}"
  name "CodeBurn"
  name "CodeBurn Desktop"
  desc "Track AI coding token usage and cost"
  homepage "https://codeburn.app/"

  livecheck do
    url :url
    regex(/^desktop[._-]v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
end
