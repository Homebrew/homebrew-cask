cask "suzuri" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.8.2"
  sha256 arm:   "6c8fa0e28bca840ad698afc43f87f23034fa898f26eb98e2edb4572dfabdab21",
         intel: "1e40f187aa5ff5c867ca0dca177fd2c45e7050df7eee1fcb08296c3a9927f30f"

  url "https://github.com/harrywang/suzuri/releases/download/suzuri-v#{version}/suzuri-#{arch}.dmg"
  name "Suzuri"
  desc "Writing environment built on Zed"
  homepage "https://suzuri.ai/"

  livecheck do
    url :url
    regex(/^suzuri[._-]v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  depends_on macos: :monterey

  app "Suzuri.app"
  binary "#{appdir}/Suzuri.app/Contents/MacOS/cli", target: "suzuri"

  zap trash: [
    "~/.config/suzuri",
    "~/Library/Application Support/Suzuri",
    "~/Library/Caches/Suzuri",
    "~/Library/Logs/Suzuri",
    "~/Library/Preferences/app.suzuri.Suzuri.plist",
    "~/Library/Saved Application State/app.suzuri.Suzuri.savedState",
  ]
end
