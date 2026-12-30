cask "simpledemviewer" do
  version "8.7.2"
  sha256 "3dccb70bf3b0f32bf1d22b46719d5fa0be36d0f4c1d18ffef8fdf88a73a951c9"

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
