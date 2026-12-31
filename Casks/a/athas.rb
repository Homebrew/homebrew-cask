cask "athas" do
  arch arm: "aarch64", intel: "x64"

  version "0.22.0"
  sha256 arm:   "8785118618c2bf07e8ef069cbdc2f71f5b262c666cca78f9e8eaeb71cefed7be",
         intel: "0b5ab6cb11d03c2ae81858dec07973ae44904bb5ae277be8045b2ea24f153280"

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
