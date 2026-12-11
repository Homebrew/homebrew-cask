cask "quiet-md" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.9"
  sha256 arm:   "11bba31dccfd3b81c952c7768ba47f8a64e7800496c3ebd2e0ac266da4648e4d",
         intel: "586fac018bb74ed8778162cba1c285d559d242e6cf305a19014d8826932d4c79"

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
