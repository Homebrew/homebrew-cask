cask "macsvg" do
  version "1.8.0"
  sha256 "297364d46997e9b321d4092627b0306b3bcad9698217066ca3914a6d8ca306f0"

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
