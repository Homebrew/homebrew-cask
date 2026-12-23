cask "macsvg" do
  version "1.7.1"
  sha256 "a3aa1e78088a6fb0a0039b72550c4289dcf9095adc6f5845056c53c0d61bf46d"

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
