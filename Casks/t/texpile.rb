cask "texpile" do
  version "2.1.0"
  sha256 "a8695820d0fe9ea1ae550ce7f9d5b0335cce6a28c81b6b2b6be8b9c61e38bc7d"

  url "https://dl.texpile.com/v#{version}/Texpile-#{version}.dmg"
  name "Texpile"
  desc "Desktop editor for LaTeX, Typst, and Markdown"
  homepage "https://texpile.com/"

  livecheck do
    url "https://dl.texpile.com/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Texpile.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.texpile.desktop.sfl*",
    "~/Library/Application Support/texpile-desktop",
    "~/Library/Preferences/com.texpile.desktop.plist",
  ]
end
