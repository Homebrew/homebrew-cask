cask "synology-image-assistant" do
  arch arm: "arm64", intel: "x64"

  version "1.0.4-87"
  sha256 arm:   "9ee57316a13392c02f6bc4eeefbb519fbc783c42be37b99bff1eb32ee5bb42b0",
         intel: "7972042fb39010bbad327f3731006e670e8aa3052958b085f6b981741a3b2aec"

  url "https://global.download.synology.com/download/Utility/SynologyImageAssistant/#{version}/Mac/SynologyImageAssistant-#{version}-#{arch}.pkg"
  name "Synology Image Assistant"
  desc "Assistant to generate image previews of formats like HEIC and HEVC"
  homepage "https://www.synology.com/"

  livecheck do
    url "https://utyupdate.synology.com/electron/SynologyImageAssistant/latest-mac.yml"
    strategy :electron_builder
  end

  depends_on macos: :monterey

  pkg "SynologyImageAssistant-#{version}-#{arch}.pkg"

  uninstall launchctl: "com.synology.Photos",
            quit:      "com.synology.Photos",
            pkgutil:   "com.synology.Photos",
            delete:    "/Applications/Synology Image Assistant.app"

  zap trash: [
    "~/Library/Application Scripts/Synology/SynologyImageAssistantStartup.*",
    "~/Library/Application Scripts/Synology/SynologyImageAssistantUninstaller.*",
    "~/Library/Application Support/Synology Image Assistant",
    "~/Library/Logs/Synology Image Assistant",
    "~/Library/Preferences/com.synology.Photos.plist",
  ]
end
