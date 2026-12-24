cask "glidepath" do
  version "0.2.1"
  sha256 "12e19eb3214038eea09568c8c163cd236bc6d72e10c21874bb55ed9f92667d4c"

  url "https://github.com/Treamz/glidepath/releases/download/v#{version}/Glidepath-#{version}.zip"
  name "Glidepath"
  desc "Open-source computer-use agent that drives your desktop"
  homepage "https://treamz.me/blog/glidepath-computer-use-agent"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Glidepath.app"

  zap trash: [
    "~/Library/Application Support/Glidepath",
    "~/Library/Caches/me.treamz.glidepath",
    "~/Library/Preferences/me.treamz.glidepath.plist",
    "~/Library/Saved Application State/me.treamz.glidepath.savedState",
  ]
end
