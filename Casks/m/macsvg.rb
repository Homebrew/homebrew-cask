cask "macsvg" do
  version "1.5.0"
  sha256 "a4961ed2d7a422498e1f01fd4ddebd6904995e01fbc71311694e640126866031"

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
