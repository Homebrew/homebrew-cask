cask "blitz" do
  version "0.2.30"
  sha256 "1db3079077f114a5676fabfd97f1fae5203897c88b4b76bcce7207d113f8b7d1"

  url "https://github.com/h3ma209/Blitz/releases/download/v#{version}/Blitz-macos-arm64.dmg",
      verified: "github.com/h3ma209/Blitz/"
  name "Blitz"
  desc "AI-native local-first API client with built-in MCP server"
  homepage "https://h3ma209.github.io/Blitz/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Blitz.app"
  binary "#{appdir}/Blitz.app/Contents/MacOS/Blitz", target: "blitz"

  zap trash: [
    "~/Library/Application Support/blitz",
    "~/Library/Caches/blitz",
  ]
end
