cask "fiji" do
  arch arm: "-arm64", intel: "64"

  version "20261215-1817"
  sha256 arm:   "a9ec5cc1ff2a97f98da24f0e19f643bd829c208225edaf7f658fd93b07524964",
         intel: "0600220894d93a65986a9a39253715987e443a17d61ca5a28b54ae0ab70e2f1e"

  url "https://downloads.imagej.net/fiji/archive/latest/#{version}/fiji-latest-macos#{arch}-jdk.zip"
  name "Fiji"
  desc "Open-source image processing package"
  homepage "https://fiji.sc/"

  livecheck do
    url "https://downloads.imagej.net/fiji/archive/latest/"
    regex(/(\d{8}-\d{4})/i)
  end

  auto_updates true
  depends_on :macos

  suite "Fiji"

  zap trash: [
    "~/Library/Preferences/sc.fiji.cellcounter.plist",
    "~/Library/Saved Application State/org.fiji.savedState",
  ]
end
