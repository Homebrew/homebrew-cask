cask "tapmap" do
  arch arm: "arm64", intel: "x86_64"

  version "1.16.2"
  sha256 arm:   "479e7705e31ea7433e24b3953bd988376790bb660c95d83599df1f846b55f5be",
         intel: "0a0a305286dd8a5aa7418d40de0b8a3e1d48b76b8193339cc23dcf0e9914f0e3"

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
