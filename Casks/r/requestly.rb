cask "requestly" do
  arch arm: "-arm64"
  os macos: "dmg", linux: "AppImage"

  version "26.12.16"
  sha256 arm:          "f93d1d954717d8433c2c429454a88293fe99fb61961905a2f1e4bc618f539865",
         intel:        "61de4ad4ad2b4563964b25521ca49790b5c8254c48438a0e8cf85e5a5efefcf5",
         x86_64_linux: "164cad2071ca4ea13503edb87bbabc31c1047746fdb77f10766ce4b067386fd6"

  on_macos do
    depends_on macos: :monterey

    app "Requestly.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/io.requestly*.sfl*",
      "~/Library/Application Support/Requestly",
      "~/Library/Logs/Requestly",
      "~/Library/Preferences/io.requestly.*.plist",
      "~/Library/Saved Application State/io.requestly.*.savedState",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "Requestly-#{version}.AppImage", target: "Requestly.AppImage"

    zap trash: "~/.config/Requestly"
  end

  url "https://github.com/requestly/requestly-desktop-app/releases/download/v#{version}/Requestly-#{version}#{arch}.#{os}"
  name "Requestly"
  desc "Intercept and modify HTTP requests"
  homepage "https://requestly.com/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
