cask "omniget" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.5"
  sha256 arm:   "90982c46f0ace1203f3652396deca218c53a0bdf9d16290d10a1a2c7f6dd82b2",
         intel: "8c7943f2ca41facd7ec8596e222e3cb6ba6ca9c8dd40afc98f60b2d3dc5b9d5c"

  url "https://github.com/tonhowtf/omniget/releases/download/v#{version}/omniget_#{version}_#{arch}.dmg"
  name "OmniGet"
  desc "Media downloader and MCP server for coding agents"
  homepage "https://getomniget.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "omniget.app"

  uninstall quit: "wtf.tonho.omniget"

  zap trash: [
    "~/Library/Application Support/OmniGet Spotlight",
    "~/Library/Application Support/wtf.tonho.omniget",
    "~/Library/Caches/wtf.tonho.omniget",
    "~/Library/HTTPStorages/wtf.tonho.omniget.binarycookies",
    "~/Library/LaunchAgents/omniget.plist",
    "~/Library/Preferences/wtf.tonho.omniget.plist",
    "~/Library/WebKit/wtf.tonho.omniget",
  ]
end
