cask "prepros" do
  arch arm: "-Mac"

  version "7.41.0"
  sha256 arm:   "0b407d8f801602700ffa94a5a3a13b5ed2c0ab229b4100c9f4ee588b41ee86f7",
         intel: "4dd9d8ab27e37461a3412a8f5cedacb173a64cf622889070e433fb9099d161ea"

  url "https://downloads.prepros.io/v#{version.major}/#{version}/Prepros#{arch}-#{version}.zip"
  name "Prepros"
  desc "Web development companion"
  homepage "https://prepros.io/"

  livecheck do
    url "https://prepros.io/api/v#{version.major}/version/darwin/stable"
    strategy :json do |json|
      json.dig("data", "version")
    end
  end

  depends_on :macos

  app "Prepros.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/io.prepros.prepros.sfl*",
    "~/Library/Application Support/Prepros",
    "~/Library/Application Support/Prepros-#{version.major}",
    "~/Library/Preferences/io.prepros.prepros.plist",
    "~/Library/Saved Application State/io.prepros.prepros.savedState",
  ]
end
