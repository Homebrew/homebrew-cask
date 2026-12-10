cask "quiet-md" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.6"
  sha256 arm:   "1a07396dfd85b95311d3cb29013e9bfecffc79384d76ac9939c0886589fc1960",
         intel: "cb53f6171b53cfd33832041eed46077d4037a43d1b34b49243489135b5947a4b"

  url "https://github.com/s1dashu/quiet-md/releases/download/v#{version}/quiet-md-#{version}-macos-#{arch}.dmg"
  name "Quiet"
  desc "Markdown editor"
  homepage "https://quiet.md/"

  auto_updates true
  conflicts_with cask: "quiet"
  depends_on macos: :ventura

  app "Quiet.app"
  binary "#{appdir}/Quiet.app/Contents/MacOS/quiet"

  zap trash: [
    "~/Library/Application Support/quiet-md",
    "~/Library/Application Support/quiet.md",
    "~/Library/Caches/com.s1dashu.quietmd",
    "~/Library/Caches/quiet-md",
    "~/Library/Logs/quiet.md",
    "~/Library/Preferences/com.s1dashu.quietmd.plist",
  ]
end
