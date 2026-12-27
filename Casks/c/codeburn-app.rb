cask "codeburn-app" do
  arch arm: "-arm64"
  os macos: "dmg", linux: "AppImage"

  version "0.10.1"
  sha256 arm:          "3f7c296e854cde54a8f7f9671dc633e9193d66fecdfa7b0eb33d5cb204b8c177",
         intel:        "1a5aea80d96155f7e9e95a2dfcbe77ff175605825a3460da3e235f36011b9b4a",
         x86_64_linux: "4ee8ce8c4a6be75d3629a8acd46140b7c435427757b7add7da27c9b32b481e1f"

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
