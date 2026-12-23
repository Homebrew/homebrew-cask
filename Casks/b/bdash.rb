cask "bdash" do
  os macos: "-universal-mac.zip", linux: ".AppImage"

  version "1.36.0"
  sha256 arm:          "e93e926dcbef09c50df8a99eb3b19b739ab003b8f6586836641e7ce6cd1a6f80",
         intel:        "e93e926dcbef09c50df8a99eb3b19b739ab003b8f6586836641e7ce6cd1a6f80",
         x86_64_linux: "c74729068f48a9a56abcc5c233f040cf1679d90e056be867dfacd1574eb23a7f"

  on_macos do
    depends_on macos: :monterey

    app "Bdash.app"

    zap trash: [
      "~/.bdash",
      "~/Library/Application Support/Bdash",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/io.bdash.sfl*",
      "~/Library/Logs/Bdash",
      "~/Library/Preferences/io.bdash.plist",
      "~/Library/Saved Application State/io.bdash.savedState",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "Bdash-#{version}.AppImage", target: "Bdash.AppImage"

    zap trash: [
      "~/.bdash",
      "~/.config/Bdash",
    ]
  end

  url "https://github.com/bdash-app/bdash/releases/download/v#{version}/Bdash-#{version}#{os}"
  name "Bdash"
  desc "Simple SQL Client for lightweight data analysis"
  homepage "https://github.com/bdash-app/bdash"

  livecheck do
    url :url
    strategy :github_latest
  end
end
