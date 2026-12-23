cask "omniget" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.4"
  sha256 arm:   "422bdcc1a7791f6c313f0c783c8c11745fc4aa009639f420d4ae0fdec1e7d412",
         intel: "fb7bdce9fcf55e52b5256e9e1496d31ce87d3db4ec6d5b92101d8dccd97aeb0c"

  url "https://github.com/tonhowtf/omniget/releases/download/v#{version}/omniget_#{version}_#{arch}.dmg"
  name "OmniGet"
  desc "Local MCP server for coding agents and media downloader"
  homepage "https://getomniget.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "omniget.app"

  zap trash: [
    "~/Library/Application Support/OmniGet Spotlight",
    "~/Library/Application Support/wtf.tonho.omniget",
    "~/Library/Caches/wtf.tonho.omniget",
    "~/Library/HTTPStorages/wtf.tonho.omniget.binarycookies",
    "~/Library/Preferences/wtf.tonho.omniget.plist",
    "~/Library/WebKit/wtf.tonho.omniget",
  ]
end
