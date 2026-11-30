cask "simpledemviewer" do
  version "8.7.1"
  sha256 "81b0ee7217dda4dfbb29566eaaa37a3b5b5f6aa35e2d3ceb3b43a6ebae0543d8"

  url "https://jizoh.jp/program/SDVr_#{version.no_dots}.zip"
  name "SimpleDEMViewer"
  desc "Digital Elevation Model viewer"
  homepage "https://jizoh.jp/english.html"

  livecheck do
    url "https://jizoh.jp/pages/download.html"
    regex(/SimpleDEMViewer\s+v?(\d+(?:\.\d+)+)/i)
  end

  depends_on macos: :monterey

  rename "SimpleDEMViewer */SimpleDEMViewer.app", "SimpleDEMViewer.app"

  app "SimpleDEMViewer.app"

  uninstall quit: "jp.jizoh.SDVr*"

  zap trash: "~/Library/Preferences/jp.jizoh.SDVr#{version.major}.plist"
end
