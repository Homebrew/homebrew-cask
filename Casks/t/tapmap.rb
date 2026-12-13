cask "tapmap" do
  arch arm: "arm64", intel: "x86_64"

  version "1.16.1"
  sha256 arm:   "45d9bc596da84d08ab1f0d8843996b6b47a1c3bdfebf61e1d6a3e64d160937d3",
         intel: "e6ce7e62682612bc6e404dbe6ff6ba769dffc297893d1e165ff382daea6181fc"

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
