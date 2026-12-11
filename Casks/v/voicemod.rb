cask "voicemod" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "3.17.75"
  sha256 arm:   "fce4ec030e367b48628c58a1c9c1c5ca90906264490539378e3c05a33143317f",
         intel: "0e550de813a9bb96259fbdd231a436f85bf17c7779fb9875bbebc78802c0624a"

  url "https://flagship-versions.voicemod.net/#{version}/Voicemod_#{version}-#{arch}_Update.zip"
  name "Voicemod"
  desc "Real-time voice changer and soundboard"
  homepage "https://www.voicemod.net/"

  livecheck do
    url "https://api.voicemod.net/v1/nextgen/update/{}"
    strategy :json do |json|
      json["appVersion"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Voicemod.app"

  uninstall quit: "net.voicemod.desktop"

  zap trash: [
    "~/Library/Application Support/Voicemod",
    "~/Library/Preferences/com.voicemod.desktop.plist",
    "~/Library/Saved Application State/com.voicemod.desktop.savedState",
  ]
end
