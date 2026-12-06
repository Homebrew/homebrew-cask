cask "tapmap" do
  arch arm: "arm64", intel: "x86_64"

  version "1.15.0"
  sha256 arm:   "95662b58a51c18673affbcb514251739d48260b8707ceba6019f188e0ec3da91",
         intel: "740b44210c3e458cb92d9ab5d0ce083ab3ba9367db946775da442a414e7e745a"

  url "https://github.com/olalie/tapmap/releases/download/v#{version}/TapMap-#{version}-macos-#{arch}.dmg"
  name "TapMap"
  desc "Visualise network connections on an interactive world map"
  homepage "https://tip.no/tapmap/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "TapMap.app"

  uninstall quit:       "no.tip.tapmap",
            login_item: "TapMap"

  zap trash: "~/Library/Application Support/TapMap"
end
