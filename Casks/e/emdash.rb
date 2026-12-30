cask "emdash" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "1.2.33"
  sha256 arm:          "07894b451a42c132635c28a4bfae0815ffa33e1d85c9b8330b6ee477b1700d41",
         intel:        "a40d61395b46967242a119bca2a41d67e2dcb0f52fd2db8c7311f910d87ef0ac",
         arm64_linux:  "eb7962446287f5956283cf1e1a5654f2a32aada4317cf7c82cd1626c94ac0b72",
         x86_64_linux: "cede1e89f6ecb979a14c8d4c656e024b5fa4577c239b932e0533768b62acd058"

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
