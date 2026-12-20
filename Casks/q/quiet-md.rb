cask "quiet-md" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.14"
  sha256 arm:   "5b1dd3e4efda224a754d904b757ef0c266b6edb7a940d7503db2e627d2bd0a32",
         intel: "60855cc13b1af99a44da3c43ec8e5b40e5b50942a9156bc5459ea102045d2a39"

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
