cask "grandperspective" do
  version "3.8.3"
  sha256 "a61d6006e780392a251a3b548321a0b76e07c6e2bee504f22bef183a4df1cc92"

  url "https://downloads.sourceforge.net/grandperspectiv/grandperspective/#{version}/GrandPerspective-#{version.dots_to_underscores}.dmg"
  name "GrandPerspective"
  desc "Graphically shows disk usage within a file system"
  homepage "https://grandperspectiv.sourceforge.net/"

  depends_on macos: :sonoma

  app "GrandPerspective.app"

  uninstall quit: "net.sourceforge.grandperspectiv"

  zap trash: [
    "~/Library/Application Scripts/net.*.grandperspectiv",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/net.sourceforge.grandperspectiv.sfl*",
    "~/Library/Containers/net.sourceforge.grandperspectiv",
    "~/Library/Preferences/net.sourceforge.grandperspectiv.plist",
  ]
end
