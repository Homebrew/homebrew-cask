cask "suzuri" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.9.1"
  sha256 arm:   "6af3d17d3aabfa6a28c7066ed320f04b9d439af062f48ae07462ee7516888a3d",
         intel: "f44284cf05ad785716f2e98282de9f4605dc97762c33b48cbde48c2e5ab2ca5a"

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
