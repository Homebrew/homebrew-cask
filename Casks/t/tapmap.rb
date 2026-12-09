cask "tapmap" do
  arch arm: "arm64", intel: "x86_64"

  version "1.16.0"
  sha256 arm:   "851afa8361a4fd8960979ed22488bb8551ac416829e55572174cbadc2285adc8",
         intel: "5b3206348077291449069bf89884d322e79741223c6ef22294f4a07a03b4b007"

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
