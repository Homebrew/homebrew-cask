cask "napari" do
  arch arm: "arm64", intel: "x86_64"

  version "0.10.1"
  sha256 arm:   "7dd9bab2046e0fbf07dc411f3ecc97286bd20015157fee12b56d77a5bd353227",
         intel: "49efb5138b6a55a342bbcf3db3818b80daa15149c944188f33558a7c98f77f13"

  url "https://github.com/napari/napari/releases/download/v#{version}/napari-#{version}-macOS-#{arch}.pkg"
  name "napari"
  desc "Multi-dimensional image viewer for Python"
  homepage "https://napari.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  pkg "napari-#{version}-macOS-#{arch}.pkg"

  uninstall pkgutil: "org.napari.pkg.*",
            delete:  [
              "/Applications/napari (#{version}).app",
              "/Library/napari-#{version}",
            ]

  zap trash: [
    "~/Library/Application Support/napari",
    "~/Library/Caches/napari",
  ]
end
