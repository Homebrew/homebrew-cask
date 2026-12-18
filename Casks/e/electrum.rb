cask "electrum" do
  arch arm: "arm64", intel: "x86_64"

  version "4.9.0"
  sha256 arm:   "5591a277355952c74f499be59aa772200ccd7db6c4eb34a9936fcdf3156cd331",
         intel: "661244a13970edd6892583ce9127d6058951515a79c881c65ecbdbef210d2406"

  url "https://download.electrum.org/#{version}/electrum-#{version}-#{arch}.dmg"
  name "Electrum"
  desc "Bitcoin thin client"
  homepage "https://electrum.org/"

  livecheck do
    url :homepage
    regex(/href=.*?electrum[._-]v?(\d+(?:\.\d+)+)-#{arch}\.dmg/i)
  end

  depends_on macos: :monterey

  app "Electrum.app"

  zap trash: [
    "~/.electrum",
    "~/Library/Preferences/Electrum.plist",
    "~/Library/Preferences/org.org.pythonmac.unspecified.Electrum.plist",
    "~/Library/Saved Application State/Electrum.savedState",
  ]
end
