cask "mqttx" do
  arch arm: "-arm64"
  os macos: "dmg", linux: "AppImage"

  version "1.14.1"
  sha256 arm:          "246cd4661a645277bafa7b4cefd31435eb369212a80723857216d5a55826b16e",
         intel:        "ed3f11522d186e0461aea171401605644ef2ad407e6ab07935a9d67b8eed3de7",
         arm64_linux:  "ed3b6b5bbcea871a18ee6dd3d8e0784d1c5ce9c60df749d138d58580455066a0",
         x86_64_linux: "86f95c6d5b1c8c73509fc4237ff03b0ca1f93faf4e68204707c8f1688f05f1f7"

  on_macos do
    depends_on macos: :monterey

    app "MQTTX.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.electron.mqttx.sfl*",
      "~/Library/Application Support/MQTTX",
      "~/Library/Logs/MQTTX",
      "~/Library/Preferences/com.electron.mqttx.plist",
      "~/Library/Saved Application State/com.electron.mqttx.savedState",
    ]
  end
  on_linux do
    app_image "MQTTX-#{version}#{arch}.AppImage", target: "MQTTX.AppImage"

    zap trash: "~/.config/MQTTX"
  end

  url "https://github.com/emqx/MQTTX/releases/download/v#{version}/MQTTX-#{version}#{arch}.#{os}"
  name "MQTTX"
  desc "Cross-platform MQTT 5.0 Desktop Client"
  homepage "https://mqttx.app/"
end
