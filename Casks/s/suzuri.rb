cask "suzuri" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.9.0"
  sha256 arm:   "52b5b1a7a056f4e88ee1f08c6d65cc6c5c6a2d8a8c45442f77265d79ec3922e1",
         intel: "8084cbf7d0e3932f29e8a56560ca0649f360d54bfb90b22b7f5855b349d20185"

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
