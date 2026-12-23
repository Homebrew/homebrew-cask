cask "texpile" do
  version "2.3.0"
  sha256 "c568f4102151f43ea8c557225aacbfa8e4ae0d085515b4d7967c693535f1c578"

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
