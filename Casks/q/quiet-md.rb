cask "quiet-md" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.4"
  sha256 arm:   "dcb95a388fd0863f181ff619fe58a3ddce96251bf8e526e9b57cf86176c6ea70",
         intel: "6e8d69d90aff6fbeea0cf4a09e03279d233d2fb699abd191905eefbc008c0292"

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
