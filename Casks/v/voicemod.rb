cask "voicemod" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "3.17.83"
  sha256 arm:   "7c45382ed56f9bb00bf2f3c0f8797c143fa7c84ac380778028ff6069b9c8688e",
         intel: "956519435b7b68df0ae18210e599ff69fabb2cbfb7e2a7e916192b5b11a2bb88"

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
