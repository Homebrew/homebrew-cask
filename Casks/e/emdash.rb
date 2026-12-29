cask "emdash" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "1.2.31"
  sha256 arm:          "c5dd27b47890b84c01aea2afd5c0bcbbf1709732b18e5a2b72b66f282f769b0d",
         intel:        "3b941863c60397992bb11b9975cd0257a35522cdb6e4981e279aa2a160345eed",
         arm64_linux:  "73d907eef7d236e609eac117ee6e1dec711fe0df23ed72eadf5000a60e46f18a",
         x86_64_linux: "8be545c02b26114ac0ff8bd0f8c73c91ee6315bf89692cc516c6ab022ebdab52"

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
