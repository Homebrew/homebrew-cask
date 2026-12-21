cask "macsvg" do
  version "1.5.1"
  sha256 "bcc8770ac13aeeb31bee72ef1b96c42f4aea2d0c725a21ab8feb68c537e4b3ad"

  url "https://github.com/dsward2/macSVG/releases/download/v#{version}/macSVG-v#{version.chomp(".0")}.zip"
  name "macSVG"
  desc "App for designing HTML5 Scalable Vector Graphics"
  homepage "https://macsvg.org/"

  depends_on macos: :sonoma

  app "macSVG.app"

  uninstall quit:   "com.arkphone.macsvg",
            signal: ["TERM", "com.arkphone.macsvg"]

  zap trash: [
    "~/Library/Application Scripts/com.arkphone.macsvg",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.arkphone.macsvg.sfl*",
    "~/Library/Containers/com.arkphone.macsvg",
  ]
end
