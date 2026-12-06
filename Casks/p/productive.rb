cask "productive" do
  arch arm: "-arm64"

  on_arm do
    version "2.0.0"
    sha256 "d3e82cf45b2b1092b01697ac8f4a1cf1378c886794d0f091330c2f81930dcb67"

    livecheck do
      url "https://download.productive.io/desktop/electron/latest-mac.yml"
      strategy :electron_builder
    end

    depends_on macos: :ventura
  end
  on_intel do
    version "1.17.4"
    sha256 "d2392869312c41632a90ea41e6a3e9fb96d83d0ad49b51bb8c3db8639c07b49c"

    livecheck do
      skip "Legacy version"
    end

    depends_on macos: :monterey
  end

  url "https://download.productive.io/desktop/electron/Productive-#{version}#{arch}.dmg"
  name "Productive"
  desc "Agency management system"
  homepage "https://productive.io/"

  auto_updates true

  app "Productive.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/io.productive.sfl*",
    "~/Library/Application Support/productive",
    "~/Library/Caches/io.productive",
    "~/Library/Caches/io.productive.ShipIt",
    "~/Library/Caches/productive-updater",
    "~/Library/Preferences/io.productive.plist",
    "~/Library/Saved Application State/io.productive.savedState",
  ]
end
