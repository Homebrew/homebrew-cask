cask "mibee-nvr" do
  version "0.17.1"
  sha256 "6b0d72c15070a0003fdf69ebb9641d472b7a77a819976714da3f48c7052b8e2b"

  url "https://github.com/Mi-Bee-Studio/MiBeeNvr/releases/download/v#{version}/MiBeeNVR-v#{version}-macOS-universal.dmg"
  name "MiBee NVR"
  desc "Self-hosted NVR for ONVIF/GB28181 cameras with a web console"
  homepage "https://github.com/Mi-Bee-Studio/MiBeeNvr"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "MiBeeNVR.app"

  zap trash: [
    "~/Library/Application Support/MiBeeNVR",
    "~/Library/Caches/com.mibee-studio.MiBeeNVR",
    "~/Library/Preferences/com.mibee-studio.MiBeeNVR.plist",
    "~/Library/Saved Application State/com.mibee-studio.MiBeeNVR.savedState",
  ]
end
