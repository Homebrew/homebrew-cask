cask "tamery" do
  arch arm: "arm64", intel: "x64"

  version "1.0.2"
  sha256 arm:   "005904a79bf01d8af3c44b3aca39b4bb5978c495a8fda65c6f30471eb3914524",
         intel: "fe8bfe6173ecc5a46c54722d9cd21bdfba60684e3230293bfc606142e4211eb8"

  url "https://download.tamery.app/versions/#{version}/mac/dmg/#{arch}"
  name "Tamery"
  desc "AI-powered database client"
  homepage "https://tamery.app/"

  livecheck do
    url "https://download.todesktop.com/2610172p48e2t/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Tamery.app"

  # `quit:` and `TERM` only hide the app while its MCP server is running
  uninstall quit:   "com.wannabespace.tamery",
            signal: ["KILL", "com.wannabespace.tamery"]

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.wannabespace.tamery.sfl*",
    "~/Library/Application Support/Tamery",
    "~/Library/Caches/@tamerydesktop-updater",
    "~/Library/HTTPStorages/com.wannabespace.tamery",
    "~/Library/Preferences/com.wannabespace.tamery.plist",
    "~/Library/Saved Application State/com.wannabespace.tamery.savedState",
  ]
end
