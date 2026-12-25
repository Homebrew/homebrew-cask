cask "5ire" do
  arch arm: "-arm64"

  version "0.15.4"
  sha256 arm:   "dc1a88012963a010458ded3d89c40c0260df07265add6aa73b29179ad00a0ee4",
         intel: "1902a51453d54ee49f7d63a9ff4c3b9bc7d270113b63cbc29c3ce0f2fba6cf55"

  url "https://github.com/nanbingxyz/5ire/releases/download/v#{version}/5ire-#{version}#{arch}.dmg"
  name "5ire"
  desc "AI assistant and MCP client"
  homepage "https://5ire.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "5ire.app"

  zap trash: [
    "~/Library/Application Support/5ire",
    "~/Library/Logs/5ire",
    "~/Library/Preferences/com.5ire.5ire.plist",
  ]
end
