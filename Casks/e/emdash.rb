cask "emdash" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "1.2.30"
  sha256 arm:          "f3cf58bd3d081e0d302d39b3634c52bd134ab8c4665ef4bb0fe4977ed0afb1f7",
         intel:        "6e762cfa7f92f6a6b277081e5b842033432113a24522972358384026e2c78bfb",
         arm64_linux:  "6d5ef11e7f0725ffd5b0e26e6bf30a4d50f92201def18271ddb28f7d803940ba",
         x86_64_linux: "ecc098c4a06dc1ecf9d2af7e0d457ee8131a2a4f97e3309889e524fd9e34c2e7"

  on_macos do
    depends_on macos: :ventura

    app "Emdash.app"

    uninstall quit: "com.emdash.stable"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.emdash.sfl*",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.emdash.stable.sfl*",
      "~/Library/Application Support/Emdash",
      "~/Library/Logs/emdash",
      "~/Library/Preferences/com.emdash.plist",
      "~/Library/Preferences/com.emdash.stable.plist",
      "~/Library/Saved Application State/com.emdash.savedState",
    ]
  end
  on_linux do
    app_image "emdash-#{arch}.AppImage", target: "Emdash.AppImage"

    zap trash: "~/.config/emdash"
  end

  url "https://github.com/generalaction/emdash/releases/download/v#{version}/emdash-#{arch}.#{os}"
  name "Emdash"
  desc "UI for running multiple coding agents in parallel"
  homepage "https://www.emdash.sh/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
