cask "loom" do
  on_sonoma :or_older do
    arch arm: "-arm64"

    version "0.392.0"
    sha256 arm:   "f29dd40ff02bae7685209bcb585877ac9c1de9a257f902a24d74577faca93a16",
           intel: "9ebe17631032b0ade3bcc95e976b300bc926223061168290d2a04577b7f37a1c"

    url "https://packages.loom.com/desktop-packages/Loom-#{version}#{arch}.dmg"

    livecheck do
      skip "Legacy version"
    end

    uninstall login_item: "Loom"
  end
  on_sequoia :or_newer do
    version "2.0.88"
    sha256 "a3cedb92858ae784c6a7cda72079a94b108c420ae6f445be7aa0e2db7b8c8919"

    url "https://packages.loom.com/mac/Loom-#{version}.zip"

    livecheck do
      url "https://packages.loom.com/mac/stable.xml"
      strategy :sparkle, &:short_version
    end

    uninstall quit: "com.loom.desktop.native"
  end

  name "Loom"
  desc "Screen and video recording software"
  homepage "https://www.loom.com/"

  auto_updates true
  depends_on macos: :monterey

  app "Loom.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.loom.desktop.sfl*",
    "~/Library/Application Support/com.loom.desktop.native",
    "~/Library/Application Support/Loom",
    "~/Library/Caches/com.loom.desktop.native",
    "~/Library/HTTPStorages/com.loom.desktop.native",
    "~/Library/HTTPStorages/com.loom.desktop.native.binarycookies",
    "~/Library/Logs/Loom",
    "~/Library/Preferences/com.loom.desktop.native.plist",
    "~/Library/Preferences/com.loom.desktop.plist",
    "~/Library/Saved Application State/com.loom.desktop.savedState",
    "~/Library/WebKit/com.loom.desktop.native",
  ]
end
