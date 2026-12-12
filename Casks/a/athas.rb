cask "athas" do
  arch arm: "aarch64", intel: "x64"

  version "0.21.1"
  sha256 arm:   "2cf489f2136241a6a1c7254d8207942dca0bd59d78285e78c88cd684169e102e",
         intel: "7137f48eaed03bdd07a22cf75a46d86a4df4ab47ffa2a6010edbef5e9037ac4e"

  url "https://github.com/athasdev/athas/releases/download/v#{version}/Athas_#{version}_#{arch}.dmg"
  name "Athas"
  desc "Lightweight code editor"
  homepage "https://athas.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Athas.app"

  uninstall quit: "com.code.athas"

  zap trash: [
    "~/Library/Application Support/com.code.athas",
    "~/Library/Application Support/dev.athas.app",
    "~/Library/Caches/com.code.athas",
    "~/Library/Logs/com.code.athas",
    "~/Library/Logs/dev.athas.app",
    "~/Library/Preferences/com.code.athas.plist",
    "~/Library/WebKit/com.code.athas",
  ]
end
