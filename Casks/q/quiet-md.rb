cask "quiet-md" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.1"
  sha256 arm:   "ff4e3bd33bd15eb0faeacccbe4c0338a8c5e42982f7e54adc53ce27ada31414d",
         intel: "ad142d66bc754ad7490b6569a1bc57ea23069d7c51537c003fe294c738b51412"

  url "https://github.com/s1dashu/quiet-md/releases/download/v#{version}/quiet-md-#{version}-macos-#{arch}.dmg"
  name "Quiet"
  desc "Local-first editor for Markdown notes, documents, tables and boards"
  homepage "https://quiet.md/"

  livecheck do
    url :url
    strategy :github_latest
  end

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
