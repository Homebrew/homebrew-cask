cask "macsvg" do
  version "1.6.0"
  sha256 "c7846d0b738c40168d8386e4f52276ea86302574bc636f557955809183c7c1ea"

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
