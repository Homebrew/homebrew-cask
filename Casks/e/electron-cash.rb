cask "electron-cash" do
  arch arm: "silicon", intel: "intel"

  version "4.4.7"
  sha256 arm:   "5df14d74d0a36de6504b85986869b86ee10d498b5cc40ad96f6d585407ccb21e",
         intel: "1ce6630ece745e744c75383dde5814e0191618b414dcb31c2b706df57d8e50a5"

  url "https://electroncash.org/downloads/#{version.major_minor_patch}/mac/Electron-Cash-#{version}-macosx-#{arch}.dmg"
  name "Electron Cash"
  desc "Thin client for Bitcoin Cash"
  homepage "https://electroncash.org/"

  livecheck do
    url :homepage
    regex(/href=.*?Electron[._-]Cash[._-]v?(\d+(?:\.\d+)+)[._-]macosx[._-]#{arch}\.dmg/i)
  end

  depends_on :macos

  app "Electron-Cash.app"

  zap trash: "~/.electron-cash"
end
