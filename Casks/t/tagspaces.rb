cask "tagspaces" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "mac", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "6.15.2"
  sha256 arm:          "f653689e646f2bad8264a1f2a908184c9f0847beea857673f13e3102fa3ad184",
         intel:        "94e3c31ace2a3215efacb2e6a2b561af4f41ede6fa0f0d5d31125f1a30329c56",
         arm64_linux:  "b9a0ba2b86b240f425cf23c582d07d332e51637f00c617b3288f3477adb00656",
         x86_64_linux: "3e230bd2ef591843fae962f92dadab75d501f99ebb4dcbc4e02be94df7e42222"

  on_macos do
    depends_on macos: :ventura

    app "TagSpaces.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.tagspaces.desktopapp.sfl*",
      "~/Library/Application Support/TagSpaces",
      "~/Library/Preferences/org.tagspaces.desktopapp.plist",
      "~/Library/Saved Application State/org.tagspaces.desktopapp.savedState",
    ]
  end
  on_linux do
    app_image "tagspaces-linux-#{arch}-#{version}.AppImage", target: "TagSpaces.AppImage"

    zap trash: "~/.config/TagSpaces"
  end

  url "https://github.com/tagspaces/tagspaces/releases/download/v#{version}/tagspaces-#{os}-#{arch}-#{version}.#{url_end}"
  name "TagSpaces"
  desc "Offline, open-source, document manager with tagging support"
  homepage "https://www.tagspaces.org/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
